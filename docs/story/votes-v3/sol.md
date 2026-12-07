VERDICT: READY TO SCRIPT

Score: 19/20

## Must-fix before scripting

None. The two remaining deduction issues below can be addressed in the Ink scenes and their paper tests.

## Round-1 must-fixes

| Round-1 issue | v3 finding (line numbers in `docs/story/vol2-bible-v3.md`) |
|---|---|
| Sol 1, Skeptic 4. Counter match and verification | L80–82 move the demonstration to unrelated stock and different counts. The graded controls name the stock classes. The dispatch now uses 枚 and 点, the categories supported by `vol2-factcheck.md:19`. 組 applies only to the glove lesson. |
| Sol 2, Skeptic 2 and 3a. Frame-order glyph match and cross-chapter inference | L108–112 give every row the same shared noun, teach fresh action words and keep the covered job separate from the dispatched frames. The return records are compatible with either kind of work. The old shortcuts are gone. Knowing the head noun alone still narrows the rows too far. |
| Sol 3. Worked till arithmetic and teaching | L44, L46 and L90–92 teach both labels, seal both calculated outcomes and protect earlier exhibits and reviews. The repeated layout still gives the teaching example a positional shortcut. |
| Sol 4. Dispatch collision and replay | L171, L176, L180 and L193 use one `紙月出荷票` ID and explicitly grant it locally on replay. Vol 1 owns the old `発送控え` ID in `stories/vol1/ch06.clues.json:27`. |
| Skeptic 1. English direction leak | L37, L59, L92, L94 and L98–102 use handover consistently, bar directional English and seal the signed record until the walk is accepted. The phone carbon and numbered doors resolve the associated staging ambiguities. |
| Skeptic 3b. Cue names only the winning pose | L68–72 put both poses in the completed cue and mask only だけ. The two witnesses still disagree, and either source can produce the same visible catch. |

The six factcheck corrections survive at L25/L34/L70–72 (recording and booth), L90–92/L116 (price), L98–102 (visit), L108–112 (opening, dispatch and receipt), L26/L118/L128 (ledger and refund), and L183 (travel and dialect audio).

## Independent blank-reading pass

I kept all English help and established facts visible on each route, then hid the specified Japanese, ruby, sound and paraphrases, including previous occurrences. I also tested the partially restored clues.

| Ch | Competing masked drafts and what resolves them |
|---|---|
| 1, L68–72 | Hat live/bow playback versus both playback, with the same cue attached. だけ rules out both playback. Two likely guesses are cheap, but one full attempt plays a scene beat and clears both marks and the attachment. Use the identical drawings if stills disclose a source. |
| 2, L78–82 | One sheet/two frames or two sheets/one frame. The same two rectangles can be explained by overlapping stock. 枚 and 点 settle the assignment. Separate the display order of the controls from the order of the counts to avoid rewarding the simplest positional guess. |
| 3, L44/L90–92 | ¥10,000 tender with ¥2,000 returned and ¥8,000 retained, or ¥8,000 returned and ¥2,000 retained. The raw figures permit both, while the café lesson demonstrates that the first entry is tender and the second change in exactly the layout used by #18. Keep the live masking test open until the lesson's layout changes. |
| 4, L98–102 | Sen to Aya's door or Aya to Sen's door, each consistent with the closed folders and the neutral goal. The reply gives the starting side and destination. The signed transfer supplies the separate proof of carriage. |
| 5, L108–112 | Rows 1+3 for frames or 2+4 for copies. Job 1 proves neither draft for job 2. With only the opening-size phrase blanked, 額 alone favors 1+3 because the two rejected rows belong exclusively to copying. Preserve a competing frame draft to make the opening matter. |
| 6, L116–120 | Aya left/Jin right or Aya right/Jin left with the same stock attachment. Earlier payments establish amounts but cannot identify the neutral seller transcriptions. The predicates distinguish receipt from promise. One submission grades the derived pair and the exhibit. |
| 7, L124–128 | Credit Uta and route to Sen in either draft, with custody at 15:00 alone or also at 17:00. The frame still on the production table makes extended duty plausible. まで and the transfer time settle the assignment. |

## Scripting notes and nice-to-haves

- **Ch3, L44/L90/L215–216.** Teach the two receipt labels on separate practice slips or in different display orders. Keep #18's entries visually equal. Rerun the blank with the café exchange visible and make sure it provides no position-to-role key.
- **Ch5, L108–112/L220–221.** Add an outer-width/height alternative for the same frames. Four rows can still cover assembling the frames, tracing and cutting in one row, matching the inner dimensions, and matching the outer dimensions. Equalize the shared wording and vary the practice order. Mask the opening-size clause while leaving 額 visible and require two credible frame drafts.
- **L169–181.** Grant the L181 handover record locally in Ch7 replay. Label the Ch5 board link so it documents the sample across the two jobs. Keep retries short and grade the complete draft once, without per-field feedback.

## Japanese and implementation checks

- I read every quoted line and the literal table at L211–226. The opposed testimony, titles and pronouns, receipt forms, numbered doors, workshop actions, ledger headings, refund and custody notice read naturally in register. In L80, 一枚 counts the loose 原画, 二点 counts the finished 額 under the shop's stated rule, and 三つ gives the generic total. The revised dispatch is credible inventory shorthand. 手袋は六組 counts paired gloves in ordinary usage, with 六双 the conventional formal alternative. The useful readings include いちまい, にてん, ろっくみ and がく. [Vol 2 factcheck](../vol2-factcheck.md), [Shōgakukan counter dictionary](https://japanknowledge.com/articles/kze/column_kaz_14.html), [Glove supplier usage](https://www.mamoru-k.com/contents/work-glove-4241), [Counter readings](https://accent.u-biq.org/counter1.html)
- At L100, Sen's 伺います humbly describes his side visiting Aya, and お部屋 is appropriate for her room. At L118, 頂戴しました acknowledges receipt and お取り置きします promises a hold. L28 can echo Sen's wording in reported speech. L88 and L112 use attested dialect outside the required proof. The thin specialist vocabulary is workable for supported N3 with L44 and L108's preteaching and ruby. [Agency for Cultural Affairs on humble forms](https://www.bunka.go.jp/seisaku/kokugo_nihongo/kokugo_shisaku/keigo/chapter2/detail.html), [Shōgakukan on 頂戴](https://kotobank.jp/word/%E9%A0%82%E6%88%B4-568799), [Vol 2 factcheck](../vol2-factcheck.md)
- I grepped `stories/vol1/*.clues.json` with `rg` and compared literal IDs against L191–203 in PowerShell. Results were 46 Vol 1 IDs, 13 distinct proposed IDs and zero collisions. All 14 endpoints across the seven planned board links resolve to registered IDs. The shared catalog overwrites duplicate keys at `src/ui/useGame.ts:35–55`.
- All seven chapters map to sticky Ink choices and ordinary submissions or an existing tagged presentation. `stories/vol1/ch01.ink:191` and `stories/vol1/ch06.ink:247` show exact clue plus draft and ownership checks. `src/ui/useGame.ts:259–287` and `src/engine/story.ts:43–60` support ownership-gated presentation and unordered post-win link rules. `src/ui/Reader.tsx:131–148` and `:216–247` cover tagged controls and English reveal. Use Ink drafts and scene beats for the prop actions. The budget is 20,000 shared plus 5,600 route words, leaving 400 under the cap.

This was a paper and source review. Vol 2 has no Ink to run. The audience-seat image test and a listening check remain production checks, with the bible's drawing and standard Japanese options available.
