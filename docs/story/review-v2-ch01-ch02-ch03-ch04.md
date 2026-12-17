# Review: Volume 2 chapters 1–4

Status: done. Reviewed bible v3, Vol.1 review style, factcheck, all assigned Ink/catalog/meta/notes, and the Ch5 handoff.

## Changes

- Ch1 `stories/vol2/ch01.ink:15`: clarified the upward finger movement and aligned laughter/wage-envelope English with Japanese.
- Ch1 `stories/vol2/ch01.ink:43`: book spine rather than a person's back; report is still to be submitted (line 46).
- Ch1 `stories/vol2/ch01.ink:54`: demonstration explicitly uses a practice puppet; stock key is a separate table. K-06 is not placed at the café.
- Ch1 `stories/vol2/ch01.ink:82`: Jin's papers stay at his shop, consistent with Ch4's forwarding request and Ch5's arrival.
- Ch2 `stories/vol2/ch02.ink:32`: borrowed boxes/cloth replace unnatural borrowed packing-work wording.
- Ch2 `stories/vol2/ch02.ink:43`: removed undocumented market-roof placement; line 50 explicitly marks the pickup shop as fiction.
- Ch2 `stories/vol2/ch02.ink:67`: natural courteous permission from Fusa; clearer company-specific definition of 原画 and blanket staging.
- Ch3 `stories/vol2/ch03.ink:22`: standardized フサ throughout; line 209 English now says Jin asked for a wait, matching Japanese.
- Ch4 `stories/vol2/ch04.ink:33` and `stories/vol2/ch04.clues.json:5`: call book is 電話の帳面, not directory 電話帳.
- Ch4 `stories/vol2/ch04.ink:199`: index copy explicitly arrives before its entries are read.
- All four Ink/catalog files: added readings for specialist vocabulary and names; kept literal evidence, clue IDs and submission values intact. No ruby inside 〖clue〗 spans or tags.
- `src/engine/v2ch01.test.ts:152`, `src/engine/v2ch02.test.ts:286`: existing semantic checks strip ruby before matching; still verify reveal placement and invitation.
- Appended review notes to `docs/story/v2ch01-notes.md` through `v2ch04-notes.md`.

## Fairness, continuity and facts

- Both leads retain the same evidence and neutral H/G/C/R English; exact clue statements remain Japanese. Neutral aids intentionally summarize the action rather than translate decisive wording.
- Existing exhaustive tests cover unique whole-draft wins, full resets, retry story beats, ownership, save/load, masked alternatives, protected English, and reveal-gated links.
- Aya's Hakata forms and standard signing speech retained; Sen's seller keigo retained. The maker appears in Ch5, outside this assignment.
- Stock, #18, telephone carbon, 16:00 signed transfer, 20:00 complaint and two Nagoya jobs remain at their scheduled reveal stages. No early double-sale conclusion.
- No new real-world claims or browsing needed. Verified cultural inserts retained; no train details, dialect-frequency/TTS guarantee or completed stage-trial claim.

## Verification and limits

- `npm.cmd run ink`: passed; required compiler regenerates available chapter JSON as a side effect, including concurrent workers' chapters.
- `npx.cmd vitest run src/engine`: 23 files, 280 tests passed.
- `npm.cmd run lint` and `npx.cmd tsc -b`: passed.
- `npx.cmd prettier --write --ignore-unknown <edited files>`: passed; Ink has no Prettier parser and is skipped.
- Windows .cmd launchers avoid the machine's blocked PowerShell npm.ps1 launcher. No commit, push or publication; no intentional edits outside assigned chapters/tests/notes and this report.
- Open production checks: audience-seat shadow matching (drawing fallback remains), dated travel choices and dialect voice listening. No unresolved writer/design question.
