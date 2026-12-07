LIST clues = お預かりしました, 買いました, 在庫表, 律に豆を二袋渡した, 売上帳, 受付の綴じ袋, 木曜の当番願い, 佳代の荷造り札
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_a = false
VAR saw_i = false
VAR saw_copy = false
VAR saw_sheet = false
VAR clip_a = ""
VAR clip_i = ""
VAR cloth_a = ""
VAR cloth_i = ""
VAR rung = false
-> v1_kokura

=== v1_kokura ===
電車を降りると、小倉の空は｜曇《くも》っていた。｜旦過市場《たんがいちば》の近くの道を、箱を持って歩く。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Kokura's sky is overcast when they step off the train. They carry the case along a street near Tanga Market.
{lead == "ito":
    箱は私が持つよ。澄は地図を見て。……この角を曲がるんやね。持ち手の青い糸が、手に当たるんよ。 # speaker: ito # expr: neutral # bg: kokura_market # en: I'll take the case. Sumi, you watch the map. So it's round this corner. That blue thread on the handle keeps catching my palm.
- else:
    地図は私が見る。姉さん、持ち手のあの長い一針、ちゃんと握ってね。……ここを曲がって、すぐのはず。 # speaker: sumi # expr: neutral # bg: kokura_market # en: I'll read the map. Sis, grip the handle right where that long stitch is. We turn here, and it should be just ahead.
}
箱の中で、スプーンがかたんと鳴る。外の空気が、まめにはめずらしいらしい。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Inside the case a spoon clinks once. The outside air must be a novelty for Mame.
屋根の下の通り道は、かごと木箱でせまい。通りかかる人が、箱の持ち手の青い糸を見ては、ちょっとだけ笑っていく。 # speaker: narrator # expr: neutral # bg: kokura_market # en: The passage under the roof is narrow with baskets and wooden crates. People passing glance at the blue thread on the handle and smile for a moment.
｜受付《うけつけ》の台は、市場の屋根の下です。｜律《りつ》さんが先に着いているはずですよ。 # speaker: riku # expr: neutral # bg: kokura_market # en: The pickup counter is under the market roof. Ritsu should have got there before us.
律さんは、その台で豆を｜扱《あつか》う係の人です。台の使い方は、僕より詳しいですよ。 # speaker: riku # expr: neutral # bg: kokura_market # en: Ritsu handles the beans at that counter. He knows how it works better than I do.
-> counter

