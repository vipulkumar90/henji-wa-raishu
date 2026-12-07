# Ch3 notes (v1_hakata, files ch03.*)

**Clue chain.** Hook なおして (Kayo's card, request grammar) + 修理に出しました (Sumi's margin, report, no cup named) + Ch2's 佳代の荷造り札 (read, not redeclared) -> queue the runner. Then in the recipe pocket: 振替の控え + 原票の日付 + the Ch1 seal (六号の見出し, plain text, not granted) -> deliberate deferral. 木曜の希望票 is a copy of Ritsu's Ch2 当番願い (decoy). 八重の招待状 is filed after.

**Verb: queueing the runner.** Pick 「これから／済み」, one panel line as precedent, 「食器棚へ／修理箱へ」, then Send with one presented clue. Unique win: これから | 洗ったスプーンは食器棚になおす | 食器棚へ | なおして. Failure resets all four, Kayo runs in with a spare handle, minutes pass (retry, English = R). Cup stays under the cloth; nothing shows its condition.

**Second deduction (same copy sheet).** Present 振替の控え against Kayo's 「次回は書き間違いと違うと？」 after inspecting stub, original date and seal. Unique win 振替の控え. Name box on the stub is blank. Sets deferral_found. Sumi states both men used the desk; Ritsu's request proves only a wish for Thursday.

**Teaches.** exhibits/hook/margin/panel: read the request as a request. state/pick_example/destination/proof: a verb means what the matching usage in the same kitchen says. pocket/stub/origin/seal/proof_two: a transfer note plus an untouched original plus the same seal = deliberate.

**check_link.** After the queue win: (なおして, 佳代の荷造り札). After deferral: (振替の控え, 原票の日付), (振替の控え, 六号の見出し).

**For later writers.**
- Variables: queued, deferral_found. New ids: なおして, 修理に出しました, 振替の控え, 原票の日付, 木曜の希望票, 八重の招待状. Casebook: painted_clay (yokai), naosu (note).
- Ch4: 八重の招待状 reads 「道頓堀のランタン座まで、来てや。コーヒーは、私が自分で受け取るで。場所は、着いてから教えるわ。」 It names no handover points; you set 正面の受付／楽屋口. Spoon three is released; spoons now nest in the roll (card 5).
- Ch5: Riku pencils four breakfast circles on his rota in Ch3 (plant only; not near the stub). The seal 六号・朝番 is shown only as a heading, no speakers.
- Ch6: the stub's name box is blank; 原票 still reads 今回, dispatch copy reads 次回.
- Naho's note 「今日は雨。干したばかりの布巾をまた取り込んだよ。」 is in Ch3 postcard.
- Backgrounds hakata_shrine, hakata_dessert, cg_hakata_spoons are used and must be registered in src/ui/art.ts when the art lands (chapters.test fails on them until then).
