LIST clues = 青色切符, 合鍵
EXTERNAL present(clue_id)
EXTERNAL grant_clue(clue_id)
-> arrival

=== arrival ===
｜喫茶店《きっさてん》に入ると、床に〖青色切符〗が落ちていた。 # speaker: 探偵 # expr: curious # bg: cafe # en: A blue ticket lay on the floor of the café.
* [もう一度見る # en: Look again]
    ~ grant_clue("合鍵")
    帳簿《ちょうぼ》の下に合鍵がある。 # clue: 合鍵 # en: There is a spare key beneath the ledger.
    -> arrival
* [奥へ進む # en: Go to the back room]
    -> contradiction

=== contradiction ===
切符は見なかった。 # speaker: 店主 # expr: tense # bg: back_room # yokai: kodama # note: kissaten # en: I never saw a ticket.
* [青い切符を提示する # en: Present the blue ticket]
    { present("青色切符"):
        店主は切符を見て、うなずいた。 # en: The owner saw the ticket and nodded.
    - else:
        手元に切符がない。 # en: You have no ticket to show.
    }
    -> END
* [店を出る # en: Leave the café]
    -> END
