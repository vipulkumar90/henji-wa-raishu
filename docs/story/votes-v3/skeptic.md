# Vol 2 bible v3 vote: Skeptic (N3 learner + mystery fan)

VERDICT: READY TO SCRIPT. Score 19/20 (v2 18). Every round-1 blocker is fixed, I found no clue-ID collision and the Japanese checks out. One new cross-chapter shortcut in Ch5 is a one-token fix, so make it while scripting. Lines below are v3 line numbers.

## 1. Round-1 must-fixes (Skeptic S1–4, Sol L1–4)

| Item | Status | Evidence |
|---|---|---|
| S1 Ch4 "delivery" leak | FIXED | "handover" at L23, L37, L92, L94, L98 and L102. The only "deliver" left is the ban at L102, which covers goals, logs, thumbnails and route summaries. |
| S2 Ch5 solvable from Ch2 | FIXED, but see must-fix 1 | Two-job index at L21, L110 and L112. Job 2 stays covered. Toki's pending Nagoya job (L84) is now the same job. |
| S3a Ch5 glyph overlap | FIXED | Rows at L110 and L221: 枠を組む, 輪郭をなぞる, 内側の幅と高さをそろえる, 線に沿って紙を切り抜く. No row shares 額, 大きさ or 開口部 with the order. Every row has the same 見本を使って prefix. The vocabulary is pretaught on the kite job (L108). |
| S3b Ch1 cue names only the bow | FIXED | L70: 「帽子のあと、一礼だけ再生」. L72 masks だけ alone. A naive "named means played" reading now yields Uta's wrong version. |
| S4 組 unverified | FIXED by replacement | L80 now uses 一枚と二点, which the factcheck verified (factcheck row L80–84). 組 is left on gloves only. |
| Sol 1 Ch2 adjacent visual key | FIXED | L80: the café lesson uses different numbers (4, 5, 6) on unrelated objects, with no swatches, and the scene ends before the crate. The controls are 原画 and 額 with bare digits. |
| Sol 2 Ch5 verbatim rows | FIXED | Same as S3a. L110 withholds dimensions and the maker's interpretation. |
| Sol 3 Ch3 arithmetic leak | FIXED | L46 withholds both worked returns on every surface, including the Ch1 posting and exhibit review. L92 marks the calculation writer-only. L44 adds the ¥430 tea lesson (500 − 430 = 70, correct). L90 has equal type and no pockets. |
| Sol 4 発送控え ID collision | FIXED | The new ID is 紙月出荷票. I grepped all 13 v3 IDs against every `"id"` in stories/vol1/*.clues.json and found zero hits. The loader (useGame.ts:37, :54) loads only `stories/vol*`. |
| Nice-to-haves from v2 | ALL LANDED | The handover slip is the call-book carbon (L37, L98, L100). Room cards read 一〇一 and 一〇二 (L100). Both Ch6 leaves carry 代金 (L118). The pair is derived from the cash marks (L118, L171). The 17:00 production-table check is at L124. Times read 16:00 and 20:00. |

## 2. Blank-reading re-run (both leads, all English aids visible, knowledge carried forward)

| Ch | Survivors with the blank | Restored decides? | New shortcut? |
|---|---|---|---|
| 1 | Hat live / bow playback, or both playback | だけ | None. Witnesses say おじぎ and the cue says 一礼, so there is no glyph match. 再生 is untaught (nice 2). |
| 2 | 1 sheet + 2 frames, or 2 sheets + 1 frame | 枚/点 plus the local rule. You must know 原画 is thin paper (taught at L44), and 原画 shares no glyph with 紙. | Only if the Ch1 stock key states that K-06 is one sheet (nice 1). |
| 3 | Full price with ¥2,000 change, or deposit with ¥8,000 change | お預り/お釣 against 予約金 | None |
| 4 | Sen walks, or Aya walks | こちらから＋伺います | None. Doors show numbers only. |
| 5 | Rows 1+3, or rows 2+4 | 額/開口部 | **Yes. 二点 stays visible and Ch2 taught that paper is counted in 枚** (must-fix 1) |
| 6 | Any one leaf per buyer (4 combos, not just the 2 at L120) | 頂戴しました / お取り置きします | None. 取り置き also matches the policy notice, but it is taught vocabulary, so this is legitimate reading. |
| 7 | Custody at 15:00 only, or at 15:00 and 17:00 | まで | None. The 17:00 table now gives a physical stake. |

Brute force: at most 4 retries in Ch1, Ch5, Ch6 and Ch7, each costing a scene beat. This is acceptable and matches Vol 1.

## 3. Japanese

These are all grammatical and natural, and all are covered by the factcheck or by standard usage:
- the L9 lines and both L68 witness lines
- 一礼だけ再生
- 皿は四枚／商品は五点／手袋は六組, using 組 for pairs of gloves
- the ledger rule and 荷物は三つ。一枚と二点。
- 足りんと
- the price posting and お預り/お釣
- the ¥430 lesson
- こちらからお部屋に伺います
- the handover record
- the Ch5 rows (見本を使って枠を組む is slightly stiff as a worksheet line, but fine)
- 額だけだがね
- 頂戴しました, お取り置きします and 取り置きのみ…
- the ledger posting
- 立て替えて／穴埋め
- 引き渡すまで and 保管担当：ウタ

Keigo direction is correct: Sen uses humble 伺う and 頂戴 toward the customer. The ruby syntax ｜…《…》 matches the Vol 1 ink (for example ch02.ink:18). One minor point: 「代金八千円の品」 is understandable but slightly bookish. 「八千円の品」 reads more naturally, but keep 代金 if the L118 visual-balance rule needs it.

## 4. Buildable

Yes. Every row of the engine map (L173–181) uses sticky choices, one submission and a post-win `check_link`. Ch1 and Ch6 use `present` with `submitted_clue`, which already exist in src/engine/story.ts (Vol 1 tests ch01–07). The tags at L169 match Vol 1. 紙月出荷票 is granted on both Ch2 and Ch6 intake, so standalone replay is safe.

## Must-fix (fix while scripting, non-blocking)

This would have blocked in round 1, because it lets a player solve a chapter without its feature. It is a one-token change with no effect on design or plot, so under this round's rule it does not force a V4.

1. **Ch5 二点 is killed by the Ch2 counter rule (L110, L112, L220).**
   - **Problem.** Ch2 teaches, and grades on, 「薄い紙は紙の枚数で、完成品は商品の点数で記録する」, and the maker's dispatch obeys it. L112 claims 「二点 counts commissioned items of either kind」.
   - **Why the rule settles it.** Point 点 can count artworks, but the same maker's dispatch counted K-06 itself, a finished cut-paper figure, as 一枚. So a player who learned Ch2 knows that two paper copies from this maker would be 二枚. 二点 therefore rules out rows 2+4 before 開口部 is read. This is exactly the v2 cross-chapter failure again.
   - **Fix.** Make the order quantity counter-neutral: 「見本と同じ大きさの開口部がある額／数量 2」 (form style), or blank 二点 together with the noun phrase. Update L110, L112 ("数量 2 counts…") and the test string at L220.

## Nice-to-have

1. **L17, L35.** The Ch1 stock key must not tell the player that K-06 is a single sheet. Otherwise 2 sheets + 1 frame is dead before Ch2. Let it say only that K-06 is the stock number for the 原画. Uniqueness should be earned in Ch2, and 一枚しかない then pays off in Ch6.
2. **L70.** 再生 decides the cue but is not on the L44 teach list. Have Toki say 「再生（さいせい）」 with ruby while loading the recording.
3. **L110, row 4.** 線に沿って紙を切り抜く could be read as cutting the frame's mat window, which would make 1+3+4 look defensible. Grade 1+3 exactly and keep row 4. Then have the maker's retry line distinguish "paper figure" from "frame" in the scene text, not in the row.
4. **L120.** List all four one-leaf-per-buyer combos as survivors, not two. The retry text should not imply a left/right layout.

## Wishlist (0–2)

Hook 2, Named feature 1 (Ch5 二点), Slider safety 2, Fair play 2, Culprit 2, No quiz/consequence 2, Payoff rhythm 2, Banned tropes 2, Structure/words 2, Culture tags 2 = **19/20**.
