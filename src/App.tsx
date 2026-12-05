import { useEffect, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { difficulties } from './engine/difficulty';
import { slots } from './engine/save';
import type { Slot } from './engine/save';
import { setLanguage } from './i18n';
import { Reader } from './ui/Reader';
import { useGame } from './ui/useGame';

export default function App() {
  const { t, i18n } = useTranslation();
  const game = useGame();
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [pending, setPending] = useState<{ slot: Slot; action: 'overwrite' | 'delete' } | null>(
    null,
  );
  const confirmTrigger = useRef<HTMLButtonElement>(null);
  const confirmPrompt = useRef<HTMLParagraphElement>(null);
  const heading = useRef<HTMLHeadingElement>(null);
  const language = i18n.resolvedLanguage === 'ja' ? 'ja' : 'en';
  const reading = game.current !== null;
  const alerts = (
    <>
      {game.error && <p role="alert">{t(game.error)}</p>}
      {game.temporaryStorage && <p role="status">{t('saveError')}</p>}
    </>
  );

  useEffect(() => {
    document.documentElement.lang = language;
    document.title = t('title');
  }, [language, t]);

  useEffect(() => {
    if (!reading) heading.current?.focus();
  }, [reading, settingsOpen]);

  useEffect(() => {
    if (pending) confirmPrompt.current?.focus();
  }, [pending]);

  if (game.current) {
    return (
      <main>
        {alerts}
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
      {alerts}
      {settingsOpen ? (
        <>
          <p>
            <label>
              {t('language')}{' '}
              <select
                value={language}
                onChange={(event) => {
                  const selected = event.currentTarget.value === 'ja' ? 'ja' : 'en';
                  void setLanguage(selected);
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
            const { status } = game.saves[slot - 1];
            const action = pending?.slot === slot ? pending.action : null;
            return (
              <section key={slot} aria-labelledby={`slot-${slot}`}>
                <h2 id={`slot-${slot}`}>{t('slot', { number: slot })}</h2>
                <p>{t(status)}</p>
                {status === 'ok' && (
                  <button
                    type="button"
                    onClick={() => {
                      setPending(null);
                      game.open(slot, 'continue');
                    }}
                  >
                    {t('continue')}
                  </button>
                )}{' '}
                <button
                  type="button"
                  onClick={(event) => {
                    if (status === 'empty') {
                      setPending(null);
                      game.open(slot, 'new');
                    } else {
                      confirmTrigger.current = event.currentTarget;
                      setPending({ slot, action: 'overwrite' });
                    }
                  }}
                >
                  {t('newGame')}
                </button>
                {status !== 'empty' && (
                  <>
                    {' '}
                    <button
                      type="button"
                      onClick={(event) => {
                        confirmTrigger.current = event.currentTarget;
                        setPending({ slot, action: 'delete' });
                      }}
                    >
                      {t('delete')}
                    </button>
                  </>
                )}
                {action && (
                  <div role="group" aria-labelledby={`confirm-${slot}`}>
                    <p id={`confirm-${slot}`} ref={confirmPrompt} tabIndex={-1}>
                      {t(action === 'overwrite' ? 'confirmOverwrite' : 'confirmDelete', {
                        number: slot,
                      })}
                    </p>
                    <button
                      type="button"
                      onClick={() => {
                        setPending(null);
                        if (action === 'overwrite') game.open(slot, 'overwrite');
                        else {
                          game.remove(slot);
                          heading.current?.focus();
                        }
                      }}
                    >
                      {t(action)}
                    </button>{' '}
                    <button
                      type="button"
                      onClick={() => {
                        setPending(null);
                        confirmTrigger.current?.focus();
                      }}
                    >
                      {t('cancel')}
                    </button>
                  </div>
                )}
              </section>
            );
          })}
          <p>
            <button
              type="button"
              onClick={() => {
                setPending(null);
                setSettingsOpen(true);
              }}
            >
              {t('settings')}
            </button>
          </p>
        </>
      )}
    </main>
  );
}
