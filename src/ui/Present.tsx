import { useState } from 'react';
import type { Ref } from 'react';
import { useTranslation } from 'react-i18next';
import type { Clue } from '../engine/clues';
import type { Difficulty } from '../engine/difficulty';
import { ClueCards } from './ClueCards';

export function Present({
  owned,
  catalog,
  difficulty,
  submit,
  firstCard,
}: {
  owned: readonly string[];
  catalog: ReadonlyMap<string, Clue>;
  difficulty: Difficulty;
  submit: (id: string) => void;
  firstCard?: Ref<HTMLButtonElement>;
}) {
  const { t } = useTranslation();
  const [selected, setSelected] = useState<string>();

  return (
    <section aria-labelledby="present-heading">
      <h2 id="present-heading">{t('presentEvidence')}</h2>
      <ClueCards
        owned={owned}
        catalog={catalog}
        difficulty={difficulty}
        selection={selected ? [selected] : []}
        select={(id) => setSelected(id === selected ? undefined : id)}
        firstCard={firstCard}
      />
      <button
        type="button"
        disabled={!selected || !owned.includes(selected) || !catalog.has(selected)}
        onClick={() => {
          if (!selected) return;
          setSelected(undefined);
          submit(selected);
        }}
      >
        {t('present')}
      </button>
    </section>
  );
}
