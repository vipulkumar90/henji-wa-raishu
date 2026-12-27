import { useState } from 'react';
import { useTranslation } from 'react-i18next';
import { choicesFor } from './memory';
import { words } from './content';
import { audio } from './audio';

type Props = {
  ids: string[];
  onAnswer: (id: string, correct: boolean) => void;
  onDone: () => void;
  onClose: () => void;
};

const focusOnMount = (element: HTMLElement | null) => element?.focus();

/** Kanji first, no reading: the player picks the meaning, then sees the reading. */
export function Chalkboard({ ids, onAnswer, onDone, onClose }: Props) {
  const { t } = useTranslation();
  const [index, setIndex] = useState(0);
  const [picked, setPicked] = useState<string | null>(null);
  const [right, setRight] = useState(0);
  const id = ids[index];
  if (!id)
    return (
      <section className="board" aria-label={t('case.board')}>
        <p className="board-word" lang="ja">
          {right} / {ids.length}
        </p>
        <p>{t(right === ids.length ? 'case.boardPerfect' : 'case.boardDone')}</p>
        <button type="button" className="chalk" autoFocus onClick={onDone}>
          {t('case.next')}
        </button>
      </section>
    );
  const word = words[id];
  return (
    <section className="board" aria-label={t('case.board')}>
      <button type="button" className="chalk board-close" onClick={onClose}>
        {t('case.close')}
      </button>
      <p key={id} ref={focusOnMount} tabIndex={-1}>
        {t('case.boardAsk', { number: index + 1, total: ids.length })}
      </p>
      <p className="board-word" lang="ja">
        {picked ? (
          <ruby>
            {word.word}
            <rt>{word.reading}</rt>
          </ruby>
        ) : (
          word.word
        )}
      </p>
      <div className="board-choices">
        {choicesFor(id, index + word.word.length).map((choice) => (
          <button
            key={choice}
            type="button"
            className="chalk"
            data-result={
              picked
                ? choice === id
                  ? 'right'
                  : choice === picked
                    ? 'wrong'
                    : undefined
                : undefined
            }
            aria-disabled={picked !== null}
            onClick={() => {
              if (picked) return;
              setPicked(choice);
              const correct = choice === id;
              if (correct) setRight(right + 1);
              audio.sfx(correct ? 'thread' : 'wrong');
              onAnswer(id, correct);
            }}
          >
            {words[choice].meaning}
          </button>
        ))}
      </div>
      <div className="board-foot" aria-live="polite">
        {picked && (
          <>
            <p>
              {t(picked === id ? 'case.boardRight' : 'case.boardWrong', { meaning: word.meaning })}
            </p>
            {word.example && <p lang="ja">{word.example[0]}</p>}
            <button
              type="button"
              className="chalk"
              autoFocus
              onClick={() => {
                setPicked(null);
                setIndex(index + 1);
              }}
            >
              {t('case.next')}
            </button>
          </>
        )}
      </div>
    </section>
  );
}
