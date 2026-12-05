import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import { browserStorage } from './engine/storage';

export const languageKey = 'kd-lang';
export type Language = 'en' | 'ja';

const resources = {
  en: {
    translation: {
      title: 'Kissaten Detective',
      newGame: 'New Game',
      continue: 'Continue',
      delete: 'Delete',
      settings: 'Settings',
      slot: 'Slot {{number}}',
      language: 'Language',
      difficulty: 'Difficulty',
      guided: 'Guided',
      reading: 'Reading',
      immersion: 'Immersion',
      speak: 'Speak',
      back: 'Back to Menu',
      next: 'Next',
      end: 'End',
      choose: 'Choose',
      reader: 'Story',
      reveal: 'Show English',
      hide: 'Hide English',
      revealRuby: 'Show reading aids',
      hideRuby: 'Hide reading aids',
      revealBoth: 'Show reading aids and English',
      hideBoth: 'Hide reading aids and English',
      empty: 'Empty',
      ok: 'Saved game',
      corrupt: 'This save is damaged.',
      old: 'This save uses an unsupported version.',
      confirmDelete: 'Delete the save in slot {{number}}?',
      confirmOverwrite: 'Replace the save in slot {{number}} with a new game?',
      overwrite: 'Replace Save',
      cancel: 'Cancel',
      loadError: 'This save could not be opened.',
      saveError: 'Storage is unavailable. Some changes will only last for this session.',
    },
  },
  ja: {
    translation: {
      title: '喫茶店探偵',
      newGame: 'はじめから',
      continue: 'つづきから',
      delete: '削除',
      settings: '設定',
      slot: 'スロット {{number}}',
      language: '言語',
      difficulty: '難易度',
      guided: 'ガイド',
      reading: '読解',
      immersion: '没入',
      speak: '読み上げ',
      back: 'メニューに戻る',
      next: '次へ',
      end: 'おわり',
      choose: '選ぶ',
      reader: '物語',
      reveal: '英訳を表示',
      hide: '英訳を隠す',
      revealRuby: '読みの補助を表示',
      hideRuby: '読みの補助を隠す',
      revealBoth: '読みの補助と英訳を表示',
      hideBoth: '読みの補助と英訳を隠す',
      empty: '空き',
      ok: 'セーブデータあり',
      corrupt: 'セーブデータが破損しています。',
      old: 'このバージョンのセーブデータには対応していません。',
      confirmDelete: 'スロット{{number}}のセーブデータを削除しますか？',
      confirmOverwrite: 'スロット{{number}}のセーブデータを上書きして、新しく始めますか？',
      overwrite: '上書きする',
      cancel: 'キャンセル',
      loadError: 'セーブデータを開けませんでした。',
      saveError: 'ストレージを利用できません。一部の変更はこのセッション中のみ有効です。',
    },
  },
};

void i18n.use(initReactI18next).init({
  resources,
  lng: browserStorage.getItem(languageKey) === 'ja' ? 'ja' : 'en',
  fallbackLng: 'en',
  initAsync: false,
  interpolation: { escapeValue: false },
});

export function setLanguage(language: Language) {
  browserStorage.setItem(languageKey, language);
  return i18n.changeLanguage(language);
}

export default i18n;
