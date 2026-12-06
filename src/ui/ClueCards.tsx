import { Fragment, useState } from 'react';
import type { Ref } from 'react';
import { useTranslation } from 'react-i18next';
import type { Clue } from '../engine/clues';
import { visibleLine } from '../engine/difficulty';
import type { Difficulty } from '../engine/difficulty';
import { parseLine } from '../engine/markup';

function ClueExhibit({ clue, difficulty }: { clue: Clue; difficulty: Difficulty }) {
  const { t } = useTranslation();
  const [revealed, setRevealed] = useState(false);
  const lines = clue.lines.map((line) => visibleLine(parseLine(line), [], difficulty));
  const { showRuby, english } = visibleLine([], [], difficulty);
  const hasRuby = !showRuby && lines.some((line) => line.segments.some((s) => s.kind === 'ruby'));
  const hasEnglish = english === 'tap' && Boolean(clue.titleEn || clue.enLines?.length);
  const reveal = hasRuby ? (hasEnglish ? 'revealBoth' : 'revealRuby') : 'reveal';
  const hide = hasRuby ? (hasEnglish ? 'hideBoth' : 'hideRuby') : 'hide';

  return (
    <div>
      {lines.map((line, index) => (
        <p lang="ja" key={index}>
          {line.segments.map((segment, position) => {
            if (segment.kind === 'clue') {
              return (
                <span className="clue-span" key={position}>
                  {segment.base}
                </span>
              );
            }
            if (segment.kind === 'ruby' && (showRuby || revealed)) {
              return (
                <ruby key={position}>
                  {segment.base}
                  <rt>{segment.reading}</rt>
                </ruby>
              );
            }
            return <Fragment key={position}>{segment.base}</Fragment>;
          })}
        </p>
      ))}
      {(english === 'always' || revealed) && (
        <div lang="en">
          {clue.titleEn && <p>{clue.titleEn}</p>}
          {clue.enLines?.map((entry, index) => (
            <p key={index}>{entry}</p>
          ))}
        </div>
      )}
      {(hasRuby || hasEnglish) && (
        <button type="button" aria-expanded={revealed} onClick={() => setRevealed(!revealed)}>
          {t(revealed ? hide : reveal)}
        </button>
      )}
    </div>
  );
}

export function ClueCards({
  owned,
  catalog,
  difficulty,
  selection,
  select,
  firstCard,
}: {
  owned: readonly string[];
  catalog: ReadonlyMap<string, Clue>;
  difficulty: Difficulty;
  selection: readonly string[];
  select: (id: string) => void;
  firstCard?: Ref<HTMLButtonElement>;
}) {
  const { t } = useTranslation();
  const [openId, setOpenId] = useState<string>();
  if (!owned.length) return <p>{t('noClues')}</p>;

  const clues = owned.map(
    (id): Clue => catalog.get(id) ?? { id, kind: 'note', titleJa: id, lines: [] },
  );

  return (
    <ul>
      {clues.map((clue, index) => (
        <li key={clue.id}>
          <button
            className="clue-card"
            ref={index === 0 ? firstCard : undefined}
            type="button"
            aria-pressed={selection.includes(clue.id)}
            onClick={() => {
              setOpenId(clue.id);
              select(clue.id);
            }}
          >
            <span lang="ja">{clue.titleJa}</span>
          </button>{' '}
          <span>{t(`clueKind.${clue.kind}`)}</span>
          {openId === clue.id && <ClueExhibit clue={clue} difficulty={difficulty} />}
        </li>
      ))}
    </ul>
  );
}
