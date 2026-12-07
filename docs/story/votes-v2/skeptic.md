# Vol 2 bible v2 vote: Skeptic (N3 learner + mystery fan)

Scope: vol2-bible-v2.md (lines cited as vN), vol2-playtest.md, vol2-factcheck.md, vol1-playtest-v3.md. Paper only, with a light check against the engine source. I re-ran the blank-reading test on every chapter as a Jin player and as an Uta player, with all English aids visible and the knowledge carried in from earlier chapters.

**VERDICT: NEEDS V3**

**Score: 18/20** (v1: 17/20)

All five v1 blocking fixes have landed, and so have all six factcheck CORRECTED rows. But two chapters still fail the blank test, one through a cross-chapter inference and one through an English word, and both fails are new in v2. My v1 standard treated a chapter that can be solved without its feature as blocking, so the same rule applies here. Each fix is one or two lines. The plot, culprit and proof sentence stay as they are. A short v3 pass is enough.

## 1. v1 blocking fixes and factcheck corrections

| Item | Status | Evidence |
|---|---|---|
| PT1 Ch1 witness gives the answer | FIXED | v68: Jin says 「帽子の場面もおじぎも、幕の裏で人が動かしたよ。」 and Uta says 「帽子の場面もおじぎも、映像を流したのよ。」 Both overgeneralize, and only だけ splits them. Uta deliberately departs from the factcheck's suggested line because that line was the answer. |
| PT2 Ch2 counter decides only the cloth | FIXED in design, **language unverified** | v80 「荷物は三つ。一枚と二組。」 has no nouns. The v82 mask leaves 1+2 and 2+1. The cloth is incidental (v188). But v188 calls 枚/組 "verified". The factcheck reviewed v1's 点 line and never saw 一組 for a rim plus its fitted back. The native/Researcher check I required has not been done. See must-fix 4. |
| PT3 Ch6 dates are a shortcut | FIXED | v116: "Aya paid before her hold. Jin asked for a hold before paying." Both papers carry the day only, with identical signatures. v22 and v24 timeline rows agree. |
| PT4 "slip inviting a visit" label, Ch4 hint | FIXED, but the replacement leaks | v37 and v94 say "delivery slip". v59 H says "Use the reply about the handover." But "delivery" now points the walk the other way. See must-fix 1. |
| PT5 verbs unmapped to engine | FIXED | v171–181 maps every chapter to sticky choices plus one submission plus a post-win `check_link`. src/engine/story.ts has `check_link`, `present` and `submitted_clue`. The .ink files use `#speaker #expr #bg #clue #contradiction #present #note #yokai`. v169 calls these "expression, background" tags, which is loose naming only. No new engine is needed. |
| FC L25/34/68–74 film leader | FIXED | v25, v34, v70 and v72 say "full rehearsal recording". v70 has the shuttered projector and the cut live lamp. v72 falls back to drawings for the UNVERIFIED shadow match. |
| FC L90–92/116 price wording | FIXED | v90 gives 「代金（税込） 八千円／予約金 二千円（代金の一部）」 and the change arithmetic. v92 says "posted reservation amount". v116 says "¥8,000 including tax". v92 masks 税込 and the parenthetical. |
| FC L98–102 伺います | FIXED | v100 reads 「こちらからお部屋に伺います」 and grades the walk only. v102 has the record with 受渡場所 and 渡した人/受け取った人. |
| FC L21/108–112 frame order | FIXED as worded | v110 gives 「見本と同じ大きさの開口部がある額　二点」 and 「K-06受領（返却品）」. v108 has the sleeve and the 開口部 diagram. v112 ties the order to backs A and B. These edits cause must-fix 2. |
| FC L26/118/128 ledger and refund | FIXED | v118 has 入金/支出 and 「今、僕が立て替えて返します。来週の制作料で穴埋めします。」 v26 aligns with it. |
| FC L171 travel, dialect, TTS | FIXED | v183 |

v1 non-blocking items that also landed: the accusation beat ("Let the lead say the one-sentence proof", v118), the link from Fusa's advance to the booking board (v94), the balance beat after success (v92) and Sen's knowledge beat (v102).

## 2. Blank-reading re-run

| Ch | Masked survivors | Verdict |
|---|---|---|
| 1 | Hat live/bow playback, hat playback/bow playback and hat playback/bow live all fit the cue with its span blanked | Mask passes. In real play the cue names only the bow (must-fix 3). |
| 2 | 1 sheet + 2 sets, or 2 sheets + 1 set | Passes, provided 組 is confirmed (must-fix 4) |
| 3 | 「[ ]一万円／[ ]二千円」: the ¥2,000 may be change or the retained 予約金 | Passes |
| 4 | Sen walks, or Aya walks | **Fails.** The visible English goal says "delivery" (must-fix 1). |
| 5 | Rows 1+3, or rows 2+4 | **Fails** across chapters. Ch2's answer plus v110 kill rows 2+4 (must-fix 2). |
| 6 | Either leaf in each pair | Passes |
| 7 | Custody at 15:00 only, or at 15:00 and 17:00 | Passes. 17:00 is weak on common sense (nice-to-have 4). |

## Must-fix

