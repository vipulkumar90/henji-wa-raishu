import { useEffect, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { difficulties } from './engine/difficulty';
import { slots } from './engine/save';
import { setLanguage } from './i18n';
import { Reader } from './ui/Reader';
import { useGame } from './ui/useGame';

export default function App() {
  const { t, i18n } = useTranslation();
  const game = useGame();
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [languageError, setLanguageError] = useState(false);
  const heading = useRef<HTMLHeadingElement>(null);
  const language = i18n.resolvedLanguage === 'ja' ? 'ja' : 'en';
  const reading = game.current !== null;

  useEffect(() => {
    document.documentElement.lang = language;
    document.title = t('title');
  }, [language, t]);

  useEffect(() => {
    if (!reading) heading.current?.focus();
  }, [reading, settingsOpen]);

  if (game.current) {
    return (
      <main>
        {game.error && <p role="alert">{t(game.error)}</p>}
        <Reader
          current={game.current}
          difficulty={game.settings.difficulty}
          clues={game.clues}
          addClue={game.addClue}
          next={game.next}
          back={game.back}
        />
      </main>
    );
  }

  return (
    <main>
      <h1 ref={heading} tabIndex={-1}>
        {t(settingsOpen ? 'settings' : 'title')}
      </h1>
      {game.error && <p role="alert">{t(game.error)}</p>}
      {settingsOpen ? (
        <>
          <p>
            <label>
              {t('language')}{' '}
              <select
                value={language}
                onChange={(event) => {
                  const selected = event.currentTarget.value === 'ja' ? 'ja' : 'en';
                  try {
                    void setLanguage(selected);
                    setLanguageError(false);
                  } catch {
                    setLanguageError(true);
                  }
                }}
              >
                <option value="en" lang="en">
                  English
                </option>
                <option value="ja" lang="ja">
                  日本語
                </option>
              </select>
            </label>
          </p>
          {languageError && <p role="alert">{t('saveError')}</p>}
          <p>
            <label>
              {t('difficulty')}{' '}
              <select
                value={game.settings.difficulty}
                onChange={(event) => game.changeDifficulty(event.currentTarget.value)}
              >
                {difficulties.map((difficulty) => (
                  <option key={difficulty} value={difficulty}>
                    {t(difficulty)}
                  </option>
                ))}
              </select>
            </label>
          </p>
          <button type="button" onClick={() => setSettingsOpen(false)}>
            {t('back')}
          </button>
        </>
      ) : (
        <>
          {slots.map((slot) => {
            const save = game.saves[slot - 1];
            return (
              <section key={slot} aria-labelledby={`slot-${slot}`}>
                <h2 id={`slot-${slot}`}>{t('slot', { number: slot })}</h2>
                <button type="button" onClick={() => game.open(slot, save)}>
                  {t(save ? 'continue' : 'newGame')}
                </button>
                {save && (
                  <>
                    {' '}
                    <button
                      type="button"
                      onClick={(event) => {
                        if (window.confirm(t('confirmDelete', { number: slot }))) {
                          const primary = event.currentTarget.previousElementSibling;
                          if (primary instanceof HTMLButtonElement) primary.focus();
                          game.remove(slot);
                        }
                      }}
                    >
                      {t('delete')}
                    </button>
                  </>
                )}
              </section>
            );
          })}
          <p>
            <button type="button" onClick={() => setSettingsOpen(true)}>
              {t('settings')}
            </button>
          </p>
        </>
      )}
    </main>
  );
}
