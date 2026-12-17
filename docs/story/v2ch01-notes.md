# Volume 2 Chapter 1 — Hibikino (`v2_hibikino`)

Files: `stories/vol2/ch01.ink`, `.clues.json`, `.meta.json`; `src/engine/v2ch01.test.ts`.

## Finding and mechanic

Freeze two audience-side monochrome pose drawings without a timer; independently mark each as `手で動かした場面` or `映像を流した場面`. Submit both marks and one owned exhibit together against `stage_claim`.

The only winning triple is hat=`手で動かした場面`, bow=`映像を流した場面`, attachment=`進行表`, with `present("進行表")` true. Empty fields and either attachment remain submittable. Failure cools the lamp while Fusa wipes rain from the glass, resets both marks and `submitted_clue`, and retains the evidence. The next beat warms the lamp again. No partial correctness feedback.

`won` gates the pure unordered board pair `拍手の写真` ↔ `進行表`. Both literal IDs are new catalog entries; no extra IDs were added. `check_report` is the sole silent stitch. Fourteen visible stitches plus that check make fifteen stitches total.

## Plants and protected surfaces

- Opening ends with the exact Jin/Uta catch lines; `lead` is set once. Both hear the same witness accounts, complete recording, cue, and public correction. The other reader holds the photographs.
- Stock key identifies K-06 as the company's 原画 without giving a quantity. The original, frame and removable back are separate objects. Ch2 earns uniqueness.
- Full rehearsal recording contains both poses; loading does not choose a clip. Both witnesses use neutral expressions and have the same audience-side view.
- Completed cue is exactly `帽子のあと、一礼だけ再生`; loading scene teaches `｜再生《さいせい》`. Each scene has one of two mutually exclusive sources. Booth, lamp-switch and shutter directions appear only after acceptance.
- Masking `だけ` leaves live/playback and playback/playback viable with the same attachment. No English deduction aid supplies scope or source. Catalog review preserves the raw Japanese cue, not an answer translation.
- Posted raw price/deposit terms, separate unpaid-hold policy, custody endpoint and financial-claim desk are available before the café empties. No worked K-06 return or Aya counterfoil appears.
- Unrelated ¥430 tea transaction teaches ¥500 tender/¥70 change. The guest actually takes the coins. Practice papers rotate rather than teaching a reliable positional key. Unrelated tea-order hold/payment copies teach 頂戴, 取り置き, 控え and seller-keigo usage without identifying any buyer's K-06 leaf.
- Café cleanup teaches the exact four-plate/five-item/six-pair line and ends before the new photo workspace opens. No crate quantity or ledger rule is introduced early.
- Printed `荷造り　ウタ` has the pencilled question mark; complaint time is 20:00. The credit is left for Ch7's public correction. Riku only obtains copy permission, numbers, dates and files exhibits; he supplies no finding.

## CASEBOOK

Maintainer: append `paper_kappa` to `noteIds` and add the object below to `cards` in `src/ui/casebook.ts`. The Ink grants `# note: paper_kappa` after the win. Keep the existing `summit_kappa` card; this is its fictional insert, not a replacement or a new yokai ID.

```json
{
  "paper_kappa": {
    "kind": "note",
    "titleJa": "トキの紙の小指",
    "titleEn": "Toki's Paper Finger",
    "ja": "火野葦平の『石と釘』では、山伏が二組の河童を高塔山の下に閉じこめる。この曲がった紙の小指は、架空の影絵の会「ペーパームーン」のためにトキが作った絵。前の河童のカードにはさむ、創作の付録。",
    "en": "In Hino Ashihei's Stone and Nail, a mountain ascetic seals two rival bands of kappa beneath Takatōyama. This crooked paper finger is Toki's fictional illustration for Paper Moon, inserted beside the earlier kappa card. It is not a detail from the older tale."
  }
}
```

The real-world attribution is the verified Takatōyama entry in `docs/story/vol2-factcheck.md`. The paper finger and all company customs are fiction.

## Verification and handoff

