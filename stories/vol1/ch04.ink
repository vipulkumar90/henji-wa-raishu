LIST clues = 飲む, 行かへん, 断ったって, 二つの受取場所, ランタンの店, とわの道のり日記
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_reply = false
VAR saw_assist = false
VAR saw_points = false
VAR saw_cafe = false
VAR cargo = ""
VAR coffee_clause = ""
VAR pin = ""
VAR journey_clause = ""
VAR round_ok = false
-> v1_osaka

=== v1_osaka ===
-> arrive

= arrive
新大阪から乗りついで、夜の｜道頓堀《どうとんぼり》に着く。川ぞいの道に、明かりがずらりとならんでいる。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: From Shin-Osaka they change trains and reach Dotonbori at night. Lights stand in a long row along the riverside road.
ランタン座は、細い道の奥にある古い｜劇場《げきじょう》だ。入口の上に、丸い｜提灯《ちょうちん》が一つ、ゆれている。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: The Lantern Theatre is an old playhouse at the end of a narrow lane. One round lantern sways above its entrance.
箱は僕が運びます。四杯目は八重さんですね。｜招待状《しょうたいじょう》には、「場所は着いてから」とありました。 # speaker: riku # expr: neutral # bg: osaka_dotonbori_night # en: I'll carry the case. The fourth cup is for Yae, isn't it? The invitation said she'd tell us where once we arrived.
入口の戸は開いている。中から、｜稽古《けいこ》の｜太鼓《たいこ》の音が、遠く聞こえてくる。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: The entrance door stands open. From inside comes the faint sound of a rehearsal drum.
提灯のかげで、まめが砂糖つぼからのぞく。スプーン巻きの三つの輪を、指でなぞって数えている。 # speaker: mame # expr: neutral # bg: osaka_dotonbori_night # en: In the shadow of the lantern Mame peers out of the sugar bowl, tracing the three rings in the spoon roll with a finger and counting them.
{lead == "ito":
    八重ちゃん、元気にしとるかね。この町は、いつ来てもにぎやかやね。 # speaker: ito # expr: smile # bg: osaka_dotonbori_night # en: I wonder if Yae is doing well. This town is lively whenever you come, isn't it?
- else:
    ここが四杯目の場所ですね。まず、八重さんの返事を読みましょう。 # speaker: sumi # expr: neutral # bg: osaka_dotonbori_night # en: So this is where the fourth cup goes. Let's read Yae's reply first.
}
-> lobby

= lobby
｜受付《うけつけ》のうしろに、小さな部屋がある。長い机と、壁の板。板には劇場の図がかかっていて、赤いピンが二本さしてある。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Behind the reception is a small room with a long table and a board on the wall. A plan of the theatre hangs on it, with two red pins stuck in.
机の上に、木の｜駒《こま》が一つ。「｜走《はし》り駒」と呼ぶらしい。置かれたピンの場所へ、トレーが走る。 # speaker: narrator # expr: neutral # bg: osaka_table # en: On the table sits a wooden token called the runner. Whichever pin it is set at, the tray runs there.
｜配達係《はいたつがかり》の｜青年《せいねん》が、手をふいて立ち上がる。 # speaker: narrator # expr: neutral # bg: osaka_table # en: A young man, the dispatcher, wipes his hands and stands.
ようこそ、ランタン座へ。配達係です。八重さんから、話は聞いています。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Welcome to the Lantern Theatre. I'm the dispatcher. Yae has told me about you.
コーヒーは、八重さんの手に、じかに渡す決まりです。受け取る間は、｜持ち場《もちば》を係が代わります。ピンは二本とも、同じ決まりです。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The rule is that any coffee goes straight into Yae's own hands. While she has it, a staff member covers her post. The same rule holds at both pins.
配達は、トレーに何をのせるか、駒をどこに置くか、最後にベルを鳴らすか、で決まります。 # speaker: narrator # expr: neutral # bg: osaka_table # en: A delivery is decided by what goes on the tray, where the token is set, and whether the bell is rung in the end.
紙も二枚、そえてください。一枚はコーヒーに、一枚は道のりに。八重さんの言葉で、決めるんです。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Please attach two papers as well, one to the coffee and one to the journey. You decide them from Yae's own words.
ベルの前なら、何度でも組み直せます。ただ、鳴らしたら、もう戻れません。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Before the bell you can rearrange it as often as you like. But once it's rung, there's no taking it back.
ベルの前に、机の書類を全部見てもいいですか。 # speaker: riku # expr: neutral # bg: osaka_table # en: May we look over all the papers on the table before the bell?
どうぞ。机の上の四枚です。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Of course. The four sheets on the table.
{lead == "ito":
    ちゃんと読んでからね。急いで鳴らして、冷めたコーヒーを出すわけにはいかんけね。 # speaker: ito # expr: neutral # bg: osaka_table # en: I'll read them properly first. We can't go rushing the bell and send out cold coffee.
- else:
    全部読んでから決めます。書類は、何度見てもいいんですよね。 # speaker: sumi # expr: neutral # bg: osaka_table # en: I'll read everything before I decide. We may look at the papers as many times as we like, can't we?
}
-> table

