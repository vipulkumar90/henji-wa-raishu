# Review: Ch2 (Kokura) and Ch3 (Hakata), design-level issues left open

Small defects (dialect, self-reference, particles, ruby, en mismatches, speaker tags) were fixed in place. The items below need a writer or design decision.

## Continuity with Ch1 and the bible
1. **Lot あ's location (Ch1 vs Ch2).** Ch1 `carbon` puts Ritsu at Hibikino with the あ bundle on his knee, pressing a pencil on its folded carbon. Ch2 says both bundles have waited side by side on the Kokura shelf since the previous tour (`counter` line 「台の上と棚の上で、並んで待っていました」, `accepted` 「預かった二袋は、雨の日も棚の上で待っていました」), and `carbon_a` says the pencil dent is 「あの朝のまま」 while the date matches い. One line is needed to reconcile this, e.g. only the carbon travelled, or Ritsu carried あ back ahead of the party.
2. **The original's date field (Ch1 vs Ch3).** Ch1 locks the sixth leaf at home (「店の紙を動かすと、戻って確かめるものがなくなる」). Ch3 `origin` reads 「六号の原票の、外側の日付欄」 from the papers bag in Hakata. The bible says "the original's outer-date stub", so make it a detached outer-date stub or a carbon of the date field, and say so in the line.
3. **The sleeve (Ch2 vs Ch3).** In Ch2 Ritsu locks the 綴じ袋 and his request in the Kokura till drawer. In Ch3 `request` the copy of his request is found 「綴じ袋のすみに」 inside the travelling papers bag. Either give the sleeve to the party in Ch2 or change the Ch3 container. The ids 木曜の当番願い (Ch2) and 木曜の希望票 (Ch3) still describe one story told two ways (Ch2 notes flagged this).
4. **Cup 3 and Mame's rule.** In Ch3 `served` no coffee is poured. A clean cup is put away, Kayo takes the handle and Mame releases spoon 3. The bible rule says "Empty cups travel as crockery" and only an accepted filled cup earns a spoon. Add a pour beat, for example the cup is filled after it is put away and before the cake, or clarify the rule for cup 3.

## Fair play
5. **Ch3 first proof: two defensible rebuttals.** Riku objects 「もう済みでは？」. The winning present is なおして, because the request form shows the job is still to do. 佳代の荷造り札 (the panel) is also a reasonable rebuttal, and it is in inventory. I reworded the prompt from 「札と合う紙」, which pointed at the panel, to 「陸の言葉に答える紙」. Consider also accepting the panel, or a non-advancing response to it.
6. **Ch3 なおす reasoning.** It is fair: a request, the matching verb in the panel, and Kayo's 「うちの台所の言葉で、読んでね」. But in the Ito lead, Ito (Kitakyushu) says she read it as 直す. The fact-check lists なおす = put away as Kokura usage too, so a Wakamatsu native mistaking it is weak. Give the misreading to Sumi only, or have Ito say she nearly forgot because she has been away from the counter.
7. **Ch2 clip step is trivial.** clip_a/clip_i must be each lot's own carbon phrase, which is label matching. The real deduction is the cloth. This is fine per the bible. Just noting that the clip adds no inference.
8. **Ch3 `found`.** Sumi mentions 「律さんの希望票」 even if the player never opened the optional `request` exhibit. Gate the line on `saw_request` or tolerate it.

## Learner readability
9. **あの束／いの束.** For an N3 reader, あの束 reads first as "that bundle". This is consistent with Ch1's あの控え, so it is a global style choice. Consider 「あ」の束 in the choice labels.
10. **Ruby that the format cannot carry.** Clue spans can't hold ruby, so 綴 (not jōyō) in 受付の綴じ袋, 売上帳, 振替の控え and 招待状 appear without readings. 「今回から次回へ振替。原票はそのまま。」 is pinned verbatim by `ch03.test.ts`, so 振替 has no reading anywhere in Ch3. Options: allow ruby in clues.json `lines` or `titleJa` for these ids, or relax the verbatim test to compare ruby-stripped text.
11. **Ch3 `room` English.** 「修理を待つ物」 is rendered "other jobs waiting their turn" because the pre-commit LEAK regex bans "repair". The Japanese states the repair jobs openly. The softened English slightly under-translates. Accept this, or let the LEAK test allow this one neutral mention.

## Facts not in vol1-factcheck.md
12. Ch2 places the pickup counter 「市場の屋根の下」 near Tanga Market, which implies a roofed market street. This is plausible but not in the fact-check. Verify it, or keep the counter clearly fictional and generic.
13. Minor: in Ch2 `till_fail` Ritsu says the key was "round my neck", and in `accepted` he takes it from his breast pocket. This works if it is meant as part of his evasion. Otherwise align the two.
