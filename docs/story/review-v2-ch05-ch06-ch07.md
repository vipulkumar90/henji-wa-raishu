# Japanese and design review: Volume 2 Chapters 5–7

Status: done. Reviewed the v3 bible, Vol.1 review, factcheck, neighbouring plants, and each assigned Ink/catalog/meta/notes file.

## Findings fixed

- Reading support: added ruby to advanced scene, workshop, payment and custody language throughout `stories/vol2/ch05.ink:14`, `ch06.ink:15`, `ch07.ink:21`, and their `.clues.json` titles/lines. Literal IDs and all `〖clue〗` contents remain unchanged; no nested ruby.
- Ch5: clarified Riku numbering copied papers (`stories/vol2/ch05.ink:32`), the wrist loop slipping out of its sleeve (:59), the maker lifting the cloth (:154), and English referring to each paper rather than each original (:167).
- Ch6: corrected the short table leg (:44), identified the unrelated tea writer without presuming a sale (:64), quoted kana labels to avoid reading あの as “that” (:86, :143), repaired yen signs (:189–190), and tied the shortfall to opening night rather than tonight (:190), all in `stories/vol2/ch06.ink`.
- Ch7: standardized 陸 to リク (`stories/vol2/ch07.ink:33`, :45, :93, :269) and made Jin's request explicitly ask for written acknowledgment of receiving the refund (:224).
- Tests: assertions compare ruby-stripped visible Japanese while retaining literal wording, choice order, masks, ownership, complete-draft resets and board gates (`src/engine/v2ch05.test.ts:12`, `v2ch06.test.ts:12`, `v2ch07.test.ts:12`). Ch6 additionally validates parsed ruby and readings (:108).
- Updated each chapter's notes; removed the obsolete Ch6 blocked-report fallback and superseded old Ch5 verification failures.

## Design and continuity findings

- Retained Aya's familiar Hakata forms and standard signing/consent speech; the maker's light がね follows authorization; Sen keeps seller keigo and uses 僕 when funding the refund.
- Protected English remains the prescribed H/G/C/R sheet on exhibits, controls, previews and retries. Ordinary English corrections match the Japanese; decisive predicates, order interpretation and custody endpoint are not translated before submission.
- Ch5 still hides job 2 and the aperture CG until authorization. Ch6 authenticates the seller copies before opening wages; Ch7 performs the cash count, credit correction and owner-approved bow. Both leads receive the same public premises.
- Wrong drafts reset all four Ch5 rows, all Ch6 marks/pair/exhibit, or all Ch7 amendment fields after the existing paper, tea-break or program-retrieval beat. No partial grading added.
- Retained the existing panel exception `数量 2` instead of the bible's `二点`: a counter would identify the ordered goods through Ch2's stock rule. No new solution or timeline deviation.
- No UNVERIFIED train details, dialect-frequency/TTS guarantees or tested silhouette-equivalence claims were introduced. Roof-creature belief and the travelling Honjo postcard follow verified rows; the finale custom remains explicit fiction.

## Verification

- `npm.cmd run ink`: exit 0; compiler-generated JSON refreshed automatically.
- `npx.cmd vitest run src/engine`: 23 files, 280 tests passed, including both leads, masks, saves, full retries and exact evidence/ownership checks.
- `npm.cmd run lint` and `npx.cmd tsc -b`: exit 0.
- `npx.cmd prettier --write --ignore-unknown` on edited files and `--ignore-path .gitignore` for Markdown: exit 0. Ink has no Prettier parser and is skipped; compilation validates its syntax.
- Scope: manually edited only Ch5–7 story/catalog files, their tests/notes, and this requested review. Meta files needed no changes. Concurrent changes elsewhere were left intact; no commit, push or publication.

Open questions: none for these chapters. Existing travel-date, dialect-audio and audience-seat staging checks remain production dependencies.