= counter
小さな受取の台の奥に、フードをかぶった律が立っていた。曇りなのに、フードは外さない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Behind a small pickup counter stands Ritsu in his peaked hood. The sky is overcast, and still the hood stays on.
糸さん、澄さん、陸さん。お疲れさまです。｜袋《ふくろ》は、台に出してあります。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: Ito, Sumi, Riku. Thank you for coming all this way. The bags are out on the counter.
台の上に、｜束《たば》が二つ。どちらも同じ｜麻《あさ》ひもで、袋が二つずつ。｜札《ふだ》には「あ」と「い」。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Two bundles lie on the counter. Both are tied with the same hemp cord, two bags in each. The tags read A and I, in kana.
どちらも同じ｜焙煎所《ばいせんじょ》の豆で、同じ紙に包んであります。日付も同じです。違うのは、札の字だけ。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: Both hold beans from the same roaster, wrapped in the same paper, with the same date. The only difference is the letter on the tag.
{lead == "ito":
    ほんとに同じ顔しとるね。袋の口の結び方まで、そっくりやん。 # speaker: ito # expr: neutral # bg: kokura_counter # en: They really do look alike. Even the knots at the neck of the bags match.
- else:
    本当に、見分けがつきません。袋の口の結び方まで同じです。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: I really can't tell them apart. Even the knots at the neck of the bags are the same.
}
台の左右に、布が二枚。｜縁《ふち》を青い糸でかがった布には「｜巡業《じゅんぎょう》へ返す」、茶色の｜縞《しま》の布には「店に残す」の札が留めてある。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Two cloths are spread on either side of the counter. The one edged in blue thread carries a tag, and so does the brown striped one.
箱に入るのは、｜二袋《ふたふくろ》だけです。もう二袋は、この店の台に置いていくことになります。 # speaker: riku # expr: neutral # bg: kokura_counter # en: The case has room for only two bags. The other two have to be left here on the shop's counter.
{lead == "ito":
    その二つは、いつここに来たん？　律さんが受け取った時のこと、聞いてもいい？ # speaker: ito # expr: neutral # bg: kokura_counter # en: When did the two of them come in? Can I ask about the day you received them, Ritsu?
- else:
    その二つは、いつここに来たんですか。律さんが受け取った時のことを、聞いてもいいですか。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: When did the two of them come in? May I ask about the day you received them, Ritsu?
}
どちらも、前の巡業の時に僕が受け取りました。そのあとは、台の上と｜棚《たな》の上で、並んで待っていました。控えだけは、巡業に連れて出ましたけど。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: I received both of them on the previous tour. After that the bags waited side by side, on the counter and on the shelf. Only the carbons went out on tour with me.
受け取った日、僕もその場で控えを書きました。二枚とも、同じ書き方です。 # speaker: riku # expr: neutral # bg: kokura_counter # en: I wrote my own copy on the spot the day they came in. Both are written the same way.
{lead == "ito":
    二杯目の人は、律さんやね。その一杯を、どっちの二袋でいれるかっちことやね。 # speaker: ito # expr: neutral # bg: kokura_counter # en: The second cup is for you, Ritsu. So the question is which pair of bags we brew it from.
- else:
    二杯目は律さんの一杯です。どちらの二袋で入れるのか、ここで決めるんですね。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: The second cup is yours, Ritsu. So we have to decide here which pair of bags it gets brewed from.
}
僕の分は、あとでいいんです。……でも、決めるなら一回で。この｜鈴《すず》は、一度鳴らしたら、二つとも決まりです。 # speaker: ritsu # expr: embarrassed # bg: kokura_counter # en: Mine can wait. But if you decide, decide once. When this bell rings, both bundles are settled.
台の端に、｜真鍮《しんちゅう》の鈴。｜紐《ひも》を引くと音が出る。鳴らすのは、一回だけ。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: A brass bell sits at the edge of the counter. You pull the cord to ring it. You may ring it only once for the whole handover.
まめの指が、台の下の棚から｜在庫表《ざいこひょう》の端をつまんで引っぱる。紙の方から、読んでほしいらしい。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Mame pinches the corner of a sheet on the shelf under the counter and tugs. It seems to want the paper read first.
僕の｜控《ひか》えも、それぞれあります。まず、紙を全部読みましょう。動かすのは、そのあとです。 # speaker: riku # expr: neutral # bg: kokura_counter # en: There are carbon copies for each bundle, mine included. Let's read every paper first. Moving anything comes after that.
-> exhibits

