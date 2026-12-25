import { tokensFor } from './content';

type Props = {
  text: string;
  furigana: boolean;
  onWord: (key: string, text: string) => void;
  active?: string | null;
};

/** Japanese text where every word can be tapped for its meaning. */
export function Line({ text, furigana, onWord, active }: Props) {
  return (
    <span lang="ja" className="line">
      {tokensFor(text).map(([parts, key], index) => {
        const body = parts.map(([base, reading], part) =>
          reading && (furigana || active === key) ? (
            <ruby key={part}>
              {base}
              <rt>{reading}</rt>
            </ruby>
          ) : (
            <span key={part}>{base}</span>
          ),
        );
        // A span, not <button>: buttons cannot wrap inside a sentence.
        return key ? (
          <span
            key={index}
            role="button"
            tabIndex={0}
            className="word"
            aria-pressed={active === key}
            onClick={() => onWord(key, text)}
            onKeyDown={(event) => {
              if (event.key !== 'Enter' && event.key !== ' ') return;
              event.preventDefault();
              onWord(key, text);
            }}
          >
            {body}
          </span>
        ) : (
          <span key={index}>{body}</span>
        );
      })}
    </span>
  );
}
