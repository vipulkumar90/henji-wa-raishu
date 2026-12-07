import { Fragment, useEffect, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import type { Clue } from '../engine/clues';
import { visibleLine } from '../engine/difficulty';
import type { Difficulty } from '../engine/difficulty';
import type { Segment } from '../engine/markup';
import { tagValues } from '../engine/story';
import type { Beat, End } from '../engine/story';
import { findJapaneseVoice, speakableText } from '../engine/tts';
import { backgroundIds, portraitFor } from './art';
import { Present } from './Present';

type Props = {
  current: Beat | End;
  difficulty: Difficulty;
  clues?: ReadonlySet<string>;
  addClue: (id: string) => void;
  next: (choice?: number) => void;
  back: () => void;
  nextChapter?: () => void;
  evidence?: {
    owned: readonly string[];
    catalog: ReadonlyMap<string, Clue>;
    submit: (id: string) => void;
  };
};

function JapaneseText({
  segments,
  ruby,
  clues,
  addClue,
  catalog,
}: {
  segments: Segment[];
  ruby: boolean;
  clues?: ReadonlySet<string>;
  addClue: Props['addClue'];
  catalog?: ReadonlyMap<string, Clue>;
}) {
  return (
    <span lang="ja">
      {segments.map((segment, index) => {
        if (segment.kind === 'ruby' && ruby) {
          return (
            <ruby key={index}>
              {segment.base}
              <rt>{segment.reading}</rt>
            </ruby>
          );
        }
        if (segment.kind === 'clue' && (!catalog || catalog.has(segment.base))) {
          return (
            <button
              className="clue-span"
              type="button"
              key={index}
              aria-pressed={clues?.has(segment.base) ?? false}
              onClick={() => addClue(segment.base)}
            >
              {segment.base}
            </button>
          );
        }
        return <Fragment key={index}>{segment.base}</Fragment>;
      })}
    </span>
  );
}

const names: Record<string, string> = {
  ito: '糸',
  sumi: '澄',
  naho: '奈保',
  riku: '陸',
  mame: 'まめ',
};
const backgrounds = new Set<string>(backgroundIds);

export function Reader({
  current,
  difficulty,
  clues,
  addClue,
  next,
  back,
  nextChapter,
  evidence,
}: Props) {
  const { t } = useTranslation();
  const [liveRegionReady, setLiveRegionReady] = useState(false);
  const [revealedBeat, setRevealedBeat] = useState<Beat | null>(null);
  const [voice, setVoice] = useState<SpeechSynthesisVoice | null>(null);
  const [backdrop, setBackdrop] = useState('cafe_day');
  const primaryAction = useRef<HTMLButtonElement>(null);
  const firstEvidence = useRef<HTMLButtonElement>(null);

  useEffect(() => {
    for (const id of backgrounds) new Image().src = `/art/bg/${id}.webp`;
  }, []);

  useEffect(() => {
    const announce = window.setTimeout(() => setLiveRegionReady(true), 0);
    return () => window.clearTimeout(announce);
  }, []);

  useEffect(() => {
    const synthesis = window.speechSynthesis;
    if (!synthesis) return;
    const refreshVoice = () => setVoice(findJapaneseVoice(synthesis));
    synthesis.addEventListener('voiceschanged', refreshVoice);
    refreshVoice();
    return () => {
      synthesis.removeEventListener('voiceschanged', refreshVoice);
      synthesis.cancel();
    };
  }, []);

  useEffect(() => {
    (firstEvidence.current ?? primaryAction.current)?.focus();
    window.speechSynthesis?.cancel();
  }, [current]);

  if (current.kind === 'end') {
    return (
      <>
        <h1>{t('end')}</h1>
        <div aria-live="polite" aria-atomic="true" />
        {nextChapter && (
          <button ref={primaryAction} type="button" onClick={nextChapter}>
            {t('nextChapter')}
          </button>
        )}{' '}
        <button ref={nextChapter ? undefined : primaryAction} type="button" onClick={back}>
          {t('back')}
        </button>
      </>
    );
  }

  const line = visibleLine(current.segments, current.tags, difficulty);
  const contradiction = evidence && current.contradiction;
  const choices = contradiction
    ? current.choices.filter((choice) => !tagValues(choice.tags, 'present').includes(contradiction))
    : current.choices;
  const revealed = revealedBeat === current;
  const showEnglish = line.english === 'always' || revealed;
  const showRuby = line.showRuby || revealed;
  const speaker = tagValues(current.tags, 'speaker').at(-1);
  const translation = tagValues(current.tags, 'en').at(-1);
  const hasEnglish =
    Boolean(translation) || choices.some((choice) => tagValues(choice.tags, 'en').length);
  const hasRuby = [current, ...choices].some((entry) =>
    entry.segments.some((segment) => segment.kind === 'ruby'),
  );
  const revealRuby = !line.showRuby && hasRuby;
  const revealEnglish = line.english === 'tap' && hasEnglish;
  const revealLabel = revealRuby ? (revealEnglish ? 'revealBoth' : 'revealRuby') : 'reveal';
  const hideLabel = revealRuby ? (revealEnglish ? 'hideBoth' : 'hideRuby') : 'hide';
  const spoken = speakableText(current.segments);

  function speak() {
    if (!voice || !spoken) return;
    const utterance = new SpeechSynthesisUtterance(spoken);
    utterance.lang = 'ja-JP';
    utterance.voice = voice;
    window.speechSynthesis.cancel();
    window.speechSynthesis.speak(utterance);
  }

  const bgTag = tagValues(current.tags, 'bg').at(-1);
  if (bgTag && backgrounds.has(bgTag) && bgTag !== backdrop) setBackdrop(bgTag);
  const portrait = portraitFor(speaker, tagValues(current.tags, 'expr').at(-1));

  return (
    <div className="stage" style={{ backgroundImage: `url(/art/bg/${backdrop}.webp)` }}>
      {portrait && <img className="portrait" src={`/art/chars/${portrait}.webp`} alt="" />}
      <div className="dialogue">
        <h1
          lang={speaker && speaker in names ? 'ja' : undefined}
          className={speaker && !(speaker in names) ? 'sr-only' : undefined}
        >
          {(speaker && names[speaker]) ?? t('reader')}
        </h1>
        <div aria-live="polite" aria-atomic="true">
          {liveRegionReady && current.text && (
            <p>
              <JapaneseText
                segments={line.segments}
                ruby={showRuby}
                clues={clues}
                addClue={addClue}
                catalog={evidence?.catalog}
              />
            </p>
          )}
        </div>
        {showEnglish && translation && <p lang="en">{translation}</p>}
        {(revealEnglish || revealRuby) && (
          <button
            type="button"
            aria-expanded={revealed}
            onClick={() => setRevealedBeat(revealed ? null : current)}
          >
            {t(revealed ? hideLabel : revealLabel)}
          </button>
        )}{' '}
        {voice && spoken && (
          <button type="button" onClick={speak}>
            {t('speak')}
          </button>
        )}
        {contradiction && evidence && (
          <Present
            key={contradiction}
            owned={evidence.owned}
            catalog={evidence.catalog}
            difficulty={difficulty}
            submit={evidence.submit}
            firstCard={firstEvidence}
          />
        )}
        {choices.length ? (
          <ul>
            {choices.map((choice, index) => {
              const english = tagValues(choice.tags, 'en').at(-1);
              const text = (
                <JapaneseText
                  segments={choice.segments}
                  ruby={showRuby}
                  clues={clues}
                  addClue={addClue}
                  catalog={evidence?.catalog}
                />
              );
              const hasClue = choice.segments.some((segment) => segment.kind === 'clue');
              return (
                <li key={choice.index}>
                  {hasClue && <>{text} </>}
                  <button
                    ref={index === 0 ? primaryAction : undefined}
                    type="button"
                    aria-label={
                      hasClue
                        ? `${t('choose')} ${choice.segments.map((segment) => segment.base).join('')}`
                        : undefined
                    }
                    onClick={() => next(choice.index)}
                  >
                    {hasClue ? t('choose') : text}
                  </button>
                  {showEnglish && english && (
                    <>
                      {' '}
                      <span lang="en">{english}</span>
                    </>
                  )}
                </li>
              );
            })}
          </ul>
        ) : (
          !contradiction && (
            <p>
              <button ref={primaryAction} type="button" onClick={() => next()}>
                {t('next')}
              </button>
            </p>
          )
        )}
        <button className="quiet" type="button" onClick={back}>
          {t('back')}
        </button>
      </div>
    </div>
  );
}
