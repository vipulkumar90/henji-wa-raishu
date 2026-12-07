# Review: Ch4 (Osaka) and Ch5 (Nagoya), 2026-12-07

Small defects were fixed directly in `stories/vol1/ch04.ink`, `ch05.ink` and `ch05.clues.json`: readings, dialect forms, grammar, English, one small leak and two continuity slips. This file lists only the design-level items that were **not** changed.

## Ch4

1. **The decline reading is ruled out before the reply is read.** Ch3's invitation (`八重の招待状`) already says 「コーヒーは、私が自分で受け取るで」. So 空のトレー / 配達なし lose before 飲む is used, and the bible's mask test ("Yae could ... decline the coffee") does not fully hold. The dispatcher's restatement in `lobby` was reworded to a neutral rule ("any coffee goes into her own hands"). The invitation itself was not touched. Options: soften the Ch3 wording (「受け取るかどうかは、着いてから返事するわ」), or accept that 飲む is confirmation only.
2. **"机の上の四枚" does not match the exhibits.** Of the four exhibits, only the reply is a sheet on the table. The others are the dispatcher's spoken account, the plan on the wall and the café sign. Either say 「調べるものは四つ」 or make all four into papers.
3. **The front-desk path uses the dispatch-room art.** `served_front` and `reason_front` take place at the entrance desk but use `bg: osaka_table`. There is no front-desk background. Either add one or keep `osaka_table` on purpose.
4. **Keys.** The bible says "keys at knee", but the Ink says 「チョッキの腰で鍵束」. Check this against the portrait.
5. **Yae's dialect.** 遅れとる and ふさがっとる were changed to the Osaka 〜てる form, so her voice is distinct from the sisters' とる. 言うとった was kept because it is natural in Osaka speech.

## Ch5

6. **The diary dates changed, so please confirm.** The leaves were dated 今朝, but the notebook was with Yae in Osaka and then with the party overnight. Towa could not have written this morning's entries in it. They now read 「先週の同じ朝」 (Towa: 「こないだの朝の二枚」), which matches hint H, "Compare the message with **the earlier entries**". The bible line "Two diary leaves describe the same morning" still holds. Lines that still suggest today: Towa 「坂のあとの一杯は、特別だがね」 and Riku 「メッセージが指していたのは、そのうちの一つ」. Both are fine, but reread them. The alternative fix is to make the leaves loose sheets Towa wrote today and then files in the diary.
7. **Where the pencil memo goes.** The choice reads 「出席票に、鉛筆で書いてみる」, but the memo appears in the notebook margin (余白). Writing on the evidence slip and writing in the margin are not the same thing. Pick one.
8. **Towa's dialect is heavy.** だがね appears in 6 of her 14 lines (twice in one of them), against the brief's "in moderation". Two misused みゃあ were fixed: 約束だったみゃあ became 約束だったがや, and そう言うみゃあ became そう言うんだわ. うみゃあ (うまい) is correct and was kept. Consider changing some だがね to plain endings or to でね / がや / だわ.
9. **The clock has no setup.** Ito's 「母さんの時計、やっぱり進んどる」 implies the fast clock was mentioned earlier. It was not, in Ch1–4. Either plant it in Ch1 or drop やっぱり.
10. **Fair play.** This works as designed. かご → 二枚目 → 地面 stays plausible until けった is linked to 一枚目 (こいで, パンク). No English names the vehicle before the win. One note: the left sketch 「輪が二つの乗り物。ハンドルの前に、かご」 effectively shows a bicycle, so the challenge for a reader who knows 自転車 is only to link けった to that picture. That is acceptable.

## Both chapters

11. **Ito's dialect drifted to Hakata.** Ch4 and Ch5 had Ito using ば (object marker), ばい and ったい, which are Hakata/Chikugo forms that she never uses in Ch1–3. They were corrected to を, よ and っちゃ. ごと (〜ように) and ちゅう were kept because they are plausible in northern Kyushu. The bible marks Kitakyushu ちゃ/よる frequency as UNVERIFIED.
12. **Furigana density.** Furigana use varies a lot by chapter (Ch1 11, Ch2 55, Ch3 6). Ch4 had only 3. About 40 readings were added across Ch4 and Ch5 for kanji above N4, on first use per stitch. They were kept out of clue spans and out of lines the tests match exactly (`楽屋口。…` in `points`, Naho's clock note, the attendance strip). The volume needs one agreed ruby policy.
13. **Fact-check.** Every real-world claim is covered by `vol1-factcheck.md`: Dōtonbori Edo history, Ōsu arcades, けった, Nagoya Castle 鯱, and the Shinkansen route with no times. Nothing new was found.
