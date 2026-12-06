LIST clues = 青色切符, 合鍵, 受付簿
EXTERNAL present(clue_id)
EXTERNAL grant_clue(clue_id)
// The same-name Ink fallback below supplies this rule when the host leaves it unbound.
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
-> arrival

=== arrival ===
｜喫茶店《きっさてん》に入ると、床に〖青色切符〗が落ちていた。 # speaker: 探偵 # expr: curious # bg: cafe # en: A blue ticket lay on the floor of the café.
* [もう一度見る # en: Look again]
    ~ grant_clue("合鍵")
    帳簿《ちょうぼ》の下に合鍵がある。 # clue: 合鍵 # en: There is a spare key beneath the ledger.
    -> arrival
* [奥へ進む # en: Go to the back room]
    -> contradiction
* [受付を調べる # en: Check the front desk]
    台の上に〖受付簿〗がある。 # en: A visitor log lies on the counter.
    -> arrival

=== contradiction ===
切符は見なかった。 # contradiction: s1 # speaker: 店主 # expr: tense # bg: back_room # yokai: kodama # note: kissaten # en: I never saw a ticket.
* [証拠を提示する # en: Present evidence # present: s1]
    -> resolve
* [店を出る # en: Leave the café]
    -> END

=== resolve ===
// Empty submissions can occur when replaying a phase 1 checkpoint after its fixed choice.
{
- (submitted_clue == "" || submitted_clue == "青色切符") && present("青色切符"):
    店主は切符を見て、うなずいた。 # en: The owner saw the ticket and nodded.
    -> END
- submitted_clue == "":
    手元に切符がない。 # en: You have no ticket to show.
    -> END
- else:
    -> retry
}

=== retry ===
店主は首をかしげた。 # contradiction: s1 # speaker: 店主 # en: The owner tilts their head.
+ [証拠を提示する # en: Present evidence # present: s1]
    -> resolve
* [店を出る # en: Leave the café]
    -> END

=== function check_link(a, b) ===
~ return (a == "青色切符" && b == "受付簿") || (a == "受付簿" && b == "青色切符")
