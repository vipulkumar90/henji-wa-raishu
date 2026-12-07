LIST clues = なおして, 修理に出しました, 振替の控え, 原票の日付, 木曜の希望票, 八重の招待状
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_hook = false
VAR saw_margin = false
VAR saw_panel = false
VAR jobstate = ""
VAR precedent = ""
VAR dest = ""
VAR queued = false
VAR saw_stub = false
VAR saw_orig = false
VAR saw_seal = false
VAR saw_request = false
VAR deferral_found = false
-> v1_hakata

=== v1_hakata ===
-> arrive

= arrive
｜櫛田神社《くしだじんじゃ》の横の道を曲がると、小さな建物の二階に｜灯《あか》りがついている。ここが佳代の貸しデザート室だ。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: Round the corner by Kushida Shrine, a light is on upstairs in a small building. This is Kayo's dessert room, which she lends out.
｜階段《かいだん》の上に、髪を高く結んだ女の人が立っている。平たいケーキサーバーを、ぴたりと｜水平《すいへい》に持っている。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: At the top of the stairs stands a woman with her hair in a high knot. She holds a flat cake server perfectly level.
ようこそ、旅の人たち。佳代ばい。足もと、気ぃつけんしゃい。階段、雨でぬれとるけん。 # speaker: kayo # expr: smile # bg: hakata_shrine # en: Welcome, travellers. I'm Kayo. Mind your step now, the stairs are wet from the rain.
{lead == "ito":
    お邪魔します。……あ、バターのいい匂い。うちの朝の台所と、ちょっと似とるね。 # speaker: ito # expr: smile # bg: hakata_shrine # en: Excuse us. Oh, that's a lovely smell of butter. It's a bit like our own kitchen in the morning, this.
- else:
    お世話になります。台所を見せていただけますか。どこに何があるか、先に覚えたいので。 # speaker: sumi # expr: neutral # bg: hakata_shrine # en: Thank you for having us. Might I see the kitchen? I'd like to learn where everything lives before I touch anything.
}
旅の途中と？　三杯目は、うちの番たい。デザートの前に、台所ば整えんといけんと。 # speaker: kayo # expr: neutral # bg: hakata_shrine # en: You're in the middle of your trip, are you? The third cup is my turn. The kitchen has to be in order before the desserts go out.
箱は僕が運びます。書類の袋は、佳代さんのレシピ入れに、お預けしてもいいですか。 # speaker: riku # expr: neutral # bg: hakata_shrine # en: I'll carry the case. May I leave the bag of papers in your recipe pocket, Kayo?
よかよか。壁のポケットたい。ぬれんごと、奥まで入れとき。 # speaker: kayo # expr: smile # bg: hakata_shrine # en: Of course. It's the pocket on the wall. Push it right to the back so it stays dry.
書類の袋が、壁の細長いポケットにすべりこむ。紙の角が三つ、口から顔を出している。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: The bag of papers slides into the long pocket on the wall. Three paper corners poke out of its mouth.
手すりのかげで、まめが砂糖つぼからのぞく。段の数を、指で一つずつ数えている。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: In the shadow of the banister Mame peers out of the sugar bowl, counting the steps one by one on a finger.
十四段です。降りる時、箱を持っていたら、足もとを見てくださいね。 # speaker: riku # expr: neutral # bg: hakata_shrine # en: Fourteen steps. When we carry the case down, do watch your feet.
-> room

