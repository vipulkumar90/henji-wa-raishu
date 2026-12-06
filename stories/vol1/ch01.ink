LIST clues = あげた, もらった, 積荷伝票, 豆の控え, 豆の渡し先, 訂正用紙の見本, 六号の見出し
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_ito = false
VAR saw_riku = false
VAR saw_ticket = false
VAR argument = ""
VAR direction = ""
VAR stamped = false
-> v1_hibikino

=== v1_hibikino ===
砂糖つぼからぬれた手が出て、奈保が拭いている｜受け皿《うけざら》をつかむ。奈保が引く。手も引く。 # speaker: narrator # expr: neutral # bg: cafe_day # en: A wet hand comes out of the sugar bowl and catches the saucer Naho is drying. She pulls. The hand pulls back.
* [糸「貸して。いつもの畳み方でいい？」 # en: Ito · Let me. Fold it the usual way?]
    ~ lead = "ito"
    -> ito_towel
* [澄「私が拭く。これ、どこに掛けるの？」 # en: Sumi · I’ll dry it. Where does this go?]
    ~ lead = "sumi"
    -> sumi_towel

= ito_towel
貸して。いつもの｜畳《たた》み方でいい？　……あ、つぼのふちまで握っとる。 # speaker: ito # expr: neutral # bg: cafe_day # en: Let me. Fold it the usual way? Oh, look at that. Whatever’s in there has got the rim of the sugar bowl in its fist too.
糸は片手で布を四つに畳む。親指の下だけ厚くなる。朝の仕事をやめてからも、そこだけは手が覚えている。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Ito folds the cloth in quarters with one hand. It makes a thick pad just under her thumb. Her hand still remembers this part of the breakfast shift.
お皿はいいよ。手を拭いてやって。砂糖の中じゃ、いつまでもべたべたでしょう。 # speaker: naho # expr: neutral # bg: cafe_day # en: Leave the saucer a minute. Dry its hand for it, would you? Imagine trying to get yourself clean with nothing but sugar all around you.
客の手から先かね。はいはい。母さんも手を出して。二人とも、いっぺんにいくよ。 # speaker: ito # expr: smile # bg: cafe_day # en: Customers' hands first, is it? All right. Yours too, Mum. Both of you keep still and I'll do the two of you together.
布の上で、母の親指と小さな親指が並ぶ。二つとも同じ方に曲がっていて、糸は少し笑う。 # speaker: narrator # expr: neutral # bg: cafe_day # en: On the towel, her mother’s thumb and a tiny thumb lie side by side. Both of them bend the same way. That gets a laugh out of her.
-> rescue

= sumi_towel
私が拭く。これ、どこに掛けるの？　お皿の布と、手の布、同じ色だよ。 # speaker: sumi # expr: neutral # bg: cafe_day # en: I’ll dry it. Where does this go? The cloth for plates is exactly the same colour as the one for hands.
角をさわってごらん。手の方には結び目がある。暗い朝でもわかるようにね。 # speaker: naho # expr: neutral # bg: cafe_day # en: Run your finger along the corner. The one for hands has a knot. You need to be able to tell in the dark on winter mornings.
澄は結び目を見つけ、小さい手の下に布を開く。砂糖が三つぶ落ちるのを待って、指を一本ずつ包む。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Sumi finds the knot and spreads the cloth under the small hand. Three grains of sugar fall off. She wraps each finger in turn.
お客様、痛かったら……あ、もう一本あった。ごめんね、その指も。 # speaker: sumi # expr: smile # bg: cafe_day # en: If it hurts, please just say… Oh. There's one more finger in there. Sorry, little finger. You'll have your turn too.
糸が流しの横のくぎを指す。澄は今度は聞かずにそこへ布を掛ける。小指の形に砂糖が残っている。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Ito points to the nail beside the sink. Sumi hangs the cloth there without having to ask again. A little finger of sugar clings to it.
-> rescue

= rescue
ぬれた指が一本ずつ開く。皿が奈保の手に残る。最後の一本が砂糖つぼのふちをたたく。 # speaker: narrator # expr: neutral # bg: cafe_day # en: One wet finger opens, then another. The saucer settles in Naho’s hand. The last finger taps once on the rim of the sugar bowl.
帳面！　下の角だけ持ってください。上を持つと、ぬれたページが落ちます。 # speaker: riku # expr: surprised # bg: cafe_day # en: The claim book! Catch it by the bottom corners, please. If you lift it by the top, the wet pages will fall straight out.
台にこぼれた水が、帳面の下まで来ている。乾いたまな板を下に入れると、水だけが流しへ落ちた。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Water from the counter has reached the book. A dry chopping board slips under it. What runs off the board into the sink is only water.
{lead == "ito":
    帳面ごと上げるよ。澄、そっちで受けて。端が板から出んようにね。 # speaker: ito # expr: neutral # bg: cafe_day # en: Up it comes, book and all. Sumi, take that end. Keep the whole thing on the board, right out to the edges.
- else:
    姉さん、板をお願いします。紙は私が押さえます。……大丈夫、字は流れていません。 # speaker: sumi # expr: neutral # bg: cafe_day # en: Could you lift the board, Sis? I'll keep the pages flat. They're all right. The water hasn't taken any of the writing.
}
｜今週《こんしゅう》の欄には丸が五つ。陸が腰の布を開くと、スプーンの跡が六つ、水で濃くなっていた。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Five calls are circled in this week's column. Riku unrolls the cloth at his hip. Six round spoon marks stand out dark with water.
「六枚の受け皿」で出かけるのは、これが最後よ。一枚足りなくても、余っても、そのまま箱は閉められないね。 # speaker: naho # expr: neutral # bg: cafe_day # en: This is the last trip we'll make as Six Saucers. We can't exactly close up the case with a saucer missing. Or with one left over.
予定をずらした分は、木曜の朝にここで出します。旅が終わっても、その朝だけは台所を開ける決まりです。 # speaker: riku # expr: neutral # bg: cafe_day # en: Any delivery still on the books gets a make-up breakfast here on Thursday. Even after the tour is over we open the kitchen for that one morning.
五つと六つ。両方、このまま書いておきます。一つ消して数を合わせるのは、後でもできますから。 # speaker: sumi # expr: serious # bg: cafe_day # en: Five and six. I'll put down both numbers just as we found them. There'll be time enough later to cross one out if it doesn't belong.
先に帳面を乾かそ。ぬれたまんま小倉まで持っていったら、丸が全部お月さんになるよ。 # speaker: ito # expr: neutral # bg: cafe_day # en: Let's get the book dry. Carry it all the way to Kokura like this and those little circles will have spread till they're as big as moons.
-> carbon

= carbon
豆の係の律は、もう雨具を着ていた。「あ」と書いた包みをひざに置き、折ったままの控えに鉛筆を強く当てる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Ritsu, who looks after the beans, already has his rain hood on. He rests the bundle marked A on his knee and presses his pencil hard against its folded carbon.
紙の下に箱の金具がある。紙が破れそうだ。律は手を止めた。茶色いしずくが、折り目に向かって走る。 # speaker: narrator # expr: neutral # bg: cafe_day # en: There's a metal catch under the paper. The point very nearly goes through. Ritsu stops writing. A brown drop runs towards the fold.
開いたら中の字が反対の面につくよ。パン屋さんの白い紙、まだ一枚あるでしょう。 # speaker: naho # expr: neutral # bg: cafe_day # en: If we open it now the writing will come off on the facing page. Didn't the baker leave us one last sheet of that plain white wrapping paper?
+ [折り目を開かずに水を吸い取る # en: Blot the fold while it’s still closed.]
    -> blot

= blot
{lead == "ito":
    金具を外すよ。下に手のひらを入れたけ、もう大丈夫。陸さん、押さんで、端を持っとって。 # speaker: ito # expr: neutral # bg: cafe_day # en: I'll undo the catch. My hand's underneath now. You're all right. Riku, just hold the edge of the sheet. Don't press down on it.
- else:
    ひざを少しお借りします。白い紙は二枚に切りましょう。一枚は下、もう一枚は上から、そっと。 # speaker: sumi # expr: neutral # bg: cafe_day # en: May I use your knee as a table for a moment? I'll cut the white sheet in two. One piece underneath, the other very gently on top.
}
上の紙をそっと取る。茶色の線はついたが、字はついていない。鉛筆で押した「あ」のへこみが指にわかる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The top sheet comes away with a brown line on it and no writing. Under a fingertip the dent from the pencil still makes the shape of an A.
〖豆の控え〗を新しい紙ではさむ。折り目は閉じたまま。律が包みを持ち上げるまで、その手を下から支える。 # clue: 豆の控え # speaker: narrator # expr: neutral # bg: cafe_day # en: The folded bean carbon goes between clean sheets. The fold stays shut. A hand supports Ritsu's from below until he can lift the bundle away.
あの控え、一枚。開かずに受け取りました。小倉で開く人が、同じ一枚だと確かめられるように、端のへこみも書きます。 # speaker: riku # expr: neutral # bg: cafe_day # en: One folded copy from lot A, received unopened. I'll record that little dent in the edge. Whoever opens it in Kokura should be able to tell it's the same sheet.
陸が書いた時刻の横に、律が丸をつける。別の札は店に残す。〖豆の渡し先〗には「豆を店に渡す。受取人　奈保」。 # clue: 豆の渡し先 # speaker: narrator # expr: neutral # bg: cafe_day # en: Ritsu circles the time beside Riku's entry. A separate bean docket stays with the shop. Naho runs her finger down to her name, then files it.
この札は私の引き出し。あの控えは小倉。似た紙でも、帰る場所は別々よ。 # speaker: naho # expr: neutral # bg: cafe_day # en: This one goes in my drawer. The folded one goes to Kokura. Funny how two such similar pieces of paper can have quite different places to go home to.
-> toast

= toast
トーストが跳ねた。陸は最後の一枚を取る。片方の面が全部パンの耳だ。バターを角までぬって奈保の前にのせる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The toast pops. Riku takes the last slice, the one that's all crust on one side. He butters it right out to the corners and sets it in front of Naho.
端までぬる人は一人しかいないから、暗くても誰のトーストかわかるよ。さ、ちょっとこっちを向いて。 # speaker: naho # expr: smile # bg: cafe_day # en: There's only one person who butters the heel all the way to the edge. I'd know your toast in the dark. Here, turn your head a little.
奈保は耳を半分に割り、半分を陸の口へ向ける。陸の右手には鉛筆、左手にはぬれた紙。口しか空いていない。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Naho breaks the heel in two and steers half of it towards Riku's mouth. A pencil in his right hand, wet paper in his left. His mouth is the only bit free.
そのまま、もう少し右です。……ありがとうございます。朝ごはんの記録に、これは書かなくていいですよね。 # speaker: riku # expr: embarrassed # bg: cafe_day # en: Just like that. A little further right. Thank you. I take it this particular transaction can stay off the official breakfast record?
私のノートにも書かないよ。あ、そこにバター。母さん、先におしぼりを。 # speaker: sumi # expr: smile # bg: cafe_day # en: It can stay out of my notebook too. Oh, you've got butter there. Mum, give him the hand towel before he tries to wipe it himself.
奈保の｜眼鏡《めがね》は台の上。横にもう一つ、古い眼鏡入れがある。ふたが開いて、中から小さなコーヒー券がのぞく。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Naho's glasses lie loose on the counter. Beside them is an older glasses case, its lid open just far enough for a small coffee chit to show.
ああ、それはおばあちゃんの。朝の布を直してくれた時の券。使おうとすると用ができて、また眼鏡と一緒にしまうのよ。 # speaker: naho # expr: neutral # bg: cafe_day # en: That's your gran's, from when she mended our breakfast cloths. Every time she comes to use it something wants doing. Back it goes with her glasses.
母さんのも、まだポケットにあるやろ。洗う前は出しといてよ。またアイロンで伸ばすのは私なんやけ。 # speaker: ito # expr: neutral # bg: cafe_day # en: Yours is still in your pocket, isn't it, Mum? Take it out before the apron goes in the wash. I know who'll end up ironing it flat again.
はい、ここ。旅の支度をした分、一杯。私のにも日付はないし、今すぐ使わなくたっていいでしょう。 # speaker: naho # expr: neutral # bg: cafe_day # en: Yes, here it is. One coffee for arranging the trip. There's no date on mine either. I can choose when I feel like using it.
券を腰に戻し、奈保は六号の紙を二つに折ったまま、店の｜封筒《ふうとう》にしまう。引き出しを閉め、鍵を一度だけ回した。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Naho slips the chit back into her apron. Still folded, the sixth recipient leaf goes into the home café's service envelope. She closes the drawer and turns the key once.
帰ってきたら、ここで開けよう。道中で見るのは配達の方の写し。店の紙を動かすと、戻って確かめるものがなくなる。 # speaker: naho # expr: neutral # bg: cafe_day # en: We'll open it right here when we get home. It's the dispatch copy you need on the road. If the home papers travel too, what's left here to check them against?
-> desk

= desk
台の向こうに小さな窓がある。お盆は通るが、箱は通らない。朝番の間だけ窓の奥が配達の受付になる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: There's a hatch in the wall behind the counter. A tray fits through, the case doesn't. For the morning shift the shelf on the far side serves as the dispatch desk.
律も陸もそこで控えを扱う。今朝の仕事はもう済んでいる。台には一組だけ、「見本」と赤く書いた紙が残っている。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Both Ritsu and Riku handle carbons there. This morning's desk session is over. All that's left on the shelf is a set of sheets with SPECIMEN written across it in red.
{lead == "ito":
    母さん、これ触っていい？　昔は紙一枚やったけど、今はふたまでついとるね。 # speaker: ito # expr: neutral # bg: cafe_day # en: Mum, can I try this one? It was a single sheet when I worked here. Now it's got a little cover of its own.
- else:
    これが受付の見本ですね。私が持ちます。実際の紙を出さずに、書き方を試せるんですね。 # speaker: sumi # expr: neutral # bg: cafe_day # en: So this is the practice set for the desk. I'll hold it. This way we can try it out without having to fetch anybody's working papers.
}
〖訂正用紙の見本〗。日を変える時は、配達を引き受ける本人がここで書く。もう一人は、用紙を使うところに立ち会う。 # clue: 訂正用紙の見本 # speaker: narrator # expr: neutral # bg: cafe_day # en: A practice correction sheet. To transfer a delivery, the person undertaking it must write the change here in person. The other man witnesses the use of the sheet.
こっち側からは、手が入ったところまでは見えますね。ふたの下の字は、背伸びしても見えません。 # speaker: sumi # expr: neutral # bg: cafe_day # en: From this side you can see a hand go in under the cover. Even up on tiptoe you can't see what that hand writes.
見本に鉛筆で小さな丸を書く。ふたを上げて控えを切り取ると、二枚目にも丸が一つ。切った紙は元に戻せない。 # speaker: narrator # expr: neutral # bg: cafe_day # en: A pencil draws a small circle on the practice sheet. Lift the cover and tear off the counterfoil, and the second sheet has a circle too. The torn edge won't reattach.
一回に一組。見本は何度見てもいいけど、本物は一度きりよ。見ていた人が代わりに書くこともできないの。 # speaker: naho # expr: neutral # bg: cafe_day # en: One set each time. You can look at the specimen as often as you like, but a real sheet only gets one use. The witness can't do the writing for you.
-> hatch

= hatch
水がこぼれる前の、同じ朝。窓には白い布が下がっていた。向こうの二人の姿は、こちらの席からは見えなかった。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Earlier that same morning, before the spill, a white screen hung over the hatch. Neither of the two people on the far side could be seen from the seats out front.
澄は窓のこちらに座り、聞こえた二人の言葉を、一枚しかない元の紙に書いた。書き終えた行を手で隠して次の行へ移った。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Sumi sat on this side and wrote down the two parts she heard on the single original sheet. Her hand covered the first line as she moved to the next.
六号・朝番／発言①・②。 # speaker: sumi # expr: neutral # bg: cafe_day # en: Number six, morning shift. Statements one and two.
澄は字を内側に折って、東京行きの書類にはさんだ。朝番の印は表に残る。手元には〖六号の見出し〗だけを書き写した。 # clue: 六号の見出し # speaker: narrator # expr: neutral # bg: cafe_day # en: Sumi folded the writing inwards and tucked the sheet into the papers for Tokyo. The session seal stayed visible. In her notebook she copied only the heading.
名前を書くのは別の出席票だった。こちらにも六号と同じ朝番の印。澄はその票を別の袋に入れ、口を閉じた。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The names went on a separate attendance strip, with the same dispatch number and morning seal. Sumi slipped the strip into its own sleeve and closed it.
今、窓にはもう布がない。陸が来週の白い当番表を二つ折りにして、胸のポケットにすべりこませる。枠の中はまだ空っぽだ。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Back at the hatch now, the screen has been taken down. Riku folds next week's blank rota in half and slips it into his breast pocket. Every square is still empty.
木曜は、空けておきましょうか。朝だけでいいんです。椅子も、出すなら前の晩のうちに出せますから。 # speaker: riku # expr: neutral # bg: cafe_day # en: Would you like me to keep Thursday free? Only the morning. If the chairs need putting out, I can set them out the night before.
その日にいる人に聞いてからね。陸さんの椅子だって、お客さんに全部使わせなくていいんだから。 # speaker: naho # expr: neutral # bg: cafe_day # en: Ask the people who'll be here when the day comes. You're allowed to keep a chair for yourself, you know, even when we have guests.
陸は自分の椅子の背を一度なでる。ポケットの白い角が少し出ている。押しこんで、空のパン皿を重ねた。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Riku runs a hand over the back of his chair. A white corner still sticks out of his pocket. He tucks it in and stacks the empty toast plates.
-> counter

= counter
さて、一杯目から。朝、水がこぼれる直前に、糸と私、カップを二つやりとりしたね。記録の矢印はまだ空いてる。 # speaker: naho # expr: neutral # bg: cafe_day # en: Let's take the first cup first. Ito and I exchanged two cups just before the spill this morning. The space for the service arrow is still blank.
僕はあそこでパンを切っていました。包丁を置いたところまで覚えていますよ。今のうちに書きましょうか。 # speaker: riku # expr: serious # bg: cafe_day # en: I was slicing bread over there. I remember putting the knife down to look. Shall I write my account now while it’s fresh?
ちょっと待って。陸さんと私、思い出しとるカップが違うみたい。紙は二枚にしよ。 # speaker: ito # expr: serious # bg: cafe_day # en: Hang on. Riku, I think we’ve got different cups in mind. Let’s have a sheet of paper each.
窓にいた私には、ここは見えません。二人の言葉と、台に載せた時の｜伝票《でんぴょう》を、同じ所に並べますね。 # speaker: sumi # expr: neutral # bg: cafe_day # en: I couldn't see the counter from the hatch. I'll put both accounts in the same place as the ticket from when the cups were loaded.
{lead == "ito":
    判は私が持つよ。澄、私の言ったことも陸さんのと同じ大きさで書いといて。後から読み直したいけ。 # speaker: ito # expr: neutral # bg: cafe_day # en: I'll take the stamp. Sumi, write my words the same size as Riku's, will you? I want to be able to read them both back afterwards.
- else:
    判は私が持ちます。見ていなくても、記録を読んで考えることはできますから。二人とも、少し待ってください。 # speaker: sumi # expr: neutral # bg: cafe_day # en: I'll take the stamp. I can still read what we've got and work from that, even if I didn't see the cups myself. Give me a minute, both of you.
}
-> exhibits
= exhibits
二人の話と伝票を、同じ台で読む。言葉を一つ選び、判の矢印を決める。最後に、確かめた紙に判を押す。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Read both accounts before turning the stamp.
+ [糸の話を読む # en: Inspect]
    -> ito_account
+ [陸の話を読む # en: Inspect]
    -> riku_account
+ [積荷伝票を読む # en: Inspect]
    -> ticket
+ {saw_ito && saw_riku && saw_ticket} [言葉と矢印を選ぶ # en: Turn stamp]
    -> verbs

= ito_account
~ saw_ito = true
白い方は私が〖もらった〗よ。朝の一杯は白。そこは陸さんと違う。 # clue: もらった # speaker: ito # expr: serious # bg: cafe_day # en: Read both accounts before turning the stamp.
+ [台に戻す # en: Inspect]
    -> exhibits

= riku_account
~ saw_riku = true
紺の方は糸さんが〖あげた〗んです。中はコーヒーでした。あれを朝の一杯として書いてください。 # clue: あげた # speaker: riku # expr: serious # bg: cafe_day # en: Read both accounts before turning the stamp.
+ [台に戻す # en: Inspect]
    -> exhibits

= ticket
~ saw_ticket = true
〖積荷伝票〗。白　コーヒー入り／紺　空。別の欄に「｜注文主《ちゅうもんぬし》　奈保」。 # clue: 積荷伝票 # speaker: sumi # expr: neutral # bg: cafe_day # en: 伝票 = ticket
+ [台に戻す # en: Inspect]
    -> exhibits

= verbs
コーヒーの入った方について、どの言葉を使う？ # speaker: narrator # expr: neutral # bg: cafe_day # en: Read both accounts before turning the stamp.
+ [紺　あげた # en: Turn stamp]
    ~ argument = "あげた"
    -> arrows
+ [白　もらった # en: Turn stamp]
    ~ argument = "もらった"
    -> arrows
+ [台を見直す # en: Inspect]
    -> exhibits

= arrows
朝の一杯の向きに判を回す。まだ紙には押さない。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Turn stamp
+ [奈保→糸 # en: Turn stamp]
    ~ direction = "奈保→糸"
    -> proof
+ [糸→奈保 # en: Turn stamp]
    ~ direction = "糸→奈保"
    -> proof

= proof
選んだ言葉「{argument}」、判「{direction}」。話を確かめる紙を一枚、判の下へ。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Stamp
紺の方にコーヒーが入っていました。 # contradiction: morning_cup # speaker: riku # expr: serious # bg: cafe_day # en: Stamp
+ [この紙に押す # en: Stamp # present: morning_cup]
    -> check_stamp
+ [押す前に選び直す # en: Turn stamp]
    -> revise
+ [台を見直す # en: Inspect]
    -> exhibits

= revise
~ argument = ""
~ direction = ""
-> verbs

= check_stamp
{argument == "もらった" && direction == "奈保→糸" && submitted_clue == "積荷伝票" && present("積荷伝票"):
    ~ stamped = true
    -> accepted
- else:
    ~ argument = ""
    ~ direction = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
試し紙を裏返す。インクのついた手を拭く間に、トーストのバターがすっかり溶けた。言葉も矢印も、もう一度。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Set the stamp again when you’re ready.
+ [台からやり直す # en: Inspect]
    -> exhibits

= accepted
白いカップの行に、奈保から糸へ、赤い矢印が一つ。陸は紺の行に残った「空」の字を指でなぞった。 # speaker: narrator # expr: neutral # bg: cafe_day # en: A single red arrow runs from Naho to Ito on the white cup's line. Riku traces the entry left on the dark cup's line with his finger. Empty.
動いたのは確かに紺でした。中までは見えなかったのに、見たことにしてしまいました。パンを切る手まで止めて見てたんですがね。 # speaker: riku # expr: embarrassed # bg: cafe_day # en: It was definitely the dark one I saw move. I talked as if I'd seen inside it too. And there I was thinking I'd been so observant, standing there with the bread half cut.
そっちは返した空のカップ。白い方は、私が朝にもらった分。母さん、まだ一口も飲んどらんよ。 # speaker: ito # expr: smile # bg: cafe_day # en: The dark one was the empty cup I handed back. The white one's my breakfast coffee. Mum, I still haven't got a single sip of it inside me.
注文した人は、別の欄の奈保です。お金の欄はありません。そこまで一緒にして書いたら、また紙が一枚いりますよ。 # speaker: sumi # expr: neutral # bg: cafe_day # en: The separate field names Naho as the person who ordered. There isn't a payment field. If we put those two things together we'll only have to get out another sheet.
判を洗うのは後でいいよ。おいしい時に飲んでちょうだい。せっかく箱を直してくれたんだから。 # speaker: naho # expr: smile # bg: cafe_day # en: The stamp can wait to be cleaned. Please have your coffee while it's good. You earned it, sitting up mending that case for us.
-> stools

= stools
箱の持ち手には、糸が入れた青い糸が三針見える。最後の一針だけ大きい。針が通らなくて、スプーンの背で押したところだ。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Three stitches of blue thread show on the case handle. The last one is long. That's where the needle stuck and Ito had to push it through with the back of a spoon.
そこ、笑わんでよ。ふたを閉めたら見えん所にしたつもりやったのに、持って歩くたびに一番目立つんよ。 # speaker: ito # expr: neutral # bg: cafe_day # en: Don't laugh at that one. I put it where I thought it'd be hidden with the lid shut. Now every time somebody carries the case it's the first thing you see.
ちょうどいいよ。手で探せるから。……姉さん、席を替わって。私の方が足が短いから、こっちじゃ届かない。 # speaker: sumi # expr: neutral # bg: cafe_day # en: I like it there. I can find it with my fingers. Sis, swap stools with me. My legs are shorter than yours and I can't quite reach from here.
二人が丸い椅子を替わる。白いカップは台の上を、布を引くような音で糸の前まですべる。空の紺は元の場所にいる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The sisters swap stools. With a sound like cloth being drawn across wood, the white cup slips along the counter until it's opposite Ito. The empty dark cup stays put.
まめの手が砂糖つぼからのびる。湿った指が一本目のスプーンを押さえたまま、とっての方へ小指を曲げる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Mame reaches out of the sugar bowl. Wet fingers hold down the first spoon. One little finger curls towards the cup handle.
じゃ、ここからは私。姉さんが直してくれた箱で、私も働けるから。熱いから、取っ手を持ってね。 # speaker: sumi # expr: neutral # bg: cafe_day # en: My turn from here. Thanks to the case you mended I've got something I can carry to work too. It's hot, Sis. Take it by the handle.
{lead == "ito":
    私が出す方が早いって、今言いそうになった。……うん。ここで待っとく。澄、いい匂いがしよるよ。 # speaker: ito # expr: neutral # bg: cafe_day # en: I was just about to say it'd be quicker if I served it myself. All right. I'll sit here and wait. Sumi, that really does smell good.
- else:
    手が震えてる。母さん、布はそこに置いといて。こぼしたら私が拭くから、今は、私にやらせて。 # speaker: sumi # expr: neutral # bg: cafe_day # en: My hand's shaking. Mum, leave the cloth there. If I spill it I'll wipe it up myself. For the next little bit just let me do it.
}
糸が取っ手を握る。澄の手はまだ皿の底にある。まめの指も動かない。姉妹の間で、小さな白い湯気がゆれる。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Ito takes the handle. Sumi still has a hand under the saucer. Mame's fingers stay where they are. A little white steam trembles between the sisters.
どうぞ。 # speaker: sumi # expr: smile # bg: cafe_day # en: There you are.
澄が手を離す。糸の手に一杯分の重さがかかる。まめが一本目のスプーンを放すと、丸いぬれ跡の真ん中に木の色が戻る。 # speaker: narrator # expr: neutral # bg: cafe_day # en: Sumi lets go. Ito's hand takes the full weight of the coffee. Mame releases the first spoon. The colour of the wood comes back at the centre of the wet circle.
うちでは、宛名を書いたら、その人の一杯。席が変わっても一緒よ。でも、手に取る時と、出す人が手を離す時は別々でしょう。 # speaker: naho # expr: neutral # bg: cafe_day # en: In this café, once a recipient is written down the cup is theirs. Moving seats makes no difference. But you saw how taking hold and letting go happen a moment apart.
その間は、スプーンはまだ出ないんですね。……僕が遅いんじゃありませんよ。今まで何度、取りに行って空振りしたことか。 # speaker: riku # expr: neutral # bg: cafe_day # en: And in between, there's still no spoon to put out. So it isn't just me being slow. You wouldn't believe how often I've reached down for one and come up empty.
砂糖のついた指が陸の空の手のひらをたたく。スプーンの柄をそこへ置くと、指は一本ずつつぼに戻っていく。 # speaker: narrator # expr: neutral # bg: cafe_day # en: A sugary finger pats Riku's open palm. The spoon handle settles into it. One finger after another disappears back inside the bowl.
-> postcard

= postcard
夕方、箱のふたを開けて風を通す。内側に｜高塔山《たかとうやま》の絵はがき。丘から見た赤い橋の上に、小さな白い車が三台。 # speaker: narrator # expr: neutral # bg: wakato_dusk # en: At dusk they open the case to air it. A postcard of Takatōyama is tucked inside the lid. Three tiny white cars cross a red bridge seen from the hill.
あんたたちが小さかった時、その三台を毎日数えたね。明日には一台ぐらい向こうに着くと思ったんだって。 # speaker: naho # expr: smile # bg: wakato_dusk # en: When you two were small you counted those cars every day. You thought at least one would have reached the other side by the following morning.
だって、見てない時に動く物がうちにはあるもの。橋の車だけ動きませんって、子どもにわかる？ # speaker: sumi # expr: smile # bg: wakato_dusk # en: Things in this house do move when nobody's watching. How's a child supposed to know it doesn't work for the cars on the bridge?
一枚目のカード。火野葦平の「石と釘」では、二組の河童が地面の下に閉じこめられる。山頂の｜虚空蔵菩薩《こくうぞうぼさつ》は「かっぱ地蔵」と呼ばれ、背中に釘がある。 # yokai: summit_kappa # speaker: narrator # expr: neutral # bg: wakato_dusk # en: The first casebook card. In Hino Ashihei’s story Ishi to Kugi, two bands of kappa are sealed underground. The summit statue, Kokūzō Bosatsu, is called Kappa Jizō. There is a nail in its back.
カードのすみには店で描いたまめの｜握《にぎ》りこぶし。二枚目は箱のラベル。高塔山から見える｜若戸大橋《わかとおおはし》は、洞海湾の入口で若松と戸畑を結ぶ。 # note: wakato_bridge # speaker: narrator # expr: neutral # bg: wakato_dusk # en: A clenched drawing of Mame's fist fills the card's corner. The second insert is a case label. The red Wakato Bridge, visible from Takatōyama, joins Wakamatsu and Tobata across the mouth of Dōkai Bay.
-> chapter_end

= chapter_end
夜の店で、あの控えを箱の上にのせる。上から押す物はない。小倉で取り出す手が迷わないよう、ひもを一つ、耳の形に結ぶ。 # speaker: narrator # expr: neutral # bg: cafe_night # en: In the darkened café, the folded carbon goes on top of the packed case, where nothing can press on it. A loop like a little ear marks the string for the hands that will open it in Kokura.
{lead == "ito":
    澄、明日の朝はあんたが箱を開けて。私は横を持っとく。一人でふたまで支えんでいいけね。 # speaker: ito # expr: neutral # bg: cafe_night # en: Sumi, you open the case tomorrow morning. I'll hold the side. There's no need to try to support the lid all by yourself as well.
- else:
    姉さん、明日の朝は私が箱を開けるね。もう、結び目でわかるから。暗くても大丈夫。 # speaker: sumi # expr: smile # bg: cafe_night # en: Sis, let me open the case tomorrow morning. I know it by the knot now. I'll be all right even if it's dark.
}
小倉行きの箱が、戸口で朝を待つ。中から、スプーンが一本だけ鳴った。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The case for Kokura waits by the door for morning. From inside comes the sound of one spoon, ringing all by itself.
-> END

=== function check_link(a, b) ===
// The board can record the finding after the stamp. It gives no partial verdict during the move.
~ return stamped && ((a == "積荷伝票" && b == "もらった") || (a == "もらった" && b == "積荷伝票"))
