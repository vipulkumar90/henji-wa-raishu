# Volume 2 Chapter 6 — Tokyo

- Knot `v2_tokyo`; app id `v2ch06`; receives `lead` without asking again.
- Reconcile four neutral seller transcriptions: Aya あ=hold, い=cash; Jin う=cash, え=hold. Dates, signatures, spacing and headers do not identify either predicate.
- All 16 mark combinations submit; one row per buyer automatically derives `proposed_pair`. Unique win: false/true/true/false, pair `い・う`, owned `紙月出荷票`. No partial grading.
- Failure spends a tea-break scene and clears all marks, pair and attached exhibit; testimony/submission keep `stock_claim` on retry. Evidence stays owned.
- `intake` grants shared dispatch for replay; `orientation` teaches the local policy and unrelated tea formulas; `leaves/notice/gloss` inspect; `desk/derive/review` draft; `check_book/retry` grade/reset; `reconcile` authenticates and opens wages; `postcard/chapter_end` hand over.
- Mask entire predicates (including を / の品を and tense) in seller/buyer leaves and the tea example, plus the policy's equivalent wording. All four one-per-buyer combinations survive. Only reading restored Japanese selects い・う.
- English inside the live task is exactly Ch6 H/G/C/R. All protected leaves use neutral expressions, equal text styling, no directional thumbnails or metadata labels. Render paper text over unlettered art.
- New catalog IDs: `十八号の入金控え`, `二十三号の入金控え`; grants only after win. `check_link` recognizes this unordered pair only after `won`.
- Shared `紙月出荷票` remains declared once in Ch2's LIST/catalog, not redeclared here; Ch6 grants/references it by literal string. Ch6 LIST matches its two new local catalog entries; global uniqueness is retained.
- Reveal preserves exact policy, formulas, wage posting, proof and refund promise. Sen's original archive clears Fusa; workers keep wages; actual cash counting/refund and Uta's credit correction remain Ch7.
- 123 tagged lines, 13 stitches (silent: `derive`, `check_book`); 4,428 Japanese characters excluding ruby and metadata. English-equivalent text is below the 3,100-word aspirational table; actual line/character budget follows the writer brief.
- Uses registered art `cg_shadow_payroll`; casebook id below needs maintainer registration. No UI/art/cast files edited. All people, business procedures and cash handling are fictional.
- UNVERIFIED specifics excluded: train services/fares/platforms, regional-frequency claims, dialect TTS, silhouette equivalence. The postcard travels from Honjo; no geographical claim places that tale at Kappabashi.

## CASEBOOK

Append `shadow_pond` to `yokaiIds` and merge this `cards` entry:

```ts
shadow_pond: {
  kind: 'yokai',
  titleJa: '本所の置いてけ堀',
  titleEn: 'The Honjo pond tale',
  ja: '本所の「置いてけ堀」の話では、魚をつった人に、魚を置いていけという声がする。空のかごは、紙月の旅でトキが描き足した架空の絵。',
  en: 'In Honjo’s Leave-it-behind Moat tale, anglers hear a demand to leave their catch. Toki’s empty basket is a fictional addition from Paper Moon’s trip.',
},
```

Fact basis: `docs/story/vol2-factcheck.md`, L120/L154 verified row (Sumida Ward, Kinshibori Park). Award `# yokai: shadow_pond` after reconciliation only.

## REPORT (fallback: protected .agents report destination rejected)

SUMMARY
status: partial (chapter done; required report path blocked by workspace permissions).
files changed: stories/vol2/ch06.{ink,clues.json,meta.json}; src/engine/v2ch06.test.ts; docs/story/v2ch06-notes.md.
verified: own Vitest 6/6; npm run ink; npm run lint; npx tsc -b; scoped Prettier passed.
open questions: none; maintainer merges CASEBOOK and copies this report to .agents/work/vol2/reports/ch6.md.
---
Script: ch06.ink:14 v2_tokyo; 235 source lines, 123 tagged lines, 4,428 Japanese characters excluding ruby/metadata, 13 stitches. Both leads reach chapter_end.
Mechanic: ch06.ink:126 derives pairs; :153 grades all four marks plus owned 紙月出荷票. Unique win false/true/true/false (い・う); :167 resets all fields after tea; :234 gates unordered board links after won.
Reveal: ch06.ink:175 authenticates receipts, clears Fusa, preserves pinned wage/proof/refund strings and crew wages; :219 awards Honjo postcard. Refund counting/credit repair remain Ch7.
Catalog: ch06.clues.json:1 registers 十八号の入金控え and 二十三号の入金控え. 紙月出荷票 registered once in Ch2, granted locally at ch06.ink:55. Global scan: one occurrence per ID. Meta :2 decisive forms; :10 silent stitches.
Tests: v2ch06.test.ts:26 all 16 drafts/both leads; :59 exhibit/ownership/board; :88 H/G/C/R; :109 save/reload; :132 four masked pairs; :152 pinned strings/catalog/card.
Commands (Bash, stdin /dev/null): npx vitest run src/engine/v2ch06.test.ts => 6 passed; npm run ink, npm run lint, npx tsc -b => exit 0. Scoped Prettier passed. Compilation emitted src/generated/vol2/ch06.json; no other chapters hand-edited.
Deviation: English text below 3,100-word table; brief's 120–135-line/3,300–4,500-character budget met. Dispatch not redeclared, preserving global uniqueness. CASEBOOK in notes:22 per override. UI unchanged; no commit/push/publication.
UNVERIFIED train specifics, dialect frequency/TTS and silhouette equivalence omitted. Maintainer merges shadow_pond; cg_shadow_payroll already registered. Required .agents report write and escalated retry both rejected by permissions; report preserved here.