1. **Ch4: "delivery" is an English directional leak.** v98 says "Rebuild the opening afternoon delivery". v92 says "nobody collected a balance at delivery" in Ch3, before Ch4 is committed. v37 and v94 say "the delivery slip", and v23 says "delivery entry". In English a delivery is carried by the seller to the buyer. With the v102 mask on, "Sen walks to Aya's room" is therefore the default, and the feature (こちらからお部屋に伺います) is bypassed. My own v1 fix 4 caused this. **Fix:** before Ch4 commits, call it "handover" everywhere: "the handover slip" (v37, v94), "nobody collected a balance at handover" (v92) and "Rebuild the opening afternoon handover" (v98). Add "delivery" and "deliver" to the Ch4 decisive list for logs, thumbnails and route summaries.
2. **Ch5 can be solved from Ch2 without reading the order.**
   - Ch2's restored answer (v80–82) is that the maker shipped one sheet and two frame sets, and v80 says "This maker dispatches just those two classes."
   - v110 says "The index through opening night lists only this commission." v112 matches the order to the frames on backs A and B.
   - So the only commission made two frames, and rows 2+4 (reproductions) are dead before 開口部 is read.
   - v84's "signed job awaiting collection in Nagoya" (also v82, "might still have supplied another figure") contradicts v110. If that pending job existed, it would be a second commission.

   This is the v1 Ch5 warning come true. **Fix:** make the pending job the one on the bench. The index lists two K-06 jobs under Toki's signature: job 1 (closed, dispatched as in Ch2) and job 2 (open, 「…　二点」, awaiting collection, contents withheld). Redline job 2. v110: replace "lists only this commission" with that two-job index. v112: replace "matches the order to the finished frames on backs A and B" with "matches the order to two finished frames on her bench, cut to the same gauge as A and B". Then 「額だけだがね」 clears Toki of any reproduction. Re-run the Ch5 mask after the edit.
3. **Glyph shortcuts (Vol 1's 店/店内 problem again).**
   - **(a) Ch5, v110.** The order 「見本と同じ大きさの開口部がある額」 shares 額 and 大きさ with exactly the two correct rows, 額を作る and 大きさを合わせる. The distractors 縁を写す and 形を写す share nothing with it, so a non-reader picks rows 1+3 by shape. **Fix:** balance the overlap, for example 「額を作る／見本の縁を写す／開口部の大きさを合わせる／見本と同じ形を切る」. Send the new rows to the Researcher.
   - **(b) Ch1, v70.** The cue 「一礼だけ再生」 names only the bow. A reader who skips だけ still concludes "only the bow was played", because no cue names the hat. **Fix:** 「帽子のあと、一礼だけ再生」. Now the naive rule "named = played" gives Uta's wrong version, and only だけ produces the split. In v72, mask だけ alone and keep 一礼 visible, so the survivors are だけ versus a も-type reading.
4. **Ch2: confirm 組 before scripting (v80, v188).** Frames are commonly counted with 枚, 点 or 面. If 「一枚と二組」 for a rim plus its fitted back is not natural, the deduction becomes trivia. **Fix:** get a Researcher or native sign-off on 一組 = 額＋裏板 and on 「荷物は三つ。一枚と二組。」. Change v188 from "verified" to "pending check" until then.

## Nice-to-have

1. **Ch4 call book vs slip.** v98 says the visit was arranged by telephone and the call book identifies the speaker. v100 puts the reply on the delivery slip. Pick one source, and make the `受け渡しの返事` clue consistent with it.
2. **Ch4 room cards (v100).** Keep 部屋 off the cards, for example use room numbers only, so お部屋に伺います can't be matched to a card by sight.
3. **Ch6 代金 tell (v118).** Only the payment leaf contains 代金, a word taught in Ch3. Write the hold leaf as 「代金八千円の品をお取り置きします」 so that only the 頂戴しました/お取り置きします contrast decides. Also, v118 says to present "Kokura's load entry" while v176/v180 call it 発送控え. Name the 一枚と二組 line as 発送控え in v80.
4. **Ch6 duplicate decision (v180).** The cash toggles and the `aya_leaf, jin_leaf` pair can disagree. Derive the pair from the toggles, or grade both together and say so.
5. **Ch7 (v124–128).** Custody at 17:00, after the master is in Aya's room, falls to common sense. The v124 line about a "display check" carries it alone. Make it more concrete, for example the empty frame stayed on the production table at 17:00. Also write 16:00 and 20:00 instead of "sixteen hundred" and "twenty hundred".
6. **Budget (criterion 4).** 2,800+2,700+2,800+2,800+2,700+3,100+3,100 = 20,000 shared, plus 2,800 per route, makes 25,600. That is credible: the Vol 1 .ink files total about 24,800 words including tags, against a target of about 25,000. Ch6 and Ch7 carry the most machinery (present beat, four toggles plus a pair, three toggles plus a desk), so keep their retry text short. The masks are rendering rules, not extra prose.
7. **Sen is still obvious (v134 silhouette, v28 wage motive).** That is acceptable for a how-to-prove case. The Ch1 question mark now stays without Sen endorsing it (v187), which is enough.

## Wishlist (0–2)

| # | v1 | v2 | Note |
|---|---|---|---|
| 1 Hook | 2 | 2 | Finger through the frame |
| 2 Named feature | 1 | 1 | Ch5 is bypassed through Ch2. Ch1 and Ch5 sight matches. |
| 3 Slider safety | 1 | 1 | Copy sheet clean, but "delivery" leaks in Ch4 |
| 4 Fair play | 2 | 2 | |
| 5 Culprit | 2 | 2 | The proof is now spoken by the lead |
| 6 No quiz, consequence | 2 | 2 | |
| 7 Payoff rhythm | 2 | 2 | |
| 8 Banned tropes | 2 | 2 | |
| 9 Structure, words | 1 | 2 | Engine map checked against story.ts. Budget sums correctly. |
| 10 Culture tags | 2 | 2 | |

**18/20.** Re-vote after v3 by re-running only the Ch1, Ch4 and Ch5 masks and confirming the 組 check.
