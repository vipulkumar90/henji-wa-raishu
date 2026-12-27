import { useEffect, useMemo, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { portraitFor } from '../ui/art';
import { speakers } from '../ui/cast';
import { tagValues } from '../engine/story';
import { browserStorage } from '../engine/storage';
import { setLanguage } from '../i18n';
import { audio } from './audio';
import { Chalkboard } from './Chalkboard';
import { cases, docs, spoken, words } from './content';
import type { CaseId } from './content';
import { Line } from './Line';
import { answered, dueWords, looked, readMemory, writeMemory } from './memory';
import type { Memory } from './memory';
import { Papers } from './Papers';
import { Tray } from './Tray';
import { docLine, docOf, useCase } from './useCase';
import './case.css';

type Settings = { english: boolean; furigana: boolean; music: number; sfx: number };
const settingsKey = 'kd-case-settings';
const defaults: Settings = { english: true, furigana: false, music: 0.5, sfx: 0.8 };

function readSettings(): Settings {
  try {
    const value = JSON.parse(browserStorage.getItem(settingsKey) ?? '{}') as Partial<Settings>;
    const volume = (n: unknown, fallback: number) =>
      typeof n === 'number' && n >= 0 && n <= 1 ? n : fallback;
    return {
      english: value.english !== false,
      furigana: value.furigana === true,
      music: volume(value.music, defaults.music),
      sfx: volume(value.sfx, defaults.sfx),
    };
  } catch {
    return defaults;
  }
}

type Props = { id: CaseId; choose: (id: CaseId) => void; openClassic: () => void };

export default function Case({ id: caseId, choose, openClassic }: Props) {
  const { t, i18n } = useTranslation();
  const game = useCase(caseId);
  const { play } = game;
  const [settings, setSettings] = useState(readSettings);
  const [memory, setMemory] = useState<Memory>(() => readMemory(browserStorage));
  const [word, setWord] = useState<{ key: string; text: string } | null>(null);
  const [sheet, setSheet] = useState<'notebook' | 'settings' | 'credits' | null>(null);
  const [review, setReview] = useState<{ ids: string[]; beat?: string } | null>(null);
  const [reviewed, setReviewed] = useState('');
  const [chosen, setChosen] = useState<string[]>([]);
  const [notice, setNotice] = useState('');
  const [confirming, setConfirming] = useState(false);
  const nextButton = useRef<HTMLButtonElement>(null);
  const threadEnd = useRef<HTMLDivElement>(null);
  const language = i18n.resolvedLanguage === 'ja' ? 'ja' : 'en';

  useEffect(() => {
    document.documentElement.lang = language;
    document.title = t('title');
  }, [language, t]);
  useEffect(() => {
    browserStorage.setItem(settingsKey, JSON.stringify(settings));
    audio.setVolume(settings);
  }, [settings]);
  useEffect(() => writeMemory(browserStorage, memory), [memory]);
  useEffect(() => () => audio.stop(), []);

  const logLength = play?.log.length ?? 0;
  const [shownBeat, setShownBeat] = useState(play?.beat);
  if (shownBeat !== play?.beat) {
    setShownBeat(play?.beat);
    setWord(null);
    setChosen([]);
    setNotice('');
  }
  useEffect(() => {
    // Without a Next button, move focus to the replies, tray or papers. The group takes it, not its
    // first button, so a held Enter key cannot answer.
    const target = nextButton.current ?? document.querySelector<HTMLElement>('[data-focus]');
    target?.focus({ preventScroll: true });
    threadEnd.current?.scrollIntoView?.({ block: 'end' });
  }, [play?.beat, logLength]);

  const change = (part: Partial<Settings>) => setSettings((now) => ({ ...now, ...part }));
  const onWord = (key: string, text: string) => {
    audio.sfx('tap');
    if (word?.key === key) return setWord(null);
    setWord({ key, text });
    setMemory((now) => looked(now, key));
  };
  const speak = (text: string, rate?: number) =>
    setNotice(audio.speak(spoken(text), rate) ? '' : t('case.noVoice'));
  const reading = { furigana: settings.furigana, onWord, active: word?.key ?? null };

  const wordCard = word && (
    <WordCard id={word.key} story={word.text} close={() => setWord(null)} speak={speak} />
  );
  const sheets = sheet && (
    <Sheet title={t(`case.${sheet}`)} close={() => setSheet(null)}>
      {sheet === 'settings' && (
        <SettingsForm settings={settings} change={change} language={language} />
      )}
      {sheet === 'credits' && <Credits />}
      {sheet === 'notebook' && play && (
        <>
          {play.docs.length > 0 ? (
            <Papers ids={play.docs} english={settings.english} {...reading} />
          ) : (
            <p>{t('case.noPapers')}</p>
          )}
          <h3>{t('case.log')}</h3>
          <ol className="log">
            {play.log.map((entry, index) => (
              <li key={index}>
                {(entry.by ?? entry.msg) && (
                  <b lang="ja">{speakers[entry.me ? 'sumi' : (entry.by ?? entry.msg!)]}</b>
                )}
                <Line text={entry.text} {...reading} />
                {settings.english && entry.en && <small lang="en">{entry.en}</small>}
              </li>
            ))}
          </ol>
        </>
      )}
      {wordCard}
    </Sheet>
  );
  const board = review && (
    <Chalkboard
      ids={review.ids}
      onAnswer={(id, correct) => setMemory((now) => answered(now, id, correct))}
      onClose={() => setReview(null)}
      onDone={() => {
        if (review.beat) {
          setReviewed(review.beat);
          game.next();
        }
        setReview(null);
      }}
    />
  );

  if (!play) {
    const due = dueWords(memory);
    const canResume = game.saved && !game.saved.play.ended;
    return (
      <main className="case case-title">
        <img className="title-art" src={`/art/bg/${cases[caseId].art}.webp`} alt="" />
        <div
          className="ticket title-ticket"
          data-hidden={review !== null || sheet !== null || undefined}
          inert={review !== null || sheet !== null}
        >
          <h1 lang="ja">返事は来週</h1>
          <div className="title-cases" role="group" aria-label={t('case.pick')}>
            {(Object.keys(cases) as CaseId[]).map((id) => (
              <button
                key={id}
                type="button"
                className="title-case"
                lang="ja"
                aria-pressed={id === caseId}
                onClick={() => choose(id)}
              >
                {cases[id].title}
              </button>
            ))}
          </div>
          <p>{t(`case.pitch.${caseId}`)}</p>
          {notice && <p role="alert">{notice}</p>}
          <div className="title-actions">
            {canResume && (
              <button
                type="button"
                className="stamp"
                onClick={() => {
                  if (!game.resume()) setNotice(t('loadError'));
                }}
              >
                {t('case.continue')}
              </button>
            )}
            {confirming ? (
              <div className="confirm" role="group" aria-label={t('case.confirmRestart')}>
                <p>{t('case.confirmRestart')}</p>
                <button
                  type="button"
                  onClick={() => {
                    setConfirming(false);
                    setReviewed('');
                    game.start();
                  }}
                >
                  {t('case.restart')}
                </button>
                {/* Last, so it opens where the first tap was: a double tap cancels. */}
                <button type="button" onClick={() => setConfirming(false)}>
                  {t('cancel')}
                </button>
              </div>
            ) : (
              <button
                type="button"
                className={canResume ? '' : 'stamp'}
                onClick={() => {
                  if (canResume) return setConfirming(true);
                  setReviewed('');
                  game.start();
                }}
              >
                {t(game.saved ? 'case.restart' : 'case.start')}
              </button>
            )}
            {due.length > 0 && (
              <button type="button" onClick={() => setReview({ ids: due.slice(0, 10) })}>
                {t('case.review', { count: due.length })}
              </button>
            )}
          </div>
          <nav>
            <button type="button" className="plain" onClick={() => setSheet('settings')}>
              {t('settings')}
            </button>
            <button type="button" className="plain" onClick={() => setSheet('credits')}>
              {t('case.credits')}
            </button>
            <button type="button" className="plain" onClick={openClassic}>
              {t('case.classic')}
            </button>
          </nav>
        </div>
        {sheets}
        {board}
      </main>
    );
  }

  const { beat, entry, scene } = play;
  const first = beat.choices[0];
  const choiceTag = (name: string) => first && tagValues(first.tags, name)[0];
  const serving = choiceTag('serve');
  const [proving, pair] = choiceTag('evidence')?.split(' ') ?? [];
  const needed = pair ? 2 : 1;
  const thread = entry.msg ?? choiceTag('msg')?.split(' ')[0];
  const doc = tagValues(beat.tags, 'doc')[0];
  const voice = tagValues(beat.tags, 'voice').length > 0;
  const portrait = portraitFor(scene.actor, scene.expression);
  const wantsReview = tagValues(beat.tags, 'review').length > 0 && reviewed !== beat.text;

  function next() {
    if (!wantsReview) return game.next();
    const due = dueWords(memory).slice(0, 6);
    const extra = cases[caseId].keyWords.flatMap((text) => {
      const id = Object.keys(words).find((key) => words[key].word === text);
      return id && !due.includes(id) ? [id] : [];
    });
    setReview({ ids: [...due, ...extra].slice(0, Math.max(4, due.length)), beat: beat.text });
  }

  return (
    <main
      className="case"
      data-mode={thread ? 'phone' : serving ? 'tray' : proving ? 'proof' : 'talk'}
    >
      <div className="stage" aria-hidden="true">
        <img key={scene.bg} className="stage-bg" src={`/art/bg/${scene.bg}.webp`} alt="" />
        {scene.amb === 'rain' && <div className="rain" />}
        {portrait && !scene.bg.startsWith('cg_') && (
          <img
            key={scene.actor}
            className="actor"
            data-speaking={entry.by === scene.actor || undefined}
            src={`/art/chars/${portrait}.webp`}
            alt=""
          />
        )}
      </div>
      <div
        className="play"
        data-hidden={review !== null || sheet !== null || undefined}
        inert={review !== null || sheet !== null}
      >
        <header>
          <h1 lang="ja">{scene.title}</h1>
          <button
            type="button"
            aria-pressed={settings.english}
            onClick={() => change({ english: !settings.english })}
          >
            {t('case.english')}
          </button>
          <button
            type="button"
            aria-pressed={settings.furigana}
            onClick={() => change({ furigana: !settings.furigana })}
          >
            {t('case.furigana')}
          </button>
          <button type="button" onClick={() => setSheet('notebook')}>
            {t('case.notebook')}
          </button>
          <button type="button" onClick={() => setSheet('settings')}>
            {t('settings')}
          </button>
          <button type="button" onClick={game.leave}>
            {t('case.leave')}
          </button>
        </header>

        <div className="table">
          {play.proofs.length > 0 && proving && (
            <ol className="proofs" aria-label={t('case.proofs')}>
              {play.proofs.map((id) => (
                <li key={id} lang="ja">
                  {docLine(id)}
                </li>
              ))}
            </ol>
          )}
          {thread && (
            <section className="phone" aria-label={t('case.phone')}>
              <h2 lang="ja">{speakers[thread]}</h2>
              <ol aria-live="polite">
                {play.log
                  .filter((item) => item.msg === thread)
                  .map((item, index) => (
                    <li key={index} data-me={item.me || undefined}>
                      <Line text={item.text} {...reading} />
                    </li>
                  ))}
              </ol>
              <div ref={threadEnd} />
            </section>
          )}
          {doc && docs[doc] && <Papers ids={[doc]} english={settings.english} {...reading} />}
          {serving && (
            <Tray
              key={play.log.length}
              order={serving}
              serve={(value) => game.submit('served', value)}
            />
          )}
          {proving && (
            <Papers
              ids={play.docs}
              english={settings.english}
              chosen={chosen}
              onChoose={(line) =>
                setChosen((now) =>
                  now.includes(line)
                    ? now.filter((id) => id !== line)
                    : [...now, line].slice(-needed),
                )
              }
              {...reading}
            />
          )}
        </div>

        <section className="ticket" aria-label={t('reader')}>
          {entry.by && !entry.msg && (
            <p className="speaker" lang="ja">
              {speakers[entry.by]}
            </p>
          )}
          <div className="ticket-text" aria-live="polite">
            {!entry.msg && beat.text && (
              <p className="ja" key={beat.text}>
                <Line text={beat.text} {...reading} />
              </p>
            )}
            {settings.english && beat.text && (
              <p className="en" lang={language}>
                <span lang={entry.en ? 'en' : language}>{entry.en ?? t('case.readIt')}</span>
              </p>
            )}
          </div>
          {notice && <p role="status">{notice}</p>}
          {pair && (
            <ul className="chosen" aria-live="polite" aria-label={t('case.chosen')}>
              {chosen.map((id) => (
                <li key={id} lang="ja">
                  <small>{docOf(id)?.title}</small>
                  {docLine(id)}
                </li>
              ))}
            </ul>
          )}
          {!serving && !proving && beat.choices.length > 0 && !play.ended && (
            <div className="choices" tabIndex={-1} data-focus>
              {beat.choices.map((choice) => (
                <div key={choice.index}>
                  <button
                    type="button"
                    className="choice"
                    onClick={() => game.choose(choice.index)}
                  >
                    <span lang="ja">{choice.text}</span>
                    {settings.english && <small lang="en">{tagValues(choice.tags, 'en')[0]}</small>}
                  </button>
                </div>
              ))}
            </div>
          )}
          <div className="ticket-foot">
            {beat.text && (
              <button type="button" className="plain" onClick={() => speak(beat.text)}>
                {t(voice ? 'case.playVoice' : 'case.listen')}
              </button>
            )}
            {beat.text && (
              <button type="button" className="plain" onClick={() => speak(beat.text, 0.65)}>
                {t('case.slow')}
              </button>
            )}
            {proving && (
              <button
                type="button"
                className="stamp"
                disabled={chosen.length < needed}
                onClick={() => game.submit('shown', chosen.join('+'))}
              >
                {t(pair ? 'case.showPair' : 'case.show')}
              </button>
            )}
            {!beat.choices.length && !play.ended && (
              <button
                type="button"
                ref={nextButton}
                className="stamp"
                onClick={(event) => {
                  // The second click of a double tap would skip a line unread.
                  if (event.detail < 2) next();
                }}
              >
                {t(wantsReview ? 'case.toBoard' : 'case.next')}
              </button>
            )}
            {play.ended && (
              <button type="button" className="stamp" autoFocus onClick={game.leave}>
                {t('case.finish')}
              </button>
            )}
          </div>
        </section>
        {!sheet && wordCard}
      </div>
      {sheets}
      {board}
    </main>
  );
}

function WordCard({
  id,
  story,
  close,
  speak,
}: {
  id: string;
  story: string;
  close: () => void;
  speak: (text: string) => void;
}) {
  const { t } = useTranslation();
  const word = words[id];
  useEffect(() => {
    // The note takes room, so bring the tapped word back into view.
    document.querySelector('.word[aria-pressed="true"]')?.scrollIntoView?.({ block: 'nearest' });
  }, [id, story]);
  return (
    <aside
      className="word-card"
      aria-label={t('case.wordCard')}
      aria-live="polite"
      onKeyDown={(event) => event.key === 'Escape' && close()}
    >
      <p className="word-head" lang="ja">
        <b>{word.word}</b> {word.reading !== word.word && word.reading}
      </p>
      <p lang="en">{word.meaning}</p>
      {word.example ? (
        <p className="word-example">
          <span lang="ja">{word.example[0]}</span>
          <small lang="en">{word.example[1]}</small>
        </p>
      ) : (
        /* A title that is only the word itself is not an example. */
        story.length > word.word.length + 3 && (
          <p className="word-example">
            <span lang="ja">{story}</span>
            <small>{t('case.fromStory')}</small>
          </p>
        )
      )}
      <div>
        <button type="button" className="plain" onClick={() => speak(word.reading)}>
          {t('case.listen')}
        </button>
        <a
          href={`https://jisho.org/search/${encodeURIComponent(word.word)}`}
          target="_blank"
          rel="noreferrer"
        >
          Jisho
        </a>
        <button type="button" className="plain" onClick={close}>
          {t('case.close')}
        </button>
      </div>
    </aside>
  );
}

function Sheet({
  title,
  close,
  children,
}: {
  title: string;
  close: () => void;
  children: React.ReactNode;
}) {
  const { t } = useTranslation();
  const dialog = useRef<HTMLDialogElement>(null);
  useEffect(() => {
    const element = dialog.current;
    element?.showModal?.();
    return () => element?.close?.();
  }, []);
  return (
    <dialog ref={dialog} className="sheet" aria-label={title} onClose={close}>
      <header>
        <h2>{title}</h2>
        <button type="button" onClick={close}>
          {t('case.close')}
        </button>
      </header>
      {children}
    </dialog>
  );
}

function SettingsForm({
  settings,
  change,
  language,
}: {
  settings: Settings;
  change: (part: Partial<Settings>) => void;
  language: 'en' | 'ja';
}) {
  const { t } = useTranslation();
  const slider = (name: 'music' | 'sfx') => (
    <label>
      {t(`case.${name}`)}
      <input
        type="range"
        min="0"
        max="1"
        step="0.05"
        value={settings[name]}
        onChange={(event) => change({ [name]: Number(event.currentTarget.value) })}
      />
    </label>
  );
  const toggle = (name: 'english' | 'furigana') => (
    <label>
      {t(`case.${name}Long`)}
      <input
        type="checkbox"
        checked={settings[name]}
        onChange={(event) => change({ [name]: event.currentTarget.checked })}
      />
    </label>
  );
  return (
    <div className="settings">
      {toggle('english')}
      {toggle('furigana')}
      {slider('music')}
      {slider('sfx')}
      <label>
        {t('language')}
        <select
          value={language}
          onChange={(event) => void setLanguage(event.currentTarget.value === 'ja' ? 'ja' : 'en')}
        >
          <option value="en">English</option>
          <option value="ja">日本語</option>
        </select>
      </label>
    </div>
  );
}

function Credits() {
  const ids = useMemo(() => Object.values(words).flatMap((word) => word.example?.[2] ?? []), []);
  const by = 'https://creativecommons.org/licenses/by/4.0/';
  return (
    <div className="credits" lang="en">
      <h3>Dictionary</h3>
      <p>
        Word meanings come from{' '}
        <a href="https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project">JMdict</a>,
        the property of the{' '}
        <a href="https://www.edrdg.org/">Electronic Dictionary Research and Development Group</a>,
        used in conformance with the Group’s{' '}
        <a href="https://www.edrdg.org/edrdg/licence.html">licence</a> (CC BY-SA 4.0). Meanings are
        shortened, and some are written for this story. The word file is shared under the same
        licence.
      </p>
      <p>
        Example sentences come from <a href="https://tatoeba.org">Tatoeba</a> (
        <a href="https://creativecommons.org/licenses/by/2.0/fr/">CC BY 2.0 FR</a>), through{' '}
        <a href="https://github.com/scriptin/jmdict-simplified">jmdict-simplified</a>.
      </p>
      <details>
        <summary>Sentence sources and authors</summary>
        <p>
          {ids.map((id) => (
            <a key={id} href={`https://tatoeba.org/sentences/show/${id}`}>
              #{id}{' '}
            </a>
          ))}
        </p>
      </details>
      <h3>Music</h3>
      <p>
        “Bossa Antigua”, “I Knew a Guy”, “Night on the Docks - Piano” and “Almost New” by Kevin
        MacLeod (<a href="https://incompetech.com">incompetech.com</a>), licensed under{' '}
        <a href={by}>CC BY 4.0</a>. Files were compressed.
      </p>
      <h3>Sound effects</h3>
      <p>
        “
        <a href="https://developers.meta.com/vr/downloads/package/oculus-audio-pack-1/">
          Oculus Audio Pack 01
        </a>
        ” by Oculus VR, LLC, licensed under <a href={by}>CC BY 4.0</a>, from{' '}
        <a href="https://github.com/facebookincubator/Meta-open-sound">Meta Open Sound</a>. Files
        were renamed.
      </p>
      <h3>Art</h3>
      <p>Pictures were made with an AI image model and checked by hand.</p>
    </div>
  );
}
