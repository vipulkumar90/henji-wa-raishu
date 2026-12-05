import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';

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
      confirmDelete: 'Delete the save in slot {{number}}?',
      loadError: 'This save could not be opened.',
      saveError: 'The game could not write to storage.',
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
      confirmDelete: 'スロット{{number}}のセーブデータを削除しますか？',
      loadError: 'セーブデータを開けませんでした。',
      saveError: 'データを保存できませんでした。',
    },
  },
};

function readLanguage(): Language {
  try {
    return typeof window !== 'undefined' && window.localStorage.getItem(languageKey) === 'ja'
      ? 'ja'
      : 'en';
  } catch {
    return 'en';
  }
}

void i18n.use(initReactI18next).init({
  resources,
  lng: readLanguage(),
  fallbackLng: 'en',
  initAsync: false,
  interpolation: { escapeValue: false },
});

export function setLanguage(language: Language) {
  globalThis.localStorage.setItem(languageKey, language);
  return i18n.changeLanguage(language);
}

export default i18n;
