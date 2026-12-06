import { useEffect, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { canTry } from '../engine/board';
import type { BoardState, LinkResult } from '../engine/board';
import type { Clue } from '../engine/clues';
import type { Difficulty } from '../engine/difficulty';
import { ClueCards } from './ClueCards';

export function Board({
  state,
  catalog,
  difficulty,
  tryLink,
  removeLink,
}: {
  state: BoardState;
  catalog: ReadonlyMap<string, Clue>;
  difficulty: Difficulty;
  tryLink: (a: string, b: string) => LinkResult;
  removeLink: (a: string, b: string) => void;
}) {
  const { t } = useTranslation();
  const [selected, setSelected] = useState<string[]>([]);
  const [message, setMessage] = useState('');
  const heading = useRef<HTMLHeadingElement>(null);
  const linksHeading = useRef<HTMLHeadingElement>(null);
  const firstCard = useRef<HTMLButtonElement>(null);
  const [a, b] = selected;
  const ready = selected.length === 2 && canTry(state, a, b);
  const title = (id: string) => catalog.get(id)?.titleJa ?? id;

  useEffect(() => heading.current?.focus(), []);

  function select(id: string) {
    setMessage('');
    setSelected((previous) =>
      previous.includes(id)
        ? previous.filter((entry) => entry !== id)
        : [...previous.slice(-1), id],
    );
  }

  function submit() {
    const result = tryLink(a, b);
    setMessage(result === 'linked' ? 'linkAdded' : 'noLink');
    if (result === 'linked') {
      setSelected([]);
      firstCard.current?.focus();
    }
  }

  return (
    <section aria-labelledby="board-heading">
      <h1 id="board-heading" ref={heading} tabIndex={-1}>
        {t('board')}
      </h1>
      {state.owned.length > 1 && <p>{t('boardInstructions')}</p>}
      <ClueCards
        owned={state.owned}
        catalog={catalog}
        difficulty={difficulty}
        selection={selected}
        select={select}
        firstCard={firstCard}
      />
      <button type="button" onClick={submit} disabled={!ready}>
        {t('tryLink')}
      </button>
      <p role="status">{message && t(message)}</p>
      <h2 ref={linksHeading} tabIndex={-1}>
        {t('links')}
      </h2>
      {state.links.length ? (
        <ul>
          {state.links.map(([left, right]) => (
            <li key={JSON.stringify([left, right])}>
              <span lang="ja">{title(left)}</span>
              {' / '}
              <span lang="ja">{title(right)}</span>{' '}
              <button
                type="button"
                aria-label={t('removeNamedLink', { left: title(left), right: title(right) })}
                onClick={() => {
                  removeLink(left, right);
                  setMessage('linkRemoved');
                  linksHeading.current?.focus();
                }}
              >
                {t('removeLink')}
              </button>
            </li>
          ))}
        </ul>
      ) : (
        <p>{t('noLinks')}</p>
      )}
    </section>
  );
}
