import { useTranslation } from 'react-i18next';
import { docs } from './content';
import { Line } from './Line';

type Props = {
  ids: string[];
  furigana: boolean;
  english: boolean;
  onWord: (key: string, text: string) => void;
  active?: string | null;
  /** When set, each line can be chosen as evidence. */
  chosen?: string | null;
  onChoose?: (line: string) => void;
};

export function Papers({ ids, furigana, english, onWord, active, chosen, onChoose }: Props) {
  const { t } = useTranslation();
  return (
    <div className="papers">
      {ids.map((id) => (
        <article className="paper" key={id}>
          <h3>
            <Line text={docs[id].title} furigana={furigana} onWord={onWord} active={active} />
            {english && <small>{docs[id].en}</small>}
          </h3>
          <ul>
            {docs[id].lines.map(([line, text], index) => (
              <li key={line} data-chosen={chosen === line || undefined}>
                <Line text={text} furigana={furigana} onWord={onWord} active={active} />
                {onChoose && (
                  <button
                    type="button"
                    className="pin"
                    aria-pressed={chosen === line}
                    aria-label={t('case.pinLine', { title: docs[id].title, number: index + 1 })}
                    onClick={() => onChoose(line)}
                  />
                )}
              </li>
            ))}
          </ul>
        </article>
      ))}
    </div>
  );
}
