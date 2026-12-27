import { useState } from 'react';
import { useTranslation } from 'react-i18next';
import { audio } from './audio';
import { orders } from './content';
import type { Option } from './content';

const Item = ({ id }: { id: string }) => (
  <img src={`/art/items/${id}.webp`} alt="" draggable={false} />
);

export function Tray({ order, serve }: { order: string; serve: (value: string) => void }) {
  const { t } = useTranslation();
  const spec = orders[order];
  const [picked, setPicked] = useState<string[]>([]);
  const size = spec.kind === 'mix' ? spec.groups.length : spec.options.length;
  const ready = picked.filter(Boolean).length === size;

  function pick(position: number, id: string) {
    audio.sfx('cup');
    setPicked((now) => {
      if (spec.kind === 'sequence')
        return now.includes(id) ? now.filter((x) => x !== id) : [...now, id];
      const next = Array.from({ length: size }, (_, index) => now[index] ?? '');
      next[position] = id;
      return next;
    });
  }

  const all: Option[] = spec.kind === 'mix' ? spec.groups.flatMap((g) => g.options) : spec.options;
  let shown = picked.flatMap((id) => all.find((option) => option.id === id)?.item ?? []);
  // Milk poured into a hot blend is one cup, not two.
  if (picked.includes('in'))
    shown = shown.filter((item) => item !== (picked[0] === 'iced' ? 'milky' : 'blend'));

  const button = (option: Option, position: number) => {
    const place = picked.indexOf(option.id);
    return (
      <button
        key={option.id}
        type="button"
        className="tray-option"
        aria-pressed={place >= 0}
        onClick={() => pick(position, option.id)}
      >
        {option.item && <Item id={option.item} />}
        <span lang="ja">{option.label}</span>
        {spec.kind === 'sequence' && place >= 0 && <b className="place">{place + 1}</b>}
      </button>
    );
  };

  return (
    <section className="tray-panel" tabIndex={-1} data-focus aria-label={t('case.tray')}>
      <div className="tray" aria-hidden="true">
        {shown.map((item, index) => (
          <Item key={`${item}-${index}`} id={item} />
        ))}
      </div>
      <div className="tray-controls">
        {spec.kind === 'mix' ? (
          spec.groups.map((group, index) => (
            <div className="tray-row" role="group" aria-label={group.name} key={group.name}>
              <b lang="ja">{group.name}</b>
              {group.options.map((option) => button(option, index))}
            </div>
          ))
        ) : (
          <div className="tray-row" role="group" aria-label={t('case.sequence')}>
            <b className="wide">{t('case.sequence')}</b>
            {spec.options.map((option) => button(option, 0))}
          </div>
        )}
        <button
          type="button"
          className="stamp"
          disabled={!ready}
          onClick={() => serve(picked.join(','))}
        >
          {t('case.serve')}
        </button>
      </div>
    </section>
  );
}
