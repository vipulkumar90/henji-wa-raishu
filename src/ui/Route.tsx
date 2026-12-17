import { useTranslation } from 'react-i18next';

// One stop per chapter, in play order; every volume has seven chapters on this same route.
const stops = [
  { ja: '響野・若松', en: 'Hibikino · Wakamatsu' },
  { ja: '小倉', en: 'Kokura' },
  { ja: '博多', en: 'Hakata' },
  { ja: '大阪', en: 'Osaka' },
  { ja: '名古屋', en: 'Nagoya' },
  { ja: '東京', en: 'Tokyo' },
  { ja: '響野・若松', en: 'Hibikino · Wakamatsu' },
] as const;

export function Route({ chapter }: { chapter: number }) {
  const { t, i18n } = useTranslation();
  const english = i18n.resolvedLanguage !== 'ja';
  return (
    <nav aria-label={t('route')} className="route">
      <h2>{t('route')}</h2>
      <ol>
        {stops.map((stop, index) => (
          <li
            key={index}
            aria-current={index === chapter ? 'step' : undefined}
            data-state={index < chapter ? 'done' : index === chapter ? 'here' : 'ahead'}
          >
            <span lang="ja">{stop.ja}</span>
            {english && <span lang="en">{stop.en}</span>}
          </li>
        ))}
      </ol>
    </nav>
  );
}