- `npx vitest run src/engine/v2ch01.test.ts`: 10 passed. Exhaustive walk checks all 18 draft/attachment combinations per lead (including blanks), unique winning triple, whole reset, ownership failure, all visible stitches and both endings. Also checks post-win unordered links, copy-sheet English, pinned strings, markup, neutral testimony and protected plants.
- `npm run ink`, `npm run lint`, `npx tsc -b`: passed. Prettier applied only to this chapter's JSON and test. Commands use Windows `<NUL` as the local equivalent of the brief's Bash `</dev/null`.
- Parsed every available `stories/vol*/*.clues.json`: 52 entries at verification time, no duplicate IDs; each Chapter 1 ID occurs exactly once. `npm run ink` necessarily writes generated JSON for all present chapters; no generated file was edited manually or reverted, since the other workers are active.
- Source has 130 tagged narrative/dialogue lines; approximately 3,682 Japanese kana/kanji characters excluding ruby readings and 2,507 English whitespace-delimited words including controls. English is below the bible's approximate shared-plus-route allowance; Japanese density and tagged-line budget match the writer brief. Route distinction stays with the exact catch choice, with all later proof public and shared.
- Actual still/source compatibility remains UNVERIFIED: use identical tight monochrome pose drawings for both candidate sources as specified in the bible. Script and catalog enforce that framing; no new image asset was commissioned. Existing `cg_shadow_bow` is the introductory rectangle-of-light image, never a graded booth view.
- UI/art/cast/casebook registration checks were not run or edited under the worker override. Maintainer must register `paper_kappa` and ensure `cg_shadow_bow` plus the Vol.2 cast/portraits are available. No claim of a completed physical stage trial.
- No train schedules, fares, dialect frequency or dialect TTS claims were introduced. No commits, pushes, publication, other-chapter edits or additional test-file runs.

Open questions: none for the writer. Production dependencies: art/stage check and maintainer registration above.

## Worker report (fallback)

Writing `.agents/work/vol2/reports/ch1.md` failed: the protected `.agents` path rejected both the ordinary write and the explicit escalation with `approval request failed`. The requested report is preserved here.

SUMMARY — status: partial; chapter finished, requested report destination blocked.
Files changed: stories/vol2/ch01.{ink,clues.json,meta.json}, src/engine/v2ch01.test.ts, docs/story/v2ch01-notes.md.
Verified: own Vitest file 10/10; npm run ink; npm run lint; npx tsc -b; scoped Prettier.
Open: maintainer card/art registration and copying this report into the protected destination.
---

stories/vol2/ch01.ink:14–109 stages exact lead choice, common testimony, terms, unrelated lessons, credit and 20:00 complaint. 130 tagged lines; 3,682 Japanese characters excluding ruby; approximately 2,500 English words.
stories/vol2/ch01.ink:111–175 implements freeze/mark/present. Unique win: live hat + recorded bow + owned 進行表. Failed attempts reset both marks and attachment after a scene beat. Fifteen stitches, one silent.
stories/vol2/ch01.ink:177–228 withdraws bow as presence evidence, then opens booth directions, grants paper_kappa and ends both leads at chapter_end. Unordered board link is false before commitment and true afterward.
stories/vol2/ch01.clues.json:1 and ch01.meta.json:1 register 拍手の写真/進行表 and decisive forms. Parsed 52 cross-volume entries: no duplicate IDs.
src/engine/v2ch01.test.ts:32: 10 tests pass, including all 18 drafts/attachments per lead, ownership failure, full reset, links, mask survivors, metadata and protected plants. Only this test file ran.
docs/story/v2ch01-notes.md:25 supplies CASEBOOK objects. No UI edits. English is below the approximate route allowance; Japanese density meets the brief. Windows <NUL replaces Bash </dev/null.
Ink compilation, lint, TypeScript and scoped Prettier passed. Required compilation regenerated available chapter JSON; none was manually edited or reverted.
Remaining: protected report copy, art/cast/card registration and audience-seat production check. Drawing fallback specified; no unverified stage-match, timetable or dialect-audio claims. No commit, push or publication.

## Japanese/design review · 2026-12-18

Clarified the demonstration as a practice puppet; K-06 stays absent. Jin remembers papers left at his shop, consistent with Ch4 forwarding. Added first-use and catalog readings outside clue spans; literal cues/terms stay intact. Corrected report tense, book-spine wording and small translation mismatches.

The full review is in `docs/story/review-v2-ch01 ch02 ch03 ch04.md`. Both leads retain the same whole-draft retries and protected evidence. Live deduction/retry English intentionally follows bible H/G/C/R, rather than translating decisive Japanese.
