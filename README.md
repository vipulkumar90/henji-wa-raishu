# 返事は来週 / Reply Next Week

A café mystery that teaches Japanese (N3 to N2). By day you serve customers from what they say. By night you read messages and papers on your phone. Then you prove what happened by showing the exact line that proves it.

![The café: the order in Japanese, and the tray you prepare](docs/img/case1.png)

**Live:** https://henji-wa-raishu.career-bloom.workers.dev (still the earlier version; the café cases below are not deployed yet).

## What it is
- **Case 1, 六杯目は、まだ:** five deliveries, six spoons. Set in a café in Wakamatsu, Kitakyushu.
- **Case 2, 影だけ、売約済み:** a shadow-play troupe performs in the café, and a picture frame turns out to be empty. Longer and harder: some proofs need two lines from different papers.
- Each case keeps its own save, and both share one word history.
- **Every word can be tapped** for its reading, meaning and one example sentence, with a link to Jisho. Tapping never moves the story on.
- **English and furigana can be switched on or off** at any time. Lines that decide an answer have no English.
- **The words you looked up come back:** once on the café's chalkboard at night, then after 1, 3, 7, 14 and 30 days.
- Music, sound effects, and speech from your browser's Japanese voice.
- The seven chapters of the first version are still there under "Earlier stories".
- All dialogue is written in advance in Ink. No AI runs in the game. The Japanese has not been checked by a native speaker yet.

## Run locally
```
npm install
npm run dev
```
Other scripts: `npm run lint`, `npm run typecheck`, `npm test`, `npm run build`, `npm run format`.

## Tech
Vite, React 19, TypeScript (strict), inkjs, Howler, i18next, Vitest, oxlint, Prettier.

`npm run ink` compiles the story. After changing any case text, also run `node tools/build-words.mjs <jmdict-examples-eng.json>` with the file from [jmdict-simplified](https://github.com/scriptin/jmdict-simplified/releases) to rebuild the word notes.

## Art
Artwork is generated with an AI image model from written prompts and reviewed by hand against a style guide. Prompts and checks are kept in `docs/`. Japanese text in the game is real text added in code, never baked into images.

## Credits
Facts about real places are researched from public sources. All businesses, characters and cases are fictional.

- **Dictionary:** [JMdict](https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project), property of the [Electronic Dictionary Research and Development Group](https://www.edrdg.org/), used in conformance with the Group's [licence](https://www.edrdg.org/edrdg/licence.html) (CC BY-SA 4.0). `src/generated/words.json` is adapted from it and shared under the same licence.
- **Example sentences:** [Tatoeba](https://tatoeba.org), CC BY 2.0 FR. Sentence numbers are kept in the word file and linked in the game.
- **Word splitting (build only):** [kuromoji.js](https://github.com/takuyaa/kuromoji.js), Apache 2.0, with the IPADIC dictionary.
- **Music:** "Bossa Antigua", "I Knew a Guy", "Night on the Docks - Piano" and "Almost New" by Kevin MacLeod ([incompetech.com](https://incompetech.com)), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Compressed.
- **Sound effects:** "Oculus Audio Pack 01" by Oculus VR, LLC (https://developers.meta.com/vr/downloads/package/oculus-audio-pack-1/), licensed under CC BY 4.0, from [Meta Open Sound](https://github.com/facebookincubator/Meta-open-sound). Files renamed to the UCS naming convention; OGG previews transcoded from the original WAVs. Renamed and converted to M4A here.
