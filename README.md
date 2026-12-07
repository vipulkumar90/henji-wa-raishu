# 返事は来週 / Reply Next Week

A mystery visual novel that teaches Japanese. Three planned cases set around Hibikino and Wakamatsu in Kitakyushu, with trips to Kokura, Hakata, Osaka, Nagoya and Tokyo. Every deduction depends on reading a real Japanese clue: a particle, a receipt, a dialect ending.

![The reader in Chapter 6: a Tokyo workshop, dialogue with furigana and English](docs/img/reader.png)

**Live:** https://henji-wa-raishu.career-bloom.workers.dev. **Status:** Volume 1 (*Who Gets the Sixth Cup?*, seven chapters from Hibikino to Tokyo and back) is playable end to end. Volumes 2 and 3 are planned.

## What it is
- Three volumes, each with its own tone and anime art style: a cozy kappa mystery, a backstage fraud noir, and a hushed case about a recording that seems to answer back.
- Fixed hand-written dialogue (written in Ink). No AI runs in the game.
- A difficulty slider from English with furigana to Japanese only. Clue text always stays Japanese.
- Evidence board and contradiction scenes (travel map and a fuller yokai casebook are still to come).
- Aimed at JLPT N3. Text-to-speech uses your browser's Japanese voice.

## Run locally
```
npm install
npm run dev
```
Other scripts: `npm run lint`, `npm run typecheck`, `npm test`, `npm run build`, `npm run format`.

## Tech
Vite, React 19, TypeScript (strict), inkjs, i18next, Vitest, oxlint, Prettier.

## Art
Artwork is generated with an AI image model from written prompts and reviewed by hand against a style guide. Prompts and checks are kept in `docs/`. Japanese text in the game is real text added in code, never baked into images.

## Credits
Facts about real places are researched from public sources. All businesses, characters and cases are fictional. Open dictionary data (JMdict, KANJIDIC2, Tatoeba) will be credited here when used.