= room
部屋の奥が台所だ。壁にそって細いレールがあり、小さな｜運《はこ》び｜台《だい》が窓口までつながっている。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The kitchen is at the back. A thin rail runs along the wall, and a small cart connects it to the serving hatch.
これがうちの運び台。ベルを鳴らすと、一番上の札から順に走るとよ。 # speaker: kayo # expr: neutral # bg: hakata_dessert # en: This is my trolley. Ring the bell and it works through the cards in order, the top one first.
札を差す場所は二つ。「これから」の側と、「済み」の側。済みの札は、もう終わった仕事ばい。 # speaker: kayo # expr: neutral # bg: hakata_dessert # en: There are two slots for the cards. One side is for jobs still to be done, the other for jobs already finished.
台の上に、大きな布がかかっている。下には、洗ったカップも、修理を待つ物も、いっしょに置いてある。上からでは、どれがどれかわからない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: A large cloth is spread over the trolley. Underneath, clean cups sit together with other jobs waiting their turn. From above you can't tell which is which.
布はそのままにしとって。めくると湯気が入って、台が動かんごとなる。下のカップも、さわらんでね。 # speaker: kayo # expr: serious # bg: hakata_dessert # en: Leave the cloth as it is. If it's lifted the steam gets in and the trolley stops running. And don't touch the cup underneath.
布のすき間から、小さな札のひもが下がっている。「佳代」の二文字。三杯目の受取人の印だ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: A string from a small tag dangles through a gap in the cloth. It bears two characters, Kayo. The mark of the third cup's recipient.
三杯目の｜宛名《あてな》は、佳代さん。帳面のとおりですね。カップは、佳代さんの前でお渡しします。 # speaker: riku # expr: neutral # bg: hakata_dessert # en: Third cup, addressed to Kayo. Exactly as the book says. We hand the cup over right in front of her.
昔は、この台ば自分で押して走りよったと。足がしびれて、レールをつけたとよ。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: I used to push this thing along myself. My legs went numb, so I had the rail put in.
窓口の向こうに、まだ空の皿が三つ。ケーキは｜窯《かま》の中で、ゆっくりふくらんでいる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Beyond the hatch stand three empty plates. In the oven the cake is slowly rising.
窯の時間は、あとどれくらいですか。 # speaker: riku # expr: neutral # bg: hakata_dessert # en: How long has the oven got left?
二十分ばい。それまでに、台所ば片づけたかと。……ごめんね、いそがせて。 # speaker: kayo # expr: neutral # bg: hakata_dessert # en: Twenty minutes. I want the kitchen tidy by then. Sorry to rush you.
まめが砂糖つぼから出て、ひもの先を一度だけはじく。ひもが細くゆれる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Mame climbs out of the sugar bowl and flicks the end of the string once. It swings gently.
頼みたいことは、札に書いたけん。うちの台所の言葉で、読んでね。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: What I need is written on the cards. Read it the way we talk in my kitchen.
{lead == "ito":
    うちの台所の言葉、ね。わかった。ちゃんと読んでから決めるけね。 # speaker: ito # expr: neutral # bg: hakata_dessert # en: Your kitchen's way of talking, right. Understood. I'll read it all properly before I decide.
- else:
    はい。決める前に、全部読みます。台は、いつでも見直していいんですよね。 # speaker: sumi # expr: neutral # bg: hakata_dessert # en: Yes. I'll read everything before I decide. We can look the trolley over again whenever we like, can't we?
}
-> exhibits

