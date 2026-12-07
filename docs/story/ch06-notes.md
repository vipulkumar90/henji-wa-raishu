# Ch6 notes (v1_tokyo, files ch06.*)

**Clue chain.** お届けします (transcript ①, Sumi reads) + お届けになります (②) + お受け取りになります (guest card, no number). Ch5's 六号の出席票 (①陸 ②律, numbers only) acts as the roster. After the cast: 陸の当番表 (granted in the blind review), 発送控え (dispatch copy, 配達の日 reads 次回), 六号の突き合わせ (Sumi's four-paper match: 見出し, 出席票, 振替の控え, 発送控え). The Ch1 rule (訂正用紙の見本) is read aloud from Sumi's copy in `rule`, not redeclared. 訂正済みの控え is granted at the payoff.

**Verb: casting the undertaking.** Phase 1, Rehearse: assign ①, ② to 「運ぶ人の言葉／立会人の言葉」 and the guest card to 「お客様の動き／運ぶ人の動き」, then 「通して読む」 with the empty tray. Unique cast: 運ぶ人 | 立会人 | お客様の動き. Any other: `retry_a` (both cards hold the handles, ten minutes pass, all three picks reset; English = R). Then `blind` (both forms replaced with ＿＿, rota/till/names fit either man, white paper peeled off in `restore_forms`) and `match`.
Phase 2, Place tray + rule reading + Present: tray in front of 陸／律 (read from the roster), rule 「運ぶ人が書く／立会人が書く」, present a clue. Unique win: 陸 | 運ぶ人が書く | 六号の突き合わせ (only Ch6 clues can be presented in the test walker, so the Ch3 transfer is carried by that clue). Any other: `retry_b`, tray and rule reset together.

**Teaches.** お届けします = the speaker commits to doing it; お届けになります = raises someone else's act, speaker watches and confirms; お受け取りになります = the guest's act. Numbers are not roles: the strip alone names no bearer. Ritsu's Thursday request is a wish to work, not an edit.

**Payoff.** Show rota / ask Thursday both lead to `confess`: four place cards out, three back, Naho's kept; 「木曜も、四人で食べたかったんです。」 `restore_date` strikes 次回 with one ruled line, writes 今回, dates and names it; original still legible. Riku calls Naho (verbatim line); Naho's note 「靴下はもう乾いたよ。帰ったら、トーストを半分こしよう。」 Cards: 8 `kitchen_street` (note), 9 `okiteke_hori` (yokai). Only Kappabashi and 置いてけ堀 facts from the factcheck are stated.

**check_link.** After the editor is named: (六号の出席票, お届けします), (振替の控え, 訂正用紙の見本), (発送控え, 原票の日付), (発送控え, 六号の突き合わせ).

**For later writers.**
- Variables (local): rehearsed, matched, editor_named, restored, c1, c2, cg, tray_who, rule_who. New ids: お届けします, お届けになります, お受け取りになります, 発送控え, 陸の当番表, 六号の突き合わせ, 訂正済みの控え.
- Ch7: Riku carries the empty case home and has promised to carry the box; Naho's Thursday invitation is accepted by phone only as a question. Naho has not answered the sixth-cup invitation. One spoon ring is left on the roll.
- Riku's confession says the recipient leaf was never opened. Naho's cup, leaf and books are untouched.
- Backgrounds tokyo_kappabashi, tokyo_workbench, cg_tokyo_tray must be registered in src/ui/art.ts (chapters.test fails on them until then). Casebook ids appended to src/ui/casebook.ts.
