import { useEffect, useRef, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { difficulties } from './engine/difficulty';
import { slots } from './engine/save';
import type { Slot } from './engine/save';
import { setLanguage } from './i18n';
import { Board } from './ui/Board';
import { Journal } from './ui/Journal';
import { Route } from './ui/Route';
import { Reader } from './ui/Reader';
import { useGame } from './ui/useGame';

export default function App() {
  const { t, i18n } = useTranslation();
  const game = useGame();
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [boardOpen, setBoardOpen] = useState(false);
  const boardTrigger = useRef<HTMLButtonElement>(null);
  const [pending, setPending] = useState<{ slot: Slot; action: 'overwrite' | 'delete' } | null>(
    null,
  );
  const confirmTrigger = useRef<HTMLButtonElement>(null);
  const confirmPrompt = useRef<HTMLParagraphElement>(null);
  const errorMessage = useRef<HTMLParagraphElement>(null);
  const heading = useRef<HTMLHeadingElement>(null);
  const language = i18n.resolvedLanguage === 'ja' ? 'ja' : 'en';
  const reading = game.current !== null;
  const alerts = (
    <>
      {game.error && (
        <p ref={errorMessage} role="alert" tabIndex={-1}>
          {t(game.error)}
        </p>
      )}
      {game.temporaryStorage && <p role="status">{t('saveError')}</p>}
      {(game.catalogErrors.length > 0 || game.missingClues.length > 0) && (
        <div role="status">
          <p>{t('clueLoadNotice')}</p>
          <ul>
            {[...new Set(game.catalogErrors)].map((message) => (
              <li key={`catalog-${message}`}>{message}</li>
            ))}
            {game.missingClues.map((id) => (
              <li key={`missing-${id}`}>{t('missingClue', { id })}</li>
            ))}
          </ul>
        </div>
      )}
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

  useEffect(() => {
    if (game.error) errorMessage.current?.focus();
  }, [game.error]);

  function openSlot(slot: Slot, action: Parameters<typeof game.open>[1]) {
    setPending(null);
    if (game.open(slot, action) === 'loadError') errorMessage.current?.focus();
  }

  function cancelConfirm() {
    setPending(null);
    confirmTrigger.current?.focus();
  }

  if (game.current) {
    return (
      <main
        onKeyDown={(event) => {
          if (boardOpen && event.key === 'Escape') {
            event.preventDefault();
            setBoardOpen(false);
            boardTrigger.current?.focus();
          }
        }}
      >
        {alerts}
        <button
          className="board-toggle"
          ref={boardTrigger}
          type="button"
          aria-expanded={boardOpen}
          onClick={() => setBoardOpen(!boardOpen)}
        >
          {t(boardOpen ? 'closeBoard' : 'board')}
        </button>
        <div hidden={boardOpen}>
          <Reader
            current={game.current}
            difficulty={game.settings.difficulty}
            clues={game.clues}
            addClue={game.addClue}
            next={game.next}
            back={game.back}
            nextChapter={game.hasNextChapter ? game.nextChapter : undefined}
            evidence={{ owned: game.board.owned, catalog: game.catalog, submit: game.presentClue }}
          />
        </div>
        {boardOpen && (
          <div className="board-wrap">
            <Route chapter={game.chapter % 7} />
            <Board
              state={game.board}
              catalog={game.catalog}
              difficulty={game.settings.difficulty}
              tryLink={game.linkClues}
              removeLink={game.unlinkClues}
            />
            <Journal earned={game.casebook} difficulty={game.settings.difficulty} />
          </div>
        )}
      </main>
    );
  }

  return (
    <main
      className="title-screen"
      style={{ backgroundImage: 'url(/art/bg/cafe_day.webp)' }}
      onKeyDown={(event) => {
        if (event.key === 'Escape' && pending) {
          event.preventDefault();
          cancelConfirm();
        }
      }}
    >
      <div className="title-panel">
        <h1 ref={heading} tabIndex={-1}>
          {t(settingsOpen ? 'settings' : 'title')}
        </h1>
        {!settingsOpen && (
          <p className="subtitle" lang={language === 'ja' ? 'en' : 'ja'}>
            {language === 'ja' ? 'Reply Next Week' : '返事は来週'}
          </p>
        )}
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
            <div className="slots">
              {slots.map((slot) => {
                const { status } = game.saves[slot - 1];
                const action = pending?.slot === slot ? pending.action : null;
                return (
                  <section key={slot} aria-labelledby={`slot-${slot}`}>
                    <h2 id={`slot-${slot}`}>{t('slot', { number: slot })}</h2>
                    <p>{t(status)}</p>
                    {status === 'ok' && (
                      <button type="button" onClick={() => openSlot(slot, 'continue')}>
                        {t('continue')}
                      </button>
                    )}{' '}
                    <button
                      type="button"
                      onClick={(event) => {
                        if (status === 'empty') {
                          openSlot(slot, 'new');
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
                            if (action === 'overwrite') openSlot(slot, 'overwrite');
                            else {
                              setPending(null);
                              game.remove(slot);
                              heading.current?.focus();
                            }
                          }}
                        >
                          {t(action)}
                        </button>{' '}
                        <button type="button" onClick={cancelConfirm}>
                          {t('cancel')}
                        </button>
                      </div>
                    )}
                  </section>
                );
              })}
            </div>
            <p>
              <button
                className="quiet"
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
      </div>
    </main>
  );
}