= exhibits
札と帳面を、同じ台で読む。運び台に頼む前に、三枚の紙をよく見る。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
+ [佳代の札を読む # en: Inspect]
    -> hook
+ [澄の書きこみを読む # en: Inspect]
    -> margin
+ [昨日の荷札を読む # en: Inspect]
    -> panel
+ {saw_hook && saw_margin && saw_panel} [運び台に札を差す # en: Queue job]
    -> state

= hook
運び台のわきに、佳代の字の札。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
｜先《さき》にカップを〖なおして〗。 # clue: なおして # speaker: kayo # expr: serious # bg: hakata_dessert # en: 先に = first
札のすみに、ひらがなで小さく「かよ」。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_hook = true
+ [台に戻す # en: Inspect]
    -> exhibits

= margin
帳面のはしに、急いで書いた字がある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
〖修理に出しました〗。 # clue: 修理に出しました # speaker: sumi # expr: serious # bg: hakata_dessert # en: Read the entries before sending the runner.
日付の横に、澄の名前。どのカップのことかは、書いていない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_margin = true
+ [台に戻す # en: Inspect]
    -> exhibits

= panel
箱のふたの｜荷造《にづく》り札を開く。博多で読む札だ。佳代の台所の決まりが、二行だけ書いてある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
洗ったスプーンは｜食器棚《しょっきだな》になおす。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
｜欠《か》けたスプーンは修理箱に入れる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
絵の中では、食器棚の戸も修理箱のふたも、閉じている。大きさも同じだ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_panel = true
+ [台に戻す # en: Inspect]
    -> exhibits

= state
運び台の札は、二つの側に分かれる。この仕事は、どちらの側に差す？ # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
+ [これから # en: Queue job]
    ~ jobstate = "これから"
    -> pick_example
+ [済み # en: Queue job]
    ~ jobstate = "済み"
    -> pick_example
+ [台を見直す # en: Inspect]
    -> exhibits

= pick_example
昨日の荷札から、佳代の台所の例を一行選んで、札の横にそえる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
+ [洗ったスプーンは食器棚になおす # en: Queue job]
    ~ precedent = "食器棚になおす"
    -> destination
+ [欠けたスプーンは修理箱に入れる # en: Queue job]
    ~ precedent = "修理箱に入れる"
    -> destination
+ [台を見直す # en: Inspect]
    -> exhibits

= destination
最後に、運び台の行き先の札を差す。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
+ [食器棚へ # en: Queue job]
    ~ dest = "食器棚へ"
    -> proof
+ [修理箱へ # en: Queue job]
    ~ dest = "修理箱へ"
    -> proof
+ [台を見直す # en: Inspect]
    -> exhibits

= proof
選んだ側「{jobstate}」、例「{precedent}」、行き先「{dest}」。ベルの前に、陸の言葉に答える紙を一枚、台にのせる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Send
澄さんの書きこみだと、修理には出してあるようです。ですから、もう済みでは？ # contradiction: kitchen_job # speaker: riku # expr: neutral # bg: hakata_dessert # en: Send
+ [この紙をのせて、ベルを鳴らす # en: Send # present: kitchen_job]
    -> check_queue
+ [押す前に選び直す # en: Queue job]
    -> revise
+ [台を見直す # en: Inspect]
    -> exhibits

= revise
~ jobstate = ""
~ precedent = ""
~ dest = ""
-> state

= check_queue
{jobstate == "これから" && precedent == "食器棚になおす" && dest == "食器棚へ" && submitted_clue == "なおして" && present("なおして"):
    ~ queued = true
    -> served
- else:
    ~ jobstate = ""
    ~ precedent = ""
    ~ dest = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
ベルが鳴って、運び台が走り出す。だが、すぐに止まって戻ってくる。何分かが過ぎて、窯のケーキの熱が少し逃げた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The runner can take a fresh instruction.
階段の上から、佳代が小さな取っ手を持って走ってくる。「あれ、取っ手の付けかえやなかと？」 # speaker: narrator # expr: serious # bg: hakata_dessert # en: The runner can take a fresh instruction.
どの仕事も、札は全部ひとまとめにして戻された。布は動かしていない。もう一度、頼み方から。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The runner can take a fresh instruction.
+ [台からやり直す # en: Inspect]
    -> exhibits

= served
札が「これから」の側に立つ。ベルを一回。運び台が走り出して、布の下のカップを食器棚の前でとめる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The card stands in the to-do slot. One ring of the bell and the trolley sets off, stopping in front of the cupboard with the cup still under the cloth.
そう。「なおして」は、しまっといて、ってことばい。洗ったら棚にもどす。それをうちの台所では「なおす」って言うと。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: That's it. When I say it I mean put it away. After you wash a thing and return it to its shelf, in my kitchen we call that putting it away.
私の書きこみは、別の仕事のことでした。この布の下は、見ていません。……読み違えるところでした。 # speaker: sumi # expr: neutral # bg: hakata_dessert # en: My note was about a different job. I never looked under this cloth. I very nearly misread the whole thing.
{lead == "ito":
    直す方かと思うたもんね。ふつうはそっちやけど、台所の中では台所の言葉が先やね。 # speaker: ito # expr: smile # bg: hakata_dessert # en: I took it to be the mending sort of word. That's the usual meaning, but inside a kitchen the kitchen's own word comes first.
- else:
    ふつうは直す方の言葉なので、迷いました。でも、この台所の例を見れば、わかりました。 # speaker: sumi # expr: neutral # bg: hakata_dessert # en: Usually it's the mending word, so I hesitated. But once I looked at this kitchen's own examples, it was clear.
}
食器棚が開く。修理箱は閉じたままだ。棚の中には、皿とカップがきれいに並んでいて、カップの場所が一つだけ空いている。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The cupboard opens. The repair box stays shut. Inside, plates and cups stand in tidy rows with one gap left for a cup.
布が運び台から外される。出てきたのは白いカップ。持ち手の下に、「佳代」の札。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The cloth comes off the trolley. Underneath is a white cup with a tag under its handle that reads Kayo.
佳代がいつもの手つきで持ち手をにぎる。運び台の小さな手が、カップの底からそっとはなれる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Kayo takes the handle with practised fingers. The trolley's little hand eases away from the bottom of the cup.
受け取る人が持ち手を持って、渡す側が手を放す。二つそろって、はじめて受け取りです。 # speaker: riku # expr: neutral # bg: hakata_dessert # en: Someone takes the handle, and the one giving lets go. Only with both is it a handover.
手ぇ放すとは、運び台の仕事ばい。うちの台は、ちゃんと待っとってくれたと。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: Letting go is the trolley’s job here. Mine waited for me properly.
まめが三本目のスプーンを放す。丸いぬれ跡の中心に、木の色がもどる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Mame releases the third spoon. The colour of the wood returns at the centre of the wet circle.
ほんなこつ、ちょうどよか。お皿を出す前に、カップがおさまったばい。ケーキ、切るけんね。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: Perfect, really. The cup is settled before the plates come out. Now I'll cut the cake.
ケーキサーバーが水平にすべる。一切れずつ、厚さがそろっている。クリームのはしが、ふるえて止まった。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The cake server glides level. Every slice comes out the same thickness. The edge of the cream trembles, then settles.
陸は当番表のすみに、鉛筆でそっと丸を書く。朝ごはんの丸が、四つ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: In a corner of his rota, Riku pencils in a few small circles. Four breakfast settings.
何書きようと？ # speaker: kayo # expr: neutral # bg: hakata_dessert # en: What are you writing there?
昔からの癖です。いつもの朝の分を、先に書いておくんです。……ケーキ、いただきます。 # speaker: riku # expr: embarrassed # bg: hakata_dessert # en: An old habit. I put down the usual breakfasts ahead of time. Now, I'll have some cake, thank you.
-> pocket

= pocket
ケーキのあと、レシピ入れから書類の袋を出す。机に四枚が並ぶ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
+ [半分に破れた控えを読む # en: Inspect]
    -> stub
+ [原票の日付欄を読む # en: Inspect]
    -> origin
+ [澄のノートの見出しを読む # en: Inspect]
    -> seal
+ [同じ袋の紙を読む # en: Inspect]
    -> request
+ {saw_stub && saw_orig && saw_seal} [三枚を並べる # en: Send]
    -> proof_two

= stub
〖振替の控え〗。六号・朝番の印がある。 # clue: 振替の控え # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
今回から次回へ振替。原票はそのまま。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
名前を書く欄は、空いたままだ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_stub = true
+ [机に戻す # en: Inspect]
    -> pocket

= origin
〖原票の日付〗。六号の｜原票《げんぴょう》の、外側の日付欄を写した切れ端。 # clue: 原票の日付 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
そこには、まだ「今回」と書いてある。消した跡も、破れた跡もない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_orig = true
+ [机に戻す # en: Inspect]
    -> pocket

= seal
澄のノートの写し。「六号・朝番／発言①・②」とだけ、見出しがある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
控えの角にも、原票の角にも、同じ朝番の印がある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_seal = true
+ [机に戻す # en: Inspect]
    -> pocket

= request
律の当番願いの控えが、持ってきた書類入れのすみに重なって入っていた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
〖木曜の希望票〗。「次の木曜　朝番　もう一度入りたい　律」。 # clue: 木曜の希望票 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Read the entries before sending the runner.
~ saw_request = true
+ [机に戻す # en: Inspect]
    -> pocket

= proof_two
控えと、原票と、朝番の印。三つを一列に並べて、一枚の紙を選ぶ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Send
次回って、ただの書き間違いと違うと？　原票は、今回のままやけん。 # contradiction: deferral # speaker: kayo # expr: neutral # bg: hakata_dessert # en: Send
+ [この紙を机の真ん中に置く # en: Send # present: deferral]
    -> check_deferral
+ [机を見直す # en: Inspect]
    -> pocket

= check_deferral
{submitted_clue == "振替の控え" && present("振替の控え") && saw_stub && saw_orig && saw_seal:
    ~ deferral_found = true
    -> found
- else:
    ~ submitted_clue = ""
    -> retry_two
}

= retry_two
その紙を真ん中に置くと、ほかの二枚が合わなくなった。紙を一度かたづけて、時計を見ると五分たっている。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The runner can take a fresh instruction.
佳代が、お茶を入れかえて待っている。三枚はまた、ばらばらに戻った。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The runner can take a fresh instruction.
+ [机からやり直す # en: Inspect]
    -> pocket

= found
控えの文字が、原票の「今回」と、朝番の印のあいだにぴたりと収まる。三枚が、一本の線になる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The words on the stub fit exactly between the original's date and the morning seal. The three sheets line up as one.
控えには、今回から次回へ、とはっきりあります。そして、原票はそのまま、とも。ただの書き間違いなら、わざわざ振替の控えは残りません。 # speaker: sumi # expr: serious # bg: hakata_dessert # en: The stub says outright that it moves the delivery from this run to the next. And that the original is to be left as it is. A mere slip of the pen wouldn't leave a transfer counterfoil behind.
{lead == "ito":
    原票は今回のままやけね。誰かが、わざと日を送ったんよ。しかも、ちゃんとあの朝の席で。 # speaker: ito # expr: serious # bg: hakata_dessert # en: The original still says this run. So somebody postponed it on purpose. And properly, at that morning's desk.
- else:
    朝番の印が同じなので、あの朝の受付で書かれたものです。わざと日を送った、ということです。 # speaker: sumi # expr: serious # bg: hakata_dessert # en: The morning seal is the same, so it was written at that morning's desk. Which means someone moved the date on purpose.
}
ただ、名前の欄は空いたままです。誰が書いたのかは、まだわかりません。あの机は、二人が使いましたから。 # speaker: sumi # expr: neutral # bg: hakata_dessert # en: But the name box is still blank. We don't yet know who wrote it. Two people used that desk.
僕も、あの机を使いました。誰が何を書いたのか、あとで一枚ずつ、見直しましょう。 # speaker: riku # expr: neutral # bg: hakata_dessert # en: I used that desk too. Later on we should go back over who wrote what, one sheet at a time.
律さんの希望票は、同じ袋にあっただけです。木曜に入りたい人がいる、というしるしにはなりますが、それ以上は言えません。 # speaker: sumi # expr: neutral # bg: hakata_dessert # en: Ritsu's request was only in the same bag. It shows that someone wants to work Thursday. I can't say more than that.
わざと、ねえ。……あんたたち、ずいぶん静かな旅ばしよるとね。 # speaker: kayo # expr: serious # bg: hakata_dessert # en: On purpose, hm. You lot are on a rather quiet sort of trip, aren't you?
-> invitation

= invitation
あ、そうだ。今朝、八重ちゃんから手紙の来とったと。袋の外に、はさんどったよ。 # speaker: kayo # expr: smile # bg: hakata_dessert # en: Oh, I nearly forgot. A letter came this morning from Yae. I'd tucked it outside the bag.
〖八重の招待状〗。「｜道頓堀《どうとんぼり》のランタン座まで、来てや。コーヒーは、私が自分で受け取るで。場所は、着いてから教えるわ。八重」 # clue: 八重の招待状 # speaker: yae # expr: smile # bg: hakata_dessert # en: Yae's invitation. Come to the Lantern Theatre in Dotonbori. I'll take the coffee myself. I'll tell you where when you get there.
澄は招待状を帳面のはさみに差し、日付を一行書く。糸が角をそろえて、袋の口を閉じる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Sumi slips the invitation into the book's clip and writes the date. Ito squares the corners and closes the mouth of the bag.
-> postcard

= postcard
帰りぎわ、窓の外に櫛田神社の灯が見える。佳代が、絵はがきを一枚くれる。色のついた人形の絵だ。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: As they leave, the lights of Kushida Shrine show through the window. Kayo gives them a postcard. It shows a painted doll.
博多人形は、土を焼いたあとで色ばつけると。その前に、白い下地ばぬることもあるげな。 # speaker: kayo # expr: smile # bg: hakata_shrine # en: Hakata dolls get their colour after the clay has been fired. They say a white ground can go on before the colours.
四枚目のカード。博多人形は、うわぐすりをかけずに焼いたあとで色がつけられる。色の前に、白い下地をぬることもある。 # yokai: painted_clay # speaker: narrator # expr: neutral # bg: hakata_shrine # en: The fourth casebook card. Hakata dolls are painted after unglazed firing. A white ground can come before the colouring.
五枚目は、佳代の台所の一行。「洗ったら、食器棚になおす。」カードのすみには、重なったスプーンの絵がある。 # note: naosu # speaker: narrator # expr: neutral # bg: cg_hakata_spoons # en: The fifth card is a line from Kayo's kitchen. Beside it is a drawing of spoons nested inside one another.
箱のスプーン巻きの中で、スプーンが三本、きれいに重なって入れ子になっている。 # speaker: narrator # expr: neutral # bg: cg_hakata_spoons # en: In the spoon roll in the case, three spoons now nestle neatly inside one another.
また近くに来たら、寄ってね。台所は、いつでも空けとくけん。 # speaker: kayo # expr: smile # bg: hakata_shrine # en: Come by again when you’re nearby. I’ll always keep the kitchen free for you.
階段をおりる。手すりを、まめが最後にもう一度たたいた。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: Going down the stairs, Mame taps the banister one last time.
澄の電話が鳴る。奈保からの短い知らせだ。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: Sumi's phone buzzes. A short message from Naho.
今日は雨。干したばかりの布巾をまた取り込んだよ。 # speaker: naho # expr: smile # bg: hakata_shrine # en: It rained today. I took in the dishcloths I'd only just hung out, all over again.
{lead == "ito":
    母さんらしいね。｜布巾《ふきん》は私が帰ってからアイロンするけ、そのまま置いとって。 # speaker: ito # expr: smile # bg: hakata_shrine # en: That's Mum all over. I'll iron the cloths when I'm home, so just leave them be.
- else:
    ｜布巾《ふきん》なら、私が帰ったらもう一度しぼります。……母さん、また忙しそう。 # speaker: sumi # expr: smile # bg: hakata_shrine # en: I'll wring them out again when I'm back. Mum sounds busy again.
}
-> chapter_end

= chapter_end
夜の道で、旅の箱が小さく鳴る。スプーン巻きの中の三本が、重なったまま音を立てる。 # speaker: narrator # expr: neutral # bg: hakata_shrine # en: On the night road the travelling case gives a small chime. Inside the spoon roll the three spoons ring while they lie nested together.
次は大阪。八重ちゃんの劇場ね。……ケーキのお礼、ちゃんと書いとかんと。 # speaker: ito # expr: neutral # bg: hakata_shrine # en: Next stop is Osaka. Yae's theatre. I'd better write a proper thank-you for the cake.
{lead == "ito":
    澄、新幹線の中で書くけ、鉛筆を貸してね。字は私のでいいやろ？ # speaker: ito # expr: smile # bg: hakata_shrine # en: Sumi, lend me a pencil on the bullet train and I'll write it then. My handwriting will do, won't it?
- else:
    姉さん、お礼の手紙は私が書くね。今日の台所の言葉は、全部覚えているから。 # speaker: sumi # expr: smile # bg: hakata_shrine # en: Sis, I'll write the thank-you letter. I remember all of today's kitchen words.
}
-> END

=== function check_link(a, b) ===
// The board can record a finding only after the queue is accepted or the deferral is found. It gives no partial verdict during the move.
~ return (queued && ((a == "なおして" && b == "佳代の荷造り札") || (a == "佳代の荷造り札" && b == "なおして"))) || (deferral_found && ((a == "振替の控え" && (b == "原票の日付" || b == "六号の見出し")) || (b == "振替の控え" && (a == "原票の日付" || a == "六号の見出し"))))