= exhibits
二つの｜束《たば》を、台の上で一つずつ確かめる。動かすのは、全部読んでから。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [あの束の控えを開く # en: Inspect]
    -> carbon_a
+ [いの束の控えを開く # en: Inspect]
    -> carbon_i
+ [陸の控えを読む # en: Inspect]
    -> copy
+ [今日の在庫表を読む # en: Inspect]
    -> sheet
+ {saw_a && saw_i && saw_sheet} [束を持ち上げる # en: Lift]
    -> lift_a

= carbon_a
~ saw_a = true
折ったままの｜控《ひか》えを開く。「あ」の字。｜焙煎所《ばいせんじょ》の｜判《はん》と、日付。鉛筆のへこみは、あの朝のまま。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
控えの隅に、小さな丸い印。受け取った日に押す印だ。名前の欄は、小さな字で埋まっている。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
豆を二袋〖お預かりしました〗。 # clue: お預かりしました # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [台に戻す # en: Inspect]
    -> exhibits

= carbon_i
~ saw_i = true
もう一枚の｜控《ひか》えを開く。「い」の字。｜焙煎所《ばいせんじょ》の判と、日付。紙も、鉛筆の濃さも、あの控えと同じ。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
控えの隅に、小さな丸い印。受け取った日に押す印だ。名前の欄は、小さな字で埋まっている。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
豆を二袋〖買いました〗。 # clue: 買いました # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [台に戻す # en: Inspect]
    -> exhibits

= copy
~ saw_copy = true
陸が書いた｜控《ひか》えは、二枚。あの｜束《たば》にも、いの束にも、同じ字が並んでいる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
「〖律に豆を二袋渡した〗。」 # clue: 律に豆を二袋渡した # speaker: riku # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [台に戻す # en: Inspect]
    -> exhibits

= sheet
~ saw_sheet = true
今日の〖在庫表〗。台の下の棚から、律が出してきた店の紙だ。 # clue: 在庫表 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
あ　｜二袋《ふたふくろ》　｜在庫《ざいこ》／い　二袋　在庫。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: 二袋 = two bags
今日、ここに何袋あるかを数えただけです。それ以上のことは、書いてありません。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [台に戻す # en: Inspect]
    -> exhibits

= lift_a
あの｜束《たば》を持ち上げる。留める｜控《ひか》えの字を、持ち物から一つ選ぶ。 # contradiction: lot_a # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [控えの字を留めて、あの束を持ち上げる # en: Lift # present: lot_a]
    {present(submitted_clue):
        ~ clip_a = submitted_clue
    - else:
        ~ clip_a = ""
    }
    -> set_a
+ [台を見直す # en: Inspect]
    -> revise

= set_a
あの｜束《たば》が、手の中にある。どちらの布の上に置く？ # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [巡業へ返す # en: Set down]
    ~ cloth_a = "巡業へ返す"
    -> lift_i
+ [店に残す # en: Set down]
    ~ cloth_a = "店に残す"
    -> lift_i
+ [束を台の真ん中に戻す # en: Inspect]
    -> revise

= lift_i
次は、いの｜束《たば》。留める｜控《ひか》えの字を、持ち物から一つ選ぶ。 # contradiction: lot_i # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [控えの字を留めて、いの束を持ち上げる # en: Lift # present: lot_i]
    {present(submitted_clue):
        ~ clip_i = submitted_clue
    - else:
        ~ clip_i = ""
    }
    -> set_i
+ [二つとも戻す # en: Inspect]
    -> revise

= set_i
いの｜束《たば》が、手の中にある。どちらの布の上に置く？ # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [巡業へ返す # en: Set down]
    ~ cloth_i = "巡業へ返す"
    -> review
+ [店に残す # en: Set down]
    ~ cloth_i = "店に残す"
    -> review
+ [二つとも戻す # en: Inspect]
    -> revise

= review
二つの｜束《たば》が、布の上にのった。あは「{clip_a}」を留めて「{cloth_a}」。いは「{clip_i}」を留めて「{cloth_i}」。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
鈴の紐は、一回だけ引ける。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Check each bundle before you move it.
+ [鈴を鳴らす # en: Ring bell]
    -> check_ring
+ [二つとも持ち上げ直す # en: Lift]
    -> revise

= revise
~ clip_a = ""
~ clip_i = ""
~ cloth_a = ""
~ cloth_i = ""
~ submitted_clue = ""
-> exhibits

= check_ring
{clip_a == "お預かりしました" && present(clip_a) && cloth_a == "巡業へ返す" && clip_i == "買いました" && present(clip_i) && cloth_i == "店に残す":
    ~ rung = true
    -> accepted
- else:
    -> till_fail
}

= till_fail
鈴が一度、短く鳴った。律は二枚の布を見て、何も言わずに、｜会計《かいけい》の｜引き出し《ひきだし》の方へ向かう。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The bell rings once, short and clear. Ritsu looks over the two cloths and, without a word, turns towards the till drawer.
{lead == "ito":
    ｜帳簿《ちょうぼ》も、見せてもらえる？　台に出しといてくれたら、私が読むけ。 # speaker: ito # expr: neutral # bg: kokura_counter # en: Could we see the ledger too? If you put it out on the counter, I'll read it.
- else:
    帳簿も見せてもらえますか。台に出してもらえれば、私が読みます。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: Could we see the ledger as well? If you put it on the counter, I'll read it.
}
ちょっと待って。そこは僕が開けるから。……｜鍵《かぎ》、鍵。 # speaker: ritsu # expr: embarrassed # bg: kokura_counter # en: Wait a moment. I'll open that myself. Where's the key, where's the key?
律は引き出しを手のひらの幅だけ引いて、すぐに閉めた。中に、とじた紙の袋が見えた。その横に、細い字の紙が一枚。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu pulls the drawer out a hand's width and shuts it again. Inside you glimpse a stitched paper sleeve, and beside it a sheet in thin handwriting.
鍵がない。さっきまで、胸のポケットにあったのに。……上着かな。ちょっと探してきます。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: The key's gone. It was in my breast pocket a minute ago. Maybe it's in my jacket. I'll go and look.
律が奥へ行ってしまう。鈴の紐だけが、まだ小さくゆれている。しばらく、誰も何も言わない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu disappears into the back. Only the cord of the bell is still swaying a little. For a while nobody says anything.
時計の針が進む。陸が二つの｜束《たば》を台の真ん中に戻し、布の｜札《ふだ》をそろえ直した。お茶は、すっかりぬるくなった。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The clock hand creeps on. Riku slides both bundles back to the middle of the counter and squares up the cloth tags. The tea has gone lukewarm.
陸の手が、袋の口の結び目をそっとなでる。誰も、ひもには触っていない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku strokes the knot at the neck of a bag. Nobody has touched the cords.
こういう時のために、僕は控えを二枚書くんです。……今日は、その二枚が同じ顔をしていただけで。 # speaker: riku # expr: neutral # bg: kokura_counter # en: This is why I write two copies. It just happens that today the two of them look the same.
{lead == "ito":
    十分も待ったね。……待つのも仕事のうちやけ。次は、紙をもう一回、ゆっくり読もう。 # speaker: ito # expr: neutral # bg: kokura_counter # en: That was ten minutes gone. Waiting is part of the job, though. Next time we'll read the papers through again, slowly.
- else:
    十分もたってしまいました。……待つ時間も、読み直す時間です。もう一度、順番に見ます。 # speaker: sumi # expr: serious # bg: kokura_counter # en: Ten whole minutes have passed. Waiting time is time for rereading. I'll go through everything again in order.
}
奥から、律の足音がする。まだ、鍵は見つかっていないらしい。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu's footsteps sound from the back. He doesn't seem to have found the key yet.
-> retry

= retry
~ clip_a = ""
~ clip_i = ""
~ cloth_a = ""
~ cloth_i = ""
~ submitted_clue = ""
二つの｜束《たば》が、また台の上に戻っている。鈴の音だけが、まだ耳に残る。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Both bundles are back on the counter.
+ [台からやり直す # en: Inspect]
    -> exhibits

= accepted
鈴が鳴る。巡業の布に、あの｜束《たば》。店の布に、いの束。二つの布の間で、まめの指が｜札《ふだ》を一度ずつたたいた。 # speaker: narrator # expr: neutral # bg: cg_kokura_bags # en: The bell rings. The first bundle lies on the tour cloth and the second on the shop cloth. Between the cloths, Mame's finger taps each tag once.
はい、決まりです。では、｜台帳《だいちょう》を確かめます。……ちょっと待って。そこは僕が開けるから。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: All right, that's settled. Now I'll check the ledger. Hang on, I'll open that myself.
律は胸のポケットから｜鍵《かぎ》を出し、｜引き出し《ひきだし》を開けた。一番上に〖売上帳〗。 # clue: 売上帳 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu takes the key from his breast pocket and opens the drawer. Right on top lies the sales ledger.
い　二袋　買い取り。日付は、｜控《ひか》えと同じ。あの束の行は、どこにもない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The entry for the second lot, two bags, is marked as bought in. The date matches the carbon. There is no line anywhere for the first bundle.
{lead == "ito":
    ｜預《あず》かっとった袋は、売り買いの帳面には載らんもんね。買うた袋だけが、店のものになるんやね。 # speaker: ito # expr: smile # bg: kokura_counter # en: Bags that were only held for somebody never go in a buying and selling ledger, do they? Only the ones the shop paid for end up as the shop's.
- else:
    預かった袋は、売り買いの帳面には載りません。買った袋だけが、店のものになるんですね。 # speaker: sumi # expr: smile # bg: kokura_counter # en: Bags that were only held for somebody never go in a buying and selling ledger. Only the ones the shop paid for become the shop's.
}
僕の控えは、どちらも「渡した」でした。渡す形は同じでも、そのあと何になったかは、律さんの紙にしか書いてありません。 # speaker: riku # expr: neutral # bg: kokura_counter # en: My copies said handed over for both. The act looks the same, but what it became afterwards is written only on Ritsu's papers.
僕の字が、二つの束に別々のことを書いたんです。今になると、変な気持ちですね。 # speaker: ritsu # expr: embarrassed # bg: kokura_counter # en: So my own handwriting recorded two different things for the two bundles. It feels strange to see that now.
引き出しの奥に、とじた紙の〖受付の綴じ袋〗。表には「六号・朝番」の印と番号。書いた人の欄は、白いままだ。 # clue: 受付の綴じ袋 # speaker: narrator # expr: neutral # bg: kokura_counter # en: At the back of the drawer lies the stitched paper sleeve. On the front are a seal and a number, and the space for the writer is blank.
{lead == "ito":
    名前がないね。この袋、朝番の机に置いとった物やろ？　しまったのは、律さん？ # speaker: ito # expr: serious # bg: kokura_counter # en: There's no name. This sleeve sat on the morning desk, didn't it? Was it you who put it away, Ritsu?
- else:
    名前がありませんね。この袋は朝番の机にあったものですよね。しまったのは、律さんですか。 # speaker: sumi # expr: serious # bg: kokura_counter # en: There's no name on it. This sleeve was on the morning desk, wasn't it? Was it you who put it away, Ritsu?
}
しまったのは、僕です。でも、中を書いたのは僕だと、袋には書いてありません。｜受付《うけつけ》は、陸さんと僕が二人で使う机ですから。 # speaker: ritsu # expr: serious # bg: kokura_counter # en: I did put it away. But nothing on the sleeve says I wrote what's inside. That desk is shared between Riku and me.
袋の横に、細い字の紙が一枚。来週の木曜、朝番。名前の欄に「律」。〖木曜の当番願い〗だ。 # clue: 木曜の当番願い # speaker: narrator # expr: neutral # bg: kokura_counter # en: Beside the sleeve lies a sheet in thin handwriting. A morning shift next week, with Ritsu's name in the box. It is his Thursday shift request.
あ、それは……ただの｜当番《とうばん》の願いです。誰かの代わりに出る朝があったら、僕が出たい、というだけで。 # speaker: ritsu # expr: embarrassed # bg: kokura_counter # en: Oh, that's just a shift request. If extra mornings turn up where someone has to be covered, I'd like to be the one who covers. That's all.
いえ、足りない朝が出ればいい、と願っているわけじゃありませんよ。本当に。 # speaker: ritsu # expr: embarrassed # bg: kokura_counter # en: Not that I'm hoping for mornings where people are short, mind you. Really.
{lead == "ito":
    分かっとるって。……ただ、この紙も袋も、ちゃんと帳面に書いとくね。 # speaker: ito # expr: neutral # bg: kokura_counter # en: I know that. All the same, I'll write both the sleeve and the sheet in the book.
- else:
    分かっています。ただ、この袋もこの紙も、ノートに書いておきます。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: I understand. All the same, I'll note down both the sleeve and the sheet.
}
律は引き出しを閉め、鍵を一回だけ回した。かちり、と小さな音がする。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu shuts the drawer and turns the key once. It gives a small click.
預かった二袋は、雨の日も棚の上で待っていました。……ぬらさないように、紙を一枚かけて。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: The first two bags waited on the shelf through the rainy days, with a sheet of paper laid over them so they would not get wet.
待たせた分、いい一杯になりますように。まめの指も、スプーンを楽しみにしているようです。 # speaker: riku # expr: neutral # bg: kokura_counter # en: Let it make up for the wait with a good cup. Even Mame seems to be looking forward to the spoon.
-> brew

= brew
陸が、巡業の布の上の二袋を開ける。豆の｜匂《にお》いが、市場の屋根の下に広がった。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku opens the two bags that lie on the tour cloth. The smell of beans spreads under the market roof.
律さんは、お客さまです。座っていてください。お湯は、私たちが。 # speaker: riku # expr: neutral # bg: kokura_counter # en: You are our guest, Ritsu. Please sit. The water is up to us.
{lead == "ito":
    お湯は私が｜注《そそ》ぐね。澄、カップを温めといて。ゆっくり、細く、ね。 # speaker: ito # expr: neutral # bg: kokura_counter # en: I'll pour the water. Sumi, warm the cup. Slowly, in a thin stream.
    はい。……姉さんの手、前より慣れてる。母さんの｜注《そそ》ぎ方と、似てきたね。 # speaker: sumi # expr: smile # bg: kokura_counter # en: Right. Your hand has got steadier than it was. It's starting to look like Mum's way of pouring.
- else:
    お湯は私が注ぎます。姉さん、カップを温めておいて。ゆっくり、細く。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: I'll pour the water. Sis, warm the cup. Slowly, in a thin stream.
    うん、任せる。……手は｜震《ふる》えとらんよ。母さんの注ぎ方、ちゃんと見とったね。 # speaker: ito # expr: smile # bg: kokura_counter # en: Yes, it's yours. Your hand isn't shaking. You watched how Mum pours, didn't you?
}
カップに、茶色い線が落ちていく。｜泡《あわ》がふくらむ。まめの指が、砂糖つぼのふちから半分だけのぞいた。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: A thin brown line falls into the cup. The foam swells. Half of one of Mame's fingers peeks over the rim of the sugar bowl.
{lead == "ito":
    どうぞ、律さん。熱いけ、取っ手を持ってね。 # speaker: ito # expr: neutral # bg: kokura_counter # en: Here you are, Ritsu. It's hot, so take it by the handle.
- else:
    どうぞ、律さん。熱いので、取っ手を持ってください。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: Here you are, Ritsu. It's hot, so please take it by the handle.
}
律が取っ手を握る。出した手は、まだ皿の底を離れない。まめの指も、動かない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Ritsu takes the handle. The hand that served it is still under the saucer. Mame's finger doesn't move either.
手を離す。律の手に、一杯分の重さがかかる。まめが二本目のスプーンを放すと、｜湿《しめ》った輪の中から、木の色が戻った。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The server lets go. Ritsu's hand takes the full weight of the coffee. Mame releases the second spoon, and the colour of the wood comes back inside the damp ring.
……いい匂いです。先に返してもらった豆で飲めるなんて、思いませんでした。 # speaker: ritsu # expr: smile # bg: kokura_counter # en: It smells wonderful. I never thought I'd drink coffee made from beans that were sent back to the tour first.
奈保さんの朝の台所も、こんな匂いでしたね。……遠くにいても、同じ匂いがするものですね。 # speaker: ritsu # expr: smile # bg: kokura_counter # en: Naho's morning kitchen smelled like this too, didn't it? Even far away, the smell is the same.
-> panel

= panel
そうだ、佳代さんから｜荷造《にづく》りの｜札《ふだ》が届いています。博多の分です。箱に留めてください。 # speaker: ritsu # expr: neutral # bg: kokura_counter # en: Oh, and Kayo's packing tag has arrived. It's for the Hakata leg. Please clip it to the crate.
板のように固い紙の、〖佳代の荷造り札〗。たたんであって、中の字は見えない。 # clue: 佳代の荷造り札 # speaker: narrator # expr: neutral # bg: kokura_counter # en: A tag of stiff paper, folded over, so that the writing inside cannot be seen. It is Kayo's packing tag.
{lead == "ito":
    博多で読もう。開けんで、ふたの上に留めるけね。……澄、クリップを。 # speaker: ito # expr: neutral # bg: kokura_counter # en: We'll read it in Hakata. I'll clip it on the lid without opening it. Sumi, the clip, please.
- else:
    博多で読みましょう。開けないで、ふたの上に留めます。……姉さん、クリップを。 # speaker: sumi # expr: neutral # bg: kokura_counter # en: We'll read it in Hakata. I'll clip it to the lid without opening it. Sis, the clip, please.
}
箱のふたの上に、クリップで札を留める。二袋の豆を入れた箱が、少しだけ重くなった。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The tag is clipped to the lid. With two bags of beans inside, the case is a little heavier than before.
-> postcard

= postcard
夕方になる前に、市場の屋根の下で箱のふたを開けて風を通す。そのとき、スマホが震えた。奈保からだ。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Before evening, under the market roof, they open the lid to air the case. Just then a phone buzzes. It is a message from Naho.
今朝は角のパンが一枚余ったよ。明日は厚く切ろうかな。 # speaker: naho # expr: smile # bg: kokura_market # en: There was a slice from the corner of the loaf left over this morning. I think I'll cut it thick tomorrow.
{lead == "ito":
    余るほど、食べる人がおらんのよ。母さんのパン、うちがおると厚く切られんのやけね。 # speaker: ito # expr: smile # bg: kokura_market # en: She's only got a slice left over because there aren't enough of us at the table. With us at home she never gets to cut it thick.
- else:
    余ったのは、私たちがいないからだね。母さん、一人で食べきれなくなったんだ。 # speaker: sumi # expr: smile # bg: kokura_market # en: It's left over because we're not there. Mum can't finish it all by herself.
}
手前の包み紙に、白いきつねの絵。まめの指が、その絵のすみに、｜湿《しめ》った輪を三つ残していった。 # speaker: narrator # expr: neutral # bg: kokura_market # en: On the wrapping paper in front of them is a picture of a white fox. Mame's finger leaves three damp rings in its corner.
三枚目のカード。｜小倉三鈴《こくらみすず》は、｜河童《かっぱ》と、｜歌舞伎《かぶき》「｜小笠原騒動《おがさわらそうどう》」の白いきつねと、｜小倉祇園《こくらぎおん》の｜太鼓《たいこ》をかたどった土の鈴だ。 # yokai: kokura_bells # speaker: narrator # expr: neutral # bg: kokura_market # en: The third casebook card. The Kokura Misuzu clay bells show a kappa, the white fox from the kabuki play Ogasawara Sodo, and the drums of the Kokura Gion festival.
-> chapter_end

= chapter_end
次の行き先は、博多。箱を閉めて、ひもを耳の形に結び直す。小倉で知った名前が、帳面に三つ増えた。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Next stop is Hakata. They close the case and tie the string into an ear shape again. The notebook now has three more entries from Kokura.
{lead == "ito":
    行くよ、澄。箱の青い糸、今日も一番目立っとるね。……次は、佳代さんの台所。 # speaker: ito # expr: smile # bg: kokura_market # en: Off we go, Sumi. That blue thread is the first thing anyone sees on the case again today. Next is Kayo's kitchen.
- else:
    行こう、姉さん。箱の青い糸、今日も目立つね。……次は、佳代さんの台所。 # speaker: sumi # expr: smile # bg: kokura_market # en: Let's go, Sis. That blue thread stands out again today. Next is Kayo's kitchen.
}
律は鈴の紐を外して、箱の上にのせた。今日の音を、帰る日までしまっておく、らしい。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Ritsu unhooks the bell cord and lays it on top of the case. He seems to be saving today's sound until the day they come home.
箱の中で、スプーンが二本、小さく鳴った。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Inside the case, two spoons ring softly.
-> END

=== function check_link(a, b) ===
// The board records these only after the bell: it gives no partial verdict during the move.
~ return rung && ((a == "買いました" && b == "売上帳") || (a == "売上帳" && b == "買いました") || (a == "受付の綴じ袋" && b == "木曜の当番願い") || (a == "木曜の当番願い" && b == "受付の綴じ袋"))
