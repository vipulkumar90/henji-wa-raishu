# Ch2 Kokura notes (`v1_kokura`, files ch02.*)

**Clue chain (all 8 new ids, none from Ch1).** Inspect あ carbon `お預かりしました`, い carbon `買いました`, Riku's identical copy `律に豆を二袋渡した`, and today's `在庫表` (gloss 二袋 = two bags). Then lift each bundle, clip one owned clue to it, set it on a cloth, ring once. After a correct ring: `売上帳` (い only, 買い取り), `受付の綴じ袋` (「六号・朝番」 seal and number, writer box blank, Ritsu put it away), `木曜の当番願い` (Ritsu's, thin hand, 来週木曜 朝番), `佳代の荷造り札` (folded, unread, clipped to the case lid).

**Verb: two-bundle handover.** Stitches `exhibits` (hub) > `carbon_a/carbon_i/copy/sheet` > `lift_a` (present choice `lot_a`) > `set_a` > `lift_i` (`lot_i`) > `set_i` > `review` > bell `check_ring`. Win is exactly あ=`お預かりしました`+「巡業へ返す」 and い=`買いました`+「店に残す」. Any other move: `till_fail` (Ritsu 「ちょっと待って。そこは僕が開けるから。」, shuts drawer on the sleeve, hunts for his key, ten minutes pass) then `retry`; all four move variables reset together. `rung` is set only on success; `check_link` links 買いました~売上帳 and 受付の綴じ袋~木曜の当番願い after it.

**What it teaches.** お預かりしました acknowledges custody of a past handover (律に marks the recipient); 買いました is a purchase. 渡した alone and a stock count decide neither. Both teaching lines come after the ring, in the ledger scene.

**Facts used.** 旦過市場 in Kokura; 小倉三鈴 (kappa, white fox from 小笠原騒動, Kokura Gion drum). Nothing else about Kokura. No train line or time.

**For later writers.**
- Ch3: Kayo's panel is `佳代の荷造り札`, folded and unread. Its two lines (洗ったスプーン~, 欠けたスプーン~) are yours to reveal. Ritsu's Thursday item here is `木曜の当番願い`; Ch3 declares its own `木曜の希望票`, so choose one story: same sheet, or a second request.
- Ch5/6: the sleeve shows 「六号・朝番」 with no writer box; Ritsu says both men share that desk (Riku's name never appears).
- Ritsu stays live: till evasion, sleeve, shift request. Riku says nothing about Thursday or the rota in Ch2.
- Naho's note is verbatim. Casebook id `kokura_bells` appended to `yokaiIds`.
- Bg ids used: `kokura_market`, `kokura_counter`, `cg_kokura_bags`. They are not yet in `backgroundIds`, so `chapters.test` ch02 fails on bg until the maintainer registers them (same for ch03).
- Test: `src/engine/ch02.test.ts` (12 tests, all green). It enumerates all 18x18 moves with `ChoosePathString` and finds exactly one win.
