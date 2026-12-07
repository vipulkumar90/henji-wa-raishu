LIST clues = お届けします, お届けになります, お受け取りになります, 発送控え, 陸の当番表, 六号の突き合わせ, 訂正済みの控え
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_t1 = false
VAR saw_t2 = false
VAR saw_card = false
VAR c1 = ""
VAR c2 = ""
VAR cg = ""
VAR rehearsed = false
VAR matched = false
VAR tray_who = ""
VAR rule_who = ""
VAR editor_named = false
VAR restored = false
-> v1_tokyo

=== v1_tokyo ===
-> arrive

= arrive
東京、｜合羽橋《かっぱばし》。道の両がわに、台所の道具の店が、ずらりと並んでいる。なべ、｜包丁《ほうちょう》、ざる、せいろ。 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: Tokyo, Kappabashi. Kitchen-tool shops line both sides of the street: pots, knives, strainers, steamers.
店先には、本物そっくりの食べ物の｜見本《みほん》。カレー、オムライス、パフェ。つやつやして、おいしそうだ。 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: Out front stand lifelike food models: curry, omelette rice, a parfait. They are glossy and look delicious.
ここは、台所の道具の町です。食べ物の見本も、売っているんですよ。 # speaker: riku # expr: neutral # bg: tokyo_kappabashi # en: This is the town of kitchen tools. They sell food models here too.
{lead == "ito":
    本物かと思ったけね。お腹が鳴りよるよ、まめ。 # speaker: ito # expr: smile # bg: tokyo_kappabashi # en: I thought they were real. My stomach is rumbling, Mame.
- else:
    食べられないのに、湯気まで見えそうです。 # speaker: sumi # expr: smile # bg: tokyo_kappabashi # en: You can't eat them, and yet you can almost see the steam.
}
通りの｜奥《おく》の店で、｜作業台《さぎょうだい》を貸してもらった。とわが先に送った旅の箱が、もう台の上で待っている。空のまま、ふたが開いている。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: At a shop down the street we have been lent a workbench. The travelling case Towa sent ahead is already waiting on it, empty, its lid open.
箱のとなりに、銀色のトレーが一枚。店の人が、「練習に使っていいよ」と貸してくれた。中は空っぽで、何ものっていない。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Next to the case lies a silver tray. The shop owner said we could use it for practice. It is quite empty.
僕は、帰りに、お店用のトレーを一枚買います。軽くて、手になじむのがいいな。 # speaker: riku # expr: neutral # bg: tokyo_workbench # en: On the way back I'll buy a tray for the café. A light one that sits well in the hand would be nice.
まめが砂糖つぼから出て、トレーのふちを、指でこんこんとたたく。いい音がする。 # speaker: mame # expr: neutral # bg: tokyo_workbench # en: Mame climbs out of the sugar bowl and raps the rim of the tray with a finger. It rings nicely.
ここで、あの朝の紙を開けます。ずっと、折ったままにしていました。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Here is where I open that morning's paper. I've kept it folded all this time.
澄が、東京行きの｜書類《しょるい》から、折った紙を一枚出す。広げると、表に、六号・朝番の｜印《しるし》。その下に、短い行がいくつか。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Sumi takes a folded sheet from the papers bound for Tokyo. As she opens it, the Number Six, morning shift seal shows on the front, and under it a few short lines of writing.
声に出して読みます。声も、速さも、どの行も同じにします。どちらの人の言葉か、先に決めてしまわないために。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: I'll read it aloud. The same voice and the same speed for every line, so that I don't decide in advance whose words are whose.
ええ、そうしてください。僕も、ここで聞きます。 # speaker: riku # expr: neutral # bg: tokyo_workbench # en: Yes, please do. I'll listen here too.
{lead == "ito":
    読んだら、言葉の持ち主を決めるんやね。空のトレーで、通してやってみよう。 # speaker: ito # expr: neutral # bg: tokyo_workbench # en: Once you've read it, we decide whose words are whose. Let's run it through with the empty tray.
- else:
    読んだあと、空のトレーで、通してやってみます。順番に、一つずつです。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: After reading, I'll run it through with the empty tray, one part at a time.
}
-> exhibits

