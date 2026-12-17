# Chapter 7 — `v2_finale`

123 tagged lines; 21 stitches. Japanese design review adds ruby without changing displayed exhibit wording; both leads retain the same public evidence and correction.
`counter` sets the small pencilled credit and delayed program stack; `exhibits` loops through `notice`, `roster`, `record`, `complaint`, `gloss`; `edit` exposes all four editable fields; `preview` shows the whole neutral draft.
Unique print: `credit=true, before=true, after=false, recipient="sen"`. `check_print` grades once, sets `won` only on success; every other draft clears all fields and costs Fusa a trip to retrieve the first program stack. Evidence remains available.
`accepted` restores full-size packing credit, preserves actual work and the correction history; `refund` pays ¥8,000 now, witnessed by Fusa, from Sen's cash covered by next week's producer fee; wages stay paid; `bow` waits for Aya's permission; `card`, `epilogue`, `chapter_end` close at Chise's counter without later-volume exhibits.
Mask: blank `引き渡すまで`, ruby and endpoint paraphrases. Credit+Sen with custody at 15:00 alone or at both 15:00/17:00 remain selectable. The 17:00 empty frame is an inspection prop, not proof of extended custody. Blank the roster separately to remove the custodian's identity. No partial feedback, reaction art or English endpoint hint precedes print.
New catalog/LIST ID: `保管の掲示`. Reused global ID: `受渡記録` (owned by Ch4); local `grant_clue("受渡記録")` supports standalone replay without a duplicate catalog entry. Pure unordered board pair becomes true only after `won`.
H/G/C/R exactly: `Read the notice beside the program.` / `鉛筆 = pencil` / `Inspect`, `Edit`, `Preview`, `Print` / `Fusa sets the page again.` Existing app modes govern English visibility; exhibit review keeps protected English.
Meta decisive forms include `引き渡すまで`, `まで`, `保管は制作側`, `保管担当：ウタ`, `保管担当`, `制作側`; silent stitch: `check_print`.
Art: `cafe_day`, `cafe_counter_guest`, `cafe_night`, `cg_shadow_program`; speakers restricted to approved cast. Maintainer owns art/cast/casebook registration.
Verification: own Vitest suite covers both leads, all 80 whole drafts, retries, reachability, saves, protected English, pinned strings, shared grant and board links; run `npx vitest run src/engine/v2ch07.test.ts`, `npm run ink`, `npm run lint`, `npx tsc -b`.
No mystery/solution deviations. Compact scene follows the brief's tagged-line/character density rather than the bible's approximate 3,100 English-equivalent shared-word target. No private route premises; shared finale gives both leads every action.
UNVERIFIED material refused: actual shadow-source equivalence, dated rail details, regional frequency claims and dialect TTS guarantees. The casebook custom is explicitly fictional; no new external historical claims.

## CASEBOOK

Maintainer: append `shadow_last_bow` to `noteIds` and merge this card into `cards`; unlocked only after successful printing with `# note: shadow_last_bow`.

```json
{
  "id": "shadow_last_bow",
  "titleJa": "最後のおじぎ",
  "titleEn": "The Last Bow",
  "ja": "【創作】ペーパームーンでは、最後のおじぎに紙人形を使う前に、持ち主に聞く。アヤの開いた手の上へ、原画が戻る。この物語の一座だけの決まりで、土地の伝承ではない。",
  "en": "Fiction: Paper Moon asks the owner before using the cut-paper figure for the final bow. The master returns to Aya's open palm. This is a private custom of the fictional troupe, not a local tradition."
}
```

## Japanese and design review

- Added readings to advanced scene, retail, workshop and custody terms, including dense evidence and editable choices. Clue IDs and `〖clue〗` contents stay literal.
- Protected English retains the bible H/G/C/R copy sheet; exact Japanese assertions now compare ruby-stripped display text.
- Standardized Riku to リク and clarified Jin requesting a written refund acknowledgment. Aya retains familiar Hakata forms and deliberate standard consent/signing speech.
- Complete-draft failures still spend their story beat and clear every move field. Authenticated leaves, wages, refund counting and credit restoration retain their scheduled reveals.
- Full review and current verification: `review-v2-ch05 ch06 ch07.md`. No new factual claims or UNVERIFIED assertions.
