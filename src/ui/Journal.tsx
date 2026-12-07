import { useTranslation } from 'react-i18next';
import type { Difficulty } from '../engine/difficulty';
import { cards } from './casebook';

export function Journal({
  earned,
  difficulty,
}: {
  earned: { yokai: readonly string[]; notes: readonly string[] };
  difficulty: Difficulty;
}) {
  const { t } = useTranslation();
  const ids = [...earned.yokai, ...earned.notes].filter((id) => id in cards);
  return (
    <section aria-labelledby="casebook-heading" className="casebook">
      <h2 id="casebook-heading">{t('casebook')}</h2>
      {ids.length === 0 ? (
        <p>{t('noCards')}</p>
      ) : (
        <ul>
          {ids.map((id) => {
            const card = cards[id];
            return (
              <li key={id} className="card">
                <h3 lang="ja">{card.titleJa}</h3>
                <p lang="ja">{card.ja}</p>
                {difficulty !== 'immersion' && <p lang="en">{card.en}</p>}
              </li>
            );
          })}
        </ul>
      )}
    </section>
  );
}