= exhibits
作業台に、読むものを並べる。まだ、どれも動かさない。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [発言①を読む # en: Inspect]
    -> tr1
+ [発言②を読む # en: Inspect]
    -> tr2
+ [お客様の札を読む # en: Inspect]
    -> card
+ [出席票を見る # en: Inspect]
    -> roster
+ {saw_t1 && saw_t2 && saw_card && !rehearsed} [空のトレーで、通して読む # en: Rehearse]
    -> rehearse
+ {rehearsed && matched} [トレーを置く # en: Place tray]
    -> tray

= tr1
澄が、紙の一行目を、声に出して読む。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
①　では、最後の一杯を〖お届けします〗ね。 # clue: お届けします # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: 一杯 = one cup
声は静か。高さも、速さも、ふつうのまま。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
~ saw_t1 = true
+ [台に戻す # en: Inspect]
    -> exhibits

= tr2
二行目も、同じ声で、同じ速さで読む。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
②　では、最後の一杯を〖お届けになります〗ね。 # clue: お届けになります # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
一行目と、ほとんど同じ文。ちがうのは、真ん中の、数文字だけ。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
~ saw_t2 = true
+ [台に戻す # en: Inspect]
    -> exhibits

= card
箱の底から、別に｜印刷《いんさつ》した｜札《ふだ》が出てくる。「お｜客様《きゃくさま》の札」。①や②のような、発言の番号は、書いていない。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
最後に、お客様が〖お受け取りになります〗。 # clue: お受け取りになります # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
どちらの人の言葉かは、この札からは、わからない。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
~ saw_card = true
+ [台に戻す # en: Inspect]
    -> exhibits

= roster
澄が、別の袋から、｜出席票《しゅっせきひょう》を出して、台に置く。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
六号・朝番／発言①　陸　発言②　律 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
書いてあるのは、発言の番号と、名前だけ。仕事の名前は、どこにもない。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [台に戻す # en: Inspect]
    -> exhibits

= rehearse
空のトレーを、台の｜真《ま》ん中に置く。①と②の｜札《ふだ》が、トレーの｜両《りょう》がわに立つ。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
言葉の｜持《も》ち｜主《ぬし》を、一つずつ｜決《き》める。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
①の言葉は、どちらの人の言葉？ # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
+ [運ぶ人の言葉 # en: Rehearse]
    ~ c1 = "運ぶ人の言葉"
    -> rehearse2
+ [立会人の言葉 # en: Rehearse]
    ~ c1 = "立会人の言葉"
    -> rehearse2
+ [台を見直す # en: Inspect]
    -> exhibits

= rehearse2
次は、②の言葉。どちらの人の言葉？ # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
+ [運ぶ人の言葉 # en: Rehearse]
    ~ c2 = "運ぶ人の言葉"
    -> rehearse3
+ [立会人の言葉 # en: Rehearse]
    ~ c2 = "立会人の言葉"
    -> rehearse3
+ [台を見直す # en: Inspect]
    -> exhibits

= rehearse3
お客様の札は、だれの動き？ # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
+ [お客様の動き # en: Rehearse]
    ~ cg = "お客様の動き"
    -> go
+ [運ぶ人の動き # en: Rehearse]
    ~ cg = "運ぶ人の動き"
    -> go
+ [台を見直す # en: Inspect]
    -> exhibits

= go
決めたのは、①「{c1}」、②「{c2}」、札「{cg}」。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
まめが、トレーのうしろに回る。空のトレーで、通して読んでみる。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Read each part aloud before assigning it.
+ [通して読む # en: Rehearse]
    -> check_rehearse
+ [決め直す # en: Inspect]
    -> revise_a

= revise_a
~ c1 = ""
~ c2 = ""
~ cg = ""
-> rehearse

= check_rehearse
{c1 == "運ぶ人の言葉" && c2 == "立会人の言葉" && cg == "お客様の動き":
    ~ rehearsed = true
    -> rehearsal_ok
- else:
    ~ c1 = ""
    ~ c2 = ""
    ~ cg = ""
    -> retry_a
}

= retry_a
①の札も、②の札も、トレーの持ち手を、つかんで、はなさない。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Put the tray down and try the whole exchange again.
お客様の札は、手を出せないまま、立っている。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Put the tray down and try the whole exchange again.
店の人が、のぞいて、笑う。「引っぱり合いかい？」時計を見ると、十分たっている。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Put the tray down and try the whole exchange again.
言葉の札は、全部、台に戻された。トレーは、空のまま。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Put the tray down and try the whole exchange again.
+ [トレーを置いて、はじめから # en: Inspect]
    -> exhibits

= rehearsal_ok
まめが、空のトレーを、すうっと押す。①の札が、トレーを両手で持って、一歩、前へ出る。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Mame nudges the empty tray forward. The first card takes it in both hands and steps forward.
②の札は、動かない。横に立って、小さく、うなずくだけ。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: The second card does not move. It stands to one side and gives a single small nod.
お客様の札の前で、トレーが止まる。お客様の手が、持ち手へ伸びる。①の札の手が、そっとはなれる。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: The tray stops in front of the guest card. The guest's hand reaches for the handle. The first card's hand lets go gently.
空のトレーは、ゆれもせずに、受け取られた。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: The empty tray is received without a wobble.
「お届けします」は、話す人が、自分でやると決める言い方です。言った人が、運びます。 # speaker: sumi # expr: neutral # bg: cg_tokyo_tray # en: "I will deliver" is how a speaker commits himself to doing the job. The person who says it carries the tray.
「お届けになります」は、ほかの人の動きを、高く言う形です。言った人は、運びません。見ていて、確かめているだけです。 # speaker: sumi # expr: neutral # bg: cg_tokyo_tray # en: "He will deliver" raises someone else's action. The person who says it does not carry. He is watching and confirming.
「お受け取りになります」も、同じ高い形。お客様の動きです。 # speaker: sumi # expr: neutral # bg: cg_tokyo_tray # en: "She will receive" is the same raised form. It is the guest's action.
{lead == "ito":
    ①が、運ぶと決めた人。②は、見とって、確かめた人。言葉の中で、ちゃんと分かれとるんやね。 # speaker: ito # expr: smile # bg: cg_tokyo_tray # en: The first is the one who decided to carry. The second watched and confirmed. So the roles really do divide inside the words.
- else:
    ①は、運ぶと決めた人。②は、見ていて確かめた人。言葉の中で、はっきり分かれていました。 # speaker: sumi # expr: smile # bg: cg_tokyo_tray # en: The first decided to carry. The second watched and confirmed. The roles divide clearly inside the words.
}
……よくできた練習ですね。 # speaker: riku # expr: neutral # bg: cg_tokyo_tray # en: ...That was a well-made rehearsal.
-> blind

= blind
澄が、紙を折り返して、首をふる。「でも、これは、言葉の形を見て決めました。形を見ずに、確かめてみます。」 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
二枚の札の、運ぶ言い方と、確かめる言い方の上に、白い紙を貼る。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
①　では、最後の一杯を＿＿ね。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
②　では、最後の一杯を＿＿ね。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
どちらも、同じように読めます。「＿＿ね」は、決める前にも、決めたあとにも、言えます。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
台のはしに、〖陸の当番表〗。木曜の｜欄《らん》に、朝ごはんの丸が、｜鉛筆《えんぴつ》で四つ。 # clue: 陸の当番表 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
受付の引き出しの前で、鍵を探していたのは、律。当番表を持っているのは、陸。名前だけでは、二人とも、疑えてしまいます。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
まめが、白い紙の前で、首をかしげる。 # speaker: mame # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [白い紙をはがす # en: Inspect]
    -> restore_forms

= restore_forms
白い紙をはがす。字が、元に戻る。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
決める言い方と、確かめる言い方。二つの形が、①と②に、帰ってきた。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
{lead == "ito":
    名前で決めたら、あぶなかったんやね。言い方で決めて、よかった。 # speaker: ito # expr: neutral # bg: tokyo_workbench # en: Deciding by name would have been risky. I'm glad we decided by the wording.
- else:
    名前ではなく、言い方で決められました。名前は、そのあとで探します。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: We could decide by wording, not by names. Names come afterwards.
}
-> match

= match
澄が、四枚の紙を、台に並べる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
六号の見出し。六号の出席票。振替の控え。それから、〖発送控え〗。 # clue: 発送控え # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
発送控えの、配達の日の欄は、「次回」。｜原票《げんぴょう》は、「今回」のままだ。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
どの紙にも、六号・朝番の印。同じ朝の、同じ机から出た、四枚。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
見出し、出席票、振替の控え、発送控え。四枚を重ねると、〖六号の突き合わせ〗が、できます。 # clue: 六号の突き合わせ # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
~ matched = true
-> tray

= tray
出席票の番号と名前を、見る。運ぶ人の前に、空のトレーを置く。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [トレーを、陸の前に置く # en: Place tray]
    ~ tray_who = "陸"
    -> rule
+ [トレーを、律の前に置く # en: Place tray]
    ~ tray_who = "律"
    -> rule
+ [台を見直す # en: Inspect]
    -> exhibits

= rule
澄が、見本の紙の写しを読む。「日を変える時は、配達を引き受ける本人が、受付で書く。もう一人は、立ち会う。」 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
では、「今回から次回へ」の振替の控えを、受付で書いたのは、どちらの人？ # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [運ぶ人が書く # en: Place tray]
    ~ rule_who = "運ぶ人が書く"
    -> proof
+ [立会人が書く # en: Place tray]
    ~ rule_who = "立会人が書く"
    -> proof
+ [トレーを置き直す # en: Place tray]
    -> revise_b

= proof
トレーは、{tray_who}の前。書いたのは、「{rule_who}」。……この判断を、一枚の紙で、みんなに見せる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
どちらの人が書いたのかは、紙には書いてありませんよ。名前の欄も、空でしたから。 # contradiction: editor # speaker: riku # expr: neutral # bg: tokyo_workbench # en: Read each part aloud before assigning it.
+ [この紙を見せる # en: Present # present: editor]
    -> check_editor
+ [トレーを置き直す # en: Place tray]
    -> revise_b
+ [台を見直す # en: Inspect]
    -> exhibits

= revise_b
~ tray_who = ""
~ rule_who = ""
-> tray

= check_editor
{tray_who == "陸" && rule_who == "運ぶ人が書く" && submitted_clue == "六号の突き合わせ" && present("六号の突き合わせ"):
    ~ editor_named = true
    -> named
- else:
    ~ tray_who = ""
    ~ rule_who = ""
    ~ submitted_clue = ""
    -> retry_b
}

= retry_b
置いたトレーが、すっと台の上をすべって、はしで止まる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Put the tray down and try the whole exchange again.
店の人が、台をふきに来る。時計を見ると、十分たっている。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Put the tray down and try the whole exchange again.
まめが、トレーの中で、あくびをした。置いた札も、書いた人の札も、台に戻される。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Put the tray down and try the whole exchange again.
+ [トレーを置いて、はじめから # en: Place tray]
    -> tray

= named
トレーが、陸の前で、ぴたりと止まる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: The tray comes to rest exactly in front of Riku.
①は、「お届けします」と言った人。出席票で、①は陸さんです。運ぶと決めたのは、陸さんです。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: The first is the one who said "I will deliver." On the attendance strip, the first is Riku. Riku is the one who undertook the delivery.
見本の紙の決まりでは、運ぶ人が、受付で自分で書きます。律さんは、立ち会う人でした。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: By the rule on the specimen sheet, the person carrying writes the change himself at the desk. Ritsu was the one standing by.
博多で見た振替の控えは、日だけを変えるためのもの。原票は、そのまま。書いたのは、運ぶ人。つまり、陸さんです。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: The transfer note we saw in Hakata was written only to move the date. The numbered original stayed as it was. The writer was the carrier, so it was Riku.
律さんの木曜の願いは、「もう一度、働きたい」という願い。書き換えとは、別のことでした。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: Ritsu's Thursday request was a wish to work another shift. That is a separate matter from rewriting a date.
{lead == "ito":
    陸さん……。朝のあの席で、ほんとに、あんたやったんね。 # speaker: ito # expr: serious # bg: tokyo_workbench # en: Riku... So it really was you, at the desk that morning.
- else:
    陸さん。私は、名前ではなく、言葉で、そう読みました。 # speaker: sumi # expr: serious # bg: tokyo_workbench # en: Riku. I read it that way from the words, not from the name.
}
陸は、何も言わない。ただ、腰のスプーン巻きを、ぎゅっとにぎっている。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Riku says nothing. He only grips the spoon roll at his hip.
-> rota_ask

= rota_ask
作業台の上は、静か。外の道から、なべを洗う音が、遠く聞こえる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: The workbench is quiet. From the street comes the faint sound of someone washing a pot.
+ [当番表を、陸に見せる # en: Show Riku his rota]
    -> rota_show
+ [「木曜のこと、聞いてもいいですか」 # en: Ask about Thursday]
    -> rota_thursday

= rota_show
当番表を、陸の方へ、そっと押す。木曜の欄の、鉛筆の丸が、四つ。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: You nudge the rota gently toward Riku. In the Thursday column, four pencilled circles.
陸は、しばらく、それを見ていた。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: For a while Riku just looks at it.
-> confess

= rota_thursday
木曜のこと、聞いてもいいですか。あの朝、「空けておきましょうか」と言ったのは、あなたでしたね。 # speaker: sumi # expr: neutral # bg: tokyo_workbench # en: May I ask about Thursday? That morning, you were the one who asked whether to keep it free.
陸は、顔を上げて、それから、目をふせた。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Riku looks up, and then lowers his eyes.
-> confess

= confess
陸は、胸のポケットから、朝ごはんの席の札を四枚出して、当番表の横に並べる。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Riku takes four breakfast place cards from his breast pocket and lays them in a row beside the rota.
しばらく見て、そのうちの三枚を、ポケットに戻した。手に残ったのは、一枚。奈保の席の札だ。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: After a while he puts three of them back into his pocket. One stays in his hand: Naho's.
木曜も、四人で食べたかったんです。 # speaker: riku # expr: embarrassed # bg: tokyo_workbench # en: I wanted us to eat together on Thursday too, all four of us.
六号の一杯が、今回の｜便《びん》に入っていれば、旅は、そこで終わる。「次回」なら、木曜の朝まで、続けられると思いました。 # speaker: riku # expr: embarrassed # bg: tokyo_workbench # en: If the sixth cup went out on this run, the tour would end there. With the next run, I thought, it could go on until Thursday morning.
中の受取人の紙は、開けていません。誰の一杯かも、見ないまま、日だけを変えました。 # speaker: riku # expr: embarrassed # bg: tokyo_workbench # en: I didn't open the recipient sheet inside. I changed only the date, without even looking at whose cup it was.
{lead == "ito":
    六号の便は、来んかったんよ。母さん、雨の中、待っとったはずやん。 # speaker: ito # expr: serious # bg: tokyo_workbench # en: The sixth pickup never came. Mum must have been out waiting in the rain.
- else:
    六号の便は、来ませんでした。母は、雨の中で待っていたはずです。 # speaker: sumi # expr: serious # bg: tokyo_workbench # en: The sixth pickup never came. My mother must have been out waiting in the rain.
}
はい。それは、僕が、直さなければいけません。 # speaker: riku # expr: neutral # bg: tokyo_workbench # en: Yes. That is for me to put right.
-> restore_date

= restore_date
陸は、発送控えを、台に出す。ペンを持つ手が、一度だけ、止まる。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Riku lays out the dispatch copy. The hand holding the pen stops, just once.
「次回」の上に、｜定規《じょうぎ》を当てて、細い線を、一本だけ引く。字は、まだ、はっきり読める。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: He lays a ruler across the word for next time and draws one thin line through it. The word is still perfectly legible.
その横に、「今回」。その下に、｜訂正《ていせい》の日付と、自分の名前。〖訂正済みの控え〗は、元の字も、直した字も、両方読める。 # clue: 訂正済みの控え # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: Beside it he writes this time, and under that the date of the correction and his own name. On the corrected copy both the old word and the new one can be read.
~ restored = true
{lead == "ito":
    消さんで、線を引くだけなんやね。あとから見ても、何を直したか、わかるけ。 # speaker: ito # expr: smile # bg: cg_tokyo_tray # en: You don't erase it, just draw a line. Even afterwards, anyone can see what was fixed.
- else:
    消さずに、線を引く。あとから見ても、何を直したか、わかります。 # speaker: sumi # expr: smile # bg: cg_tokyo_tray # en: He draws a line instead of erasing. Even afterwards, anyone can see what was corrected.
}
空のトレーの上に、直した控えを、そっとのせる。トレーの上には、それしか、ない。 # speaker: narrator # expr: neutral # bg: cg_tokyo_tray # en: He lays the corrected copy on the empty tray. There is nothing else on it.
-> call

= call
陸は、自分の電話を出す。指が、少しふるえている。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Riku takes out his own phone. His fingers tremble a little.
雨の中、待たせちゃったね。帰りは僕が箱を持つよ。木曜、一緒に朝ごはん食べない？ # speaker: riku # expr: neutral # bg: tokyo_workbench # en: Sorry I kept you waiting in the rain. On the way back I'll carry the box. How about having breakfast together on Thursday?
電話の向こうで、少しだけ、笑う声がした。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: On the other end of the line there is a small laugh.
陸は、電話を切って、ゆっくり、息をはいた。 # speaker: narrator # expr: neutral # bg: tokyo_workbench # en: Riku ends the call and lets out a long breath.
-> postcard

= postcard
店の人が、絵はがきを一枚、くれる。通りの絵。空のトレーの絵が、すみに、小さく描いてある。 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: The shop owner gives us a postcard. It shows the street, with a small drawing of an empty tray in one corner.
合羽橋は、台所の道具の店が集まる町です。食べ物の見本も、売っています。 # speaker: sumi # expr: neutral # bg: tokyo_kappabashi # en: Kappabashi is a town where kitchen-tool shops gather. They sell food models too.
八枚目のカード。合羽橋は、台所の道具を売る店が集まる町。本物そっくりの食べ物の見本も、売っている。 # note: kitchen_street # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: The eighth casebook card. Kappabashi is a town of shops selling kitchenware. They also sell realistic food models.
陸が、もう一枚、絵はがきを買って、ペンを出す。「お話を、一つ、思い出したんです。」 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: Riku buys another postcard and takes out his pen. "I've remembered a story."
｜本所《ほんじょ》に、置いてけ｜堀《ぼり》、というお話があります。つりをしていると、｜姿《すがた》の見えない声が、「置いてけ」と言う。つった魚を、置いていけ、という声です。 # speaker: riku # expr: neutral # bg: tokyo_kappabashi # en: In Honjo there is a tale called the Moat of Leave-It-Behind. While people are fishing, an unseen voice tells them to leave their catch behind.
そのお話では、魚は、消えてしまいます。僕は、自分で、一杯を置いていくところでした。 # speaker: riku # expr: neutral # bg: tokyo_kappabashi # en: In that tale the fish disappear. I was about to leave a cup behind myself.
九枚目のカード。置いてけ｜堀《ぼり》。｜本所《ほんじょ》のお話。つり人は、声に「置いてけ」と言われる。魚は、消える。 # yokai: okiteke_hori # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: The ninth casebook card. Okiteke Bori, a Honjo tale. An unseen voice tells the anglers to leave their catch behind, and their fish disappear.
まめが、絵はがきの上に、小さな丸を作る。トレーの上の、直した控えを、指でさす。 # speaker: mame # expr: neutral # bg: tokyo_kappabashi # en: Mame makes a small circle on the postcard and points at the corrected copy on the tray.
澄の電話が鳴る。奈保から、短い知らせだ。 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: Sumi's phone buzzes. A short message from Naho.
靴下はもう乾いたよ。帰ったら、トーストを半分こしよう。 # speaker: naho # expr: smile # bg: tokyo_kappabashi # en: My socks are already dry. When you're home, let's share a piece of toast.
{lead == "ito":
    母さん、靴下、ぬれとったんやね。帰ったら、パンは私が焼くけ。 # speaker: ito # expr: smile # bg: tokyo_kappabashi # en: So Mum's socks got wet. When I'm home, I'll do the toasting.
- else:
    靴下が、乾いてよかったです。帰ったら、パンは、私が焼きます。 # speaker: sumi # expr: smile # bg: tokyo_kappabashi # en: I'm glad her socks are dry. When I'm home, I'll do the toasting.
}
-> chapter_end

= chapter_end
帰り道。陸が、空の箱を、自分から持ち上げる。「帰りは、僕が持ちます。」 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: On the way home Riku lifts the empty case himself. "I'll carry it on the way back."
スプーン巻きの輪は、あと一つ。六杯目は、ひびきのの、カウンターで待っている。 # speaker: narrator # expr: neutral # bg: tokyo_kappabashi # en: One ring is left on the spoon roll. The sixth cup is waiting at the counter in Hibikino.
-> END

=== function check_link(a, b) ===
// The board records these only after the editor is named; no partial verdict during the move.
~ return editor_named && ((a == "六号の出席票" && b == "お届けします") || (a == "お届けします" && b == "六号の出席票") || (a == "振替の控え" && b == "訂正用紙の見本") || (a == "訂正用紙の見本" && b == "振替の控え") || (a == "発送控え" && b == "原票の日付") || (a == "原票の日付" && b == "発送控え") || (a == "発送控え" && b == "六号の突き合わせ") || (a == "六号の突き合わせ" && b == "発送控え"))