= table
配達台の上に、紙が四枚。ベルを鳴らす前に、全部の返事を読む。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [八重の返事を読む # en: Inspect]
    -> reply
+ [係の青年の話を聞く # en: Inspect]
    -> assist
+ [受取場所の図を読む # en: Inspect]
    -> points
+ [店の札を読む # en: Inspect]
    -> cafe
+ {saw_reply && saw_assist && saw_points && saw_cafe} [配達を組む # en: Pack]
    -> pack

= reply
八重の返事の紙。電話で聞いた言葉を、係の青年が、そのまま書きとめたものだ。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
コーヒーは〖飲む〗。 # clue: 飲む # speaker: yae # expr: serious # bg: osaka_table # en: Read the whole reply before sending the round.
店には〖行かへん〗。 # clue: 行かへん # speaker: yae # expr: serious # bg: osaka_table # en: Read the whole reply before sending the round.
紙のすみに、「八重」と、大きな字で名前がある。それで全部だ。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
~ saw_reply = true
+ [机に戻す # en: Inspect]
    -> table

= assist
係の青年が、頭をかく。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
「八重さん、〖断ったって〗。」と、｜楽屋《がくや》で聞いたそうだ。 # clue: 断ったって # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
誰から聞いたのかは、覚えていない。何を断ったのかも、聞いていない。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
~ saw_assist = true
+ [机に戻す # en: Inspect]
    -> table

= points
壁の図に、ピンが二本。図のすみの札に、｜受取場所《うけとりばしょ》は、二つと書いてある。 # speaker: narrator # expr: neutral # bg: osaka_table # en: 受取場所 = handover point
〖二つの受取場所〗。正面の受付。歩いて三分。係が一人。入口の｜鈴《すず》が鳴る。 # clue: 二つの受取場所 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
楽屋口。歩いて三分。係が一人。｜鉄《てつ》の戸が鳴る。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
ピンの大きさも、赤い色も、同じだ。どちらも、八重が受け取る間は、係が持ち場を守る。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
~ saw_points = true
+ [机に戻す # en: Inspect]
    -> table

= cafe
〖ランタンの店〗。劇場の中にある、小さな｜喫茶店《きっさてん》だ。劇場の人は、ただ「店」と呼ぶ。 # clue: ランタンの店 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
幕の前は、いつも｜混《こ》んでいる。｜廊下《ろうか》をいくつも曲がった先で、受付からも楽屋口からも、同じくらい遠い。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
~ saw_cafe = true
+ [机に戻す # en: Inspect]
    -> table

= pack
最初に、トレーにのせるものを決める。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [カップ # en: Pack]
    ~ cargo = "カップ"
    -> clause_coffee
+ [空のトレー # en: Pack]
    ~ cargo = "空のトレー"
    -> clause_coffee
+ [机を見直す # en: Inspect]
    -> table

= clause_coffee
コーヒーにそえる紙を、一枚選ぶ。 # contradiction: coffee_clause # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [この紙を、コーヒーにそえる # en: Pack # present: coffee_clause]
    ~ coffee_clause = submitted_clue
    ~ submitted_clue = ""
    -> move
+ [組み直す # en: Inspect]
    -> revise

= move
次に、走り駒を動かす。ピンの上か、動かさずに、そのままか。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [走り駒を、正面の受付に置く # en: Move]
    ~ pin = "正面の受付"
    -> clause_journey
+ [走り駒を、楽屋口に置く # en: Move]
    ~ pin = "楽屋口"
    -> clause_journey
+ [走り駒を、配達なしのまま置く # en: Move]
    ~ pin = "配達なし"
    -> clause_journey
+ [組み直す # en: Inspect]
    -> revise

= clause_journey
道のりにそえる紙を、一枚選ぶ。 # contradiction: journey_clause # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [この紙を、道のりにそえる # en: Move # present: journey_clause]
    ~ journey_clause = submitted_clue
    ~ submitted_clue = ""
    -> call
+ [組み直す # en: Inspect]
    -> revise

= call
トレーは「{cargo}」、駒は「{pin}」、コーヒーの紙は「{coffee_clause}」、道のりの紙は「{journey_clause}」。ベルの前に、もう一度だけ決められる。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Read the whole reply before sending the round.
+ [配達のベルを鳴らす # en: Call round]
    -> check_round
+ [組み直す # en: Inspect]
    -> revise

= revise
~ cargo = ""
~ coffee_clause = ""
~ pin = ""
~ journey_clause = ""
~ submitted_clue = ""
-> table

= check_round
{cargo == "カップ" && coffee_clause == "飲む" && journey_clause == "行かへん" && (pin == "正面の受付" || pin == "楽屋口") && present("飲む") && present("行かへん"):
    ~ round_ok = true
    -> served
- else:
    ~ cargo = ""
    ~ coffee_clause = ""
    ~ pin = ""
    ~ journey_clause = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
ベルが鳴って、走り駒が板の上を走る。しばらくして、トレーが、同じ道を戻ってきた。受け取る人は、来なかった。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The dispatcher clears the round for another try.
あれ、おかしいな……。もう一度、はじめから組みましょうか。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The dispatcher clears the round for another try.
時計を見ると、五分たっている。開演前のベルが、廊下の向こうで鳴った。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The dispatcher clears the round for another try.
駒は台にもどされ、トレーも紙も、全部ひとまとめに片づけられた。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The dispatcher clears the round for another try.
+ [配達台からやり直す # en: Inspect]
    -> table

= served
{pin == "正面の受付":
    -> served_front
- else:
    -> served_door
}

= served_front
ベルが一度鳴る。駒が「正面の受付」のピンに着く。トレーを持って、｜廊下《ろうか》を三分歩き、入口の机に置く。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The bell rings once. The token settles on the front reception pin. The tray is walked down the corridor for three minutes and set on the entrance desk.
カップには、運ぶあいだだけ、小さなふたがのっている。入口の｜鈴《すず》が、ちりんと鳴った。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The cup wears a small lid for the walk only. The entrance bell gives a tinkle.
受付の係が、八重の持ち場に入る。奥から、八重が出てくる。長いチョッキの腰で、｜鍵束《かぎたば》が小さく鳴った。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The reception clerk steps in to cover her post. Yae comes out from the back, the keys at her waist jingling beneath her long waistcoat.
ほな、いただくで。自分で受け取る、て言うたしな。 # speaker: yae # expr: smile # bg: osaka_table # en: Right, I'll have it. I did say I'd take it myself.
八重が持ち手を｜握《にぎ》る。トレーを持っていた{lead == "ito": 糸 - else: 澄}の手が、そっとはなれる。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Yae takes the handle. The hand of the sister who held the tray eases away.
受け取る人が持ち手を持ち、渡す側が手を放す。二つそろって、受け取りだ。 # speaker: narrator # expr: neutral # bg: osaka_table # en: The one receiving takes the handle, and the one giving lets go. With both, the handover is done.
まめが四本目のスプーンを放す。ぬれた輪の中から、木の色が戻ってくる。 # speaker: mame # expr: neutral # bg: osaka_table # en: Mame releases the fourth spoon. The colour of the wood returns from inside the wet ring.
-> reason_front

= served_door
ベルが一度鳴る。駒が「｜楽屋口《がくやぐち》」のピンに着く。トレーを持って、｜廊下《ろうか》を三分歩き、｜鉄《てつ》の戸の前に置く。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: The bell rings once. The token settles on the stage door pin. The tray is walked down the corridor for three minutes and set before the iron door.
カップには、運ぶあいだだけ、小さなふたがのっている。鉄の戸が、ごとんと鳴った。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: The cup wears a small lid for the walk only. The iron door gives a dull thud.
｜戸口《とぐち》の係が、八重の持ち場に入る。奥から、八重が出てくる。長いチョッキの腰で、｜鍵束《かぎたば》が小さく鳴った。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: The doorkeeper steps in to cover her post. Yae comes out from the back, the keys at her waist jingling beneath her long waistcoat.
ほな、いただくで。自分で受け取る、て言うたしな。 # speaker: yae # expr: smile # bg: osaka_stage_door # en: Right, I'll have it. I did say I'd take it myself.
八重が持ち手を｜握《にぎ》る。トレーを持っていた{lead == "ito": 糸 - else: 澄}の手が、そっとはなれる。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Yae takes the handle. The hand of the sister who held the tray eases away.
受け取る人が持ち手を持ち、渡す側が手を放す。二つそろって、受け取りだ。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: The one receiving takes the handle, and the one giving lets go. With both, the handover is done.
まめが四本目のスプーンを放す。ぬれた輪の中から、木の色が戻ってくる。 # speaker: mame # expr: neutral # bg: osaka_stage_door # en: Mame releases the fourth spoon. The colour of the wood returns from inside the wet ring.
-> reason_door

= reason_front
コーヒーは、飲む。そう言うたやろ。行かへん、て言うたんは、店のことや。 # speaker: yae # expr: serious # bg: osaka_table # en: I'll have the coffee. I said so, didn't I? What I won't do is go to the café.
えっ、そっちですか。……すみません。「断った」としか、聞いてなくて。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Oh, that's what it was? I'm sorry. All I'd heard was that she'd said no.
{lead == "ito":
    断ったのは、店に行くことの方やったんやね。コーヒーまで断ったんやない、ちゅうこと。 # speaker: ito # expr: smile # bg: osaka_table # en: So what she turned down was going to the café. It wasn't the coffee she'd refused.
- else:
    断ったのは、店に行くことで、コーヒーではなかったんですね。聞いた話では、何を断ったのかが、わかりませんでした。 # speaker: sumi # expr: serious # bg: osaka_table # en: So what she turned down was going to the café, not the coffee. The story we were told never said what she had turned down.
}
店は今、いちばん混む時間や。持ち場を空けて、行かれへん。ここなら、係が代わってくれる。 # speaker: yae # expr: neutral # bg: osaka_table # en: The café is at its busiest right now. I can't leave my post and go. Here, someone can cover for me.
そのとき、廊下の奥で、小さなノックの音。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Just then, from the far end of the corridor, comes a small knock.
あ、遅れてる子や。戸ぉ、開けに行かな。ついてき。 # speaker: yae # expr: serious # bg: osaka_table # en: Ah, that's the one who's late. I have to go and open the door. Come along.
八重は、カップを持ったまま、足ばやに歩き出す。受付の係に鍵束を｜預《あず》けて、廊下を楽屋口へ向かう。 # speaker: narrator # expr: neutral # bg: osaka_table # en: Cup in hand, Yae leaves her keys with the reception clerk and sets off briskly down the corridor toward the stage door.
-> latch

= reason_door
コーヒーは、飲む。そう言うたやろ。行かへん、て言うたんは、店のことや。 # speaker: yae # expr: serious # bg: osaka_stage_door # en: I'll have the coffee. I said so, didn't I? What I won't do is go to the café.
えっ、そっちですか。……すみません。「断った」としか、聞いてなくて。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Oh, that's what it was? I'm sorry. All I'd heard was that she'd said no.
{lead == "ito":
    断ったのは、店に行くことの方やったんやね。コーヒーまで断ったんやない、ちゅうこと。 # speaker: ito # expr: smile # bg: osaka_stage_door # en: So what she turned down was going to the café. It wasn't the coffee she'd refused.
- else:
    断ったのは、店に行くことで、コーヒーではなかったんですね。聞いた話では、何を断ったのかが、わかりませんでした。 # speaker: sumi # expr: serious # bg: osaka_stage_door # en: So what she turned down was going to the café, not the coffee. The story we were told never said what she had turned down.
}
店は今、いちばん混む時間や。持ち場を空けて、行かれへん。ここなら、係が代わってくれる。 # speaker: yae # expr: neutral # bg: osaka_stage_door # en: The café is at its busiest right now. I can't leave my post and go. Here, someone can cover for me.
そのとき、鉄の戸の向こうで、小さなノックの音。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Just then, from the other side of the iron door, comes a small knock.
あ、遅れてる子や。戸ぉ、開けたらな。 # speaker: yae # expr: serious # bg: osaka_stage_door # en: Ah, that's the one who's late. I'd better get the door.
八重は、カップを持ったまま、戸の前に立つ。鍵を確かめて、｜留《と》め金に手をかける。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Cup in hand, Yae steps up to the door, checks the lock and puts her hand to the latch.
-> latch

= latch
｜楽屋口《がくやぐち》。細い｜路地《ろじ》に面した、｜鉄《てつ》の戸だ。外から、あわてた足音が近づいてくる。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: The stage door, an iron door that gives onto a narrow alley. Hurried footsteps approach from outside.
八重はカップのふたを取って、ひと口、ゆっくり飲む。それから、ふたの輪を、そのまま小指にくぐらせた。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Yae takes off the lid and drinks slowly. Then she slips the lid's ring straight over her little finger.
小指のふたが、戸の｜留《と》め｜金《がね》にひっかかる。戸は閉まらない。細く開いたままだ。 # speaker: narrator # expr: neutral # bg: cg_osaka_latch # en: The lid on her little finger hooks onto the door's latch. The door doesn't close. It stays open a crack.
｜衣装《いしょう》の箱を｜抱《かか》えた人が、息を切らして走りこんでくる。「すみません、遅れました！」 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: A wardrobe assistant hugging a costume box runs in out of breath. Sorry, I'm late!
ええから、はよ行き。手ぇがふさがってる子の戸は、私が持つ。 # speaker: yae # expr: smile # bg: osaka_stage_door # en: It's fine, hurry along. I'll hold the door for anyone whose hands are full.
{lead == "ito":
    小指で戸を止めよる。手がふさがっても、これなら、コーヒーも飲めるっちゃね。 # speaker: ito # expr: smile # bg: osaka_stage_door # en: She's holding the door with her little finger. Even with her hands full she can still drink her coffee that way.
- else:
    小指で戸を止めているんですね。ふたの輪が、ちょうどいい戸止めになっています。 # speaker: sumi # expr: neutral # bg: osaka_stage_door # en: She's propping the door with her little finger. The ring of the lid makes a perfect door stop.
}
六枚目のカード。道頓堀の｜芝居《しばい》と食べ物の歴史は、｜江戸時代《えどじだい》にさかのぼる。カードのすみには、小指にふたの輪をはめた手の絵がある。 # note: dotonbori # speaker: narrator # expr: neutral # bg: cg_osaka_latch # en: The sixth casebook card. Dotonbori's history of theatre and dining goes back to the Edo period. In a corner of the card is a drawing of a hand with a lid's ring on its little finger.
-> diary

= diary
戸が静かになると、八重は、小さな｜帳面《ちょうめん》を一冊、戸の横の｜棚《たな》から出す。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: When the door has quietened, Yae takes a small notebook from the shelf beside the door.
これも渡しとく。とわちゃんの｜預《あず》かりもんや。次の町で会うやろ？ # speaker: yae # expr: smile # bg: osaka_stage_door # en: I'll hand this over as well. It's Towa's, left with me for safekeeping. You'll meet her in the next town, won't you?
〖とわの道のり日記〗。古い布の表紙の、小さな帳面。ひもで、固く結んである。 # clue: とわの道のり日記 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Towa's route diary. A small notebook with an old cloth cover, tied shut with a cord in a tight knot.
中は見てへんで。「名古屋で、自分で開ける」て、とわちゃんが言うとった。 # speaker: yae # expr: neutral # bg: osaka_stage_door # en: I haven't looked inside. Towa said she'd open it herself in Nagoya.
あの子は、道を歩いた長さより、どれだけ疲れたかで、日記を書くんや。変わった日記やで。 # speaker: yae # expr: smile # bg: osaka_stage_door # en: That girl writes her diary by how tired a road made her, not by how long it was. A strange sort of diary.
お預かりします。箱の中の、書類の袋のとなりに入れておきます。 # speaker: riku # expr: neutral # bg: osaka_stage_door # en: We'll look after it. I'll put it in the case beside the bag of papers.
カップが空になると、八重は、ふたの輪をそっと指からはずす。もう、戸は誰かが開けてくれる。 # speaker: narrator # expr: neutral # bg: osaka_stage_door # en: Once the cup is empty, Yae eases the lid's ring off her finger. Somebody else will be holding the door by now.
-> postcard

= postcard
劇場を出ると、細い道に、川の風が入ってくる。澄の電話が鳴る。奈保からの知らせだ。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: Outside the theatre the river wind comes down the narrow lane. Sumi's phone buzzes. A message from Naho.
雨の中で迎えの車を待って、靴下までぬれたよ。今はもう乾いたよ。 # speaker: naho # expr: smile # bg: osaka_dotonbori_night # en: I waited in the rain for the car to come, and even my socks got wet. They've dried by now.
写真が一枚ついている。｜保温箱《ほおんばこ》の上に、靴下が一足、ならべて干してある。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: A photo is attached. A pair of socks lies spread out to dry on top of the insulated box.
写真のすみに、車の人が置いていった｜受け取り票《うけとりひょう》が写っている。「今回　五件」と書いてある。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: In the corner of the photo is the pickup slip the driver left behind. It reads five for this run.
{lead == "ito":
    母さん、箱を持って、外で待っとったんやね。注文は六杯のはずやけど、五件……。 # speaker: ito # expr: serious # bg: osaka_dotonbori_night # en: Mum waited outside holding the box. We ordered six cups, though, and it says five.
- else:
    母さんは、｜集荷《しゅうか》の時間に、箱を持って外にいたんですね。注文は六杯なのに、五件です。 # speaker: sumi # expr: serious # bg: osaka_dotonbori_night # en: Mum was outside with the box at pickup time. We ordered six cups, yet the slip says five.
}
六つ目は、取りに来なかった、ということですか。……雨の中、待っていたのに。 # speaker: sumi # expr: neutral # bg: osaka_dotonbori_night # en: So the sixth wasn't collected. And she'd been waiting out there in the rain.
陸は、写真を見たまま、何も言わない。川の方に目をそらして、ゆっくり息をついた。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: Riku keeps looking at the photo and says nothing. He turns his eyes toward the river and lets out a slow breath.
もう一通、短い知らせが届く。律からだ。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: Another short message arrives, this one from Ritsu.
木曜の朝番、まだ空いていますか。それと、あの袋は、しまっただけです。中のことは、机の記録を見てください。 # speaker: ritsu # expr: serious # bg: osaka_dotonbori_night # en: Is the Thursday morning shift still open? And that sleeve, I only put it away. For what's inside, please look at the desk records.
澄が、二通の知らせを、画面にそっと並べて見る。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: Sumi lays the two messages side by side on her screen and looks.
{lead == "ito":
    木曜、ね。……みんなが木曜に来たがっとるごと聞こえるね。 # speaker: ito # expr: neutral # bg: osaka_dotonbori_night # en: Thursday, hm. It sounds as if everyone wants to come on Thursday.
- else:
    木曜は、みんなが気にしているようですね。今日は、まだ書くだけにしておきます。 # speaker: sumi # expr: neutral # bg: osaka_dotonbori_night # en: Everyone seems to care about Thursday. For today I'll just write it down.
}
-> chapter_end

= chapter_end
夜の道頓堀で、旅の箱が小さく鳴る。スプーン巻きの四本が、重なったまま音を立てる。 # speaker: narrator # expr: neutral # bg: osaka_dotonbori_night # en: In Dotonbori at night the travelling case gives a small chime. The four spoons in the roll ring while they lie nested together.
次は名古屋やね。とわさんに、この日記を返さんと。 # speaker: ito # expr: neutral # bg: osaka_dotonbori_night # en: Next is Nagoya. We have to give this diary back to Towa.
{lead == "ito":
    新幹線で、名古屋まで。お弁当は、私が選ぶけ、澄は｜座席《ざせき》を見とってね。 # speaker: ito # expr: smile # bg: osaka_dotonbori_night # en: It's the bullet train to Nagoya. I'll choose the lunch boxes, so Sumi, you look after the seats.
- else:
    名古屋で、とわさんに会います。日記は、私から渡しますね。 # speaker: sumi # expr: smile # bg: osaka_dotonbori_night # en: We'll meet Towa in Nagoya. I'll be the one to hand her the diary.
}
-> END

=== function check_link(a, b) ===
// The board can record a finding only after the round is accepted. It gives no partial verdict during the move.
~ return round_ok && (((a == "飲む" && b == "八重の招待状") || (a == "八重の招待状" && b == "飲む")) || ((a == "行かへん" && b == "ランタンの店") || (a == "ランタンの店" && b == "行かへん")))
