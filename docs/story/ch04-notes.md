# Ch4 notes (v1_osaka, files ch04.*)

**Clue chain.** Read 八重の返事 (飲む: 「コーヒーは飲む。」, 行かへん: 「店には行かへん。」), the dispatcher's secondhand 断ったって (no object), 二つの受取場所 (正面の受付 / 楽屋口: both 歩いて三分, 係が一人, same pins) and ランタンの店 (店 = the café inside the theatre, equally far from both points). 八重の招待状 (Ch3) is only used in check_link, not redeclared.

**Verb: dispatching the round.** Pick cargo (カップ／空のトレー), attach one owned clue to the coffee, set the runner token (正面の受付／楽屋口／配達なし), attach one clue to the journey, then ring. Unique reading: カップ | 飲む on the coffee | 行かへん on the journey | either pin. The two pins are deliberately equal (brief + v3 fix), so two submissions win and they differ only by pin. Failure (retry): token returns, five minutes pass, the pre-show bell rings, all four choices reset together, no per-piece feedback.

**Teaches.** reply/assist/points/cafe: 飲む accepts the coffee, 行かへん negates going to the café (店), 断ったって has no stated object. pack/clause_coffee/move/clause_journey/call: attach each clause to the thing it describes. After the win: Yae drinks, the lid's ring on her little finger props the stage-door latch (cg_osaka_latch), card 6 `dotonbori` (note).

**check_link.** After round_ok: (飲む, 八重の招待状), (行かへん, ランタンの店).

**For later writers.**
- Variables: round_ok, cargo, pin, coffee_clause, journey_clause. New ids: 飲む, 行かへん, 断ったって, 二つの受取場所, ランタンの店, とわの道のり日記. Casebook note: dotonbori.
- Ch5: とわの道のり日記 is a small cloth-covered notebook tied with a cord; Yae did not read it; Towa said she would open it in Nagoya. The two leaves (けった / 買い物かご) are yours to show. The diary measures journeys by tiredness.
- Ch5/Ch6 plant: Naho's postcard shows socks on the insulated box and the driver's slip 「今回　五件」 against six ordered cups; Riku says nothing. Ritsu's text asks about the Thursday morning shift and says he only put the sleeve away.
- Spoons: four are now nested in the roll (spoon four released at the handover).
- Backgrounds osaka_table, osaka_stage_door, osaka_dotonbori_night, cg_osaka_latch must be registered in src/ui/art.ts when the art lands (chapters.test fails on them until then).
