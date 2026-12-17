LIST clues = 注文書, 返却品の受領控え
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR frame = true
VAR edge = true
VAR size = true
VAR shape = true
VAR won = false
-> v2_nagoya

=== v2_nagoya ===
｜名古屋《なごや》。｜屋根《やね》の下に、雨の音が｜続《つづ》いている。ジンは二つの｜裏板《うらいた》を、｜胸《むね》の前で｜重ね《かさね》直した。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Nagoya. Rain continues overhead. Jin adjusts the two backs against his chest.
ウタは空の｜返送《へんそう》用の｜袋《ふくろ》を持つ。口のひもは、もう何度も｜結び《むすび》直してある。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta carries the empty return sleeve. Its cord has been retied many times.
ここです。｜大須《おおす》の、この｜工房《こうぼう》に｜頼ん《たのん》だ。閉まる前に、仕事の紙を見せてもらおう。 # speaker: toki # expr: neutral # bg: nagoya_arcade # en: Here. This is the workshop in Osu I used. Let's ask to see the job papers before closing.
｜戸《と》には小さく「｜雨糸工房《あまいとこうぼう》」とある。｜紙月《ペーパームーン》の仕事も受ける、小さな店だ。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The small sign says Rainthread Workshop, a little shop that also takes Paper Moon jobs.
トキは｜袋《ふくろ》を持ち上げる。｜親指《おやゆび》が当たる外のふちだけ、光っている。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Toki lifts the sleeve. Only the outer margin under her thumb shines with wear.
送った物と、そっくりの物を｜頼ん《たのん》だつもりだった。あの時は、それで話が通ったと思った。 # speaker: toki # expr: serious # bg: nagoya_arcade # en: I meant to order something just like what I sent. I thought we understood each other then.
K-06の｜原画《げんが》は、今はアヤさんの部屋にある。｜袋《ふくろ》を光に向けても、中から何も出てこない。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The K-06 original is now in Aya's room. Holding the sleeve to the light brings nothing out of it.
まだ受け取っていない仕事があるんですね。今日は、その紙を｜確かめ《たしかめ》ます。 # speaker: uta # expr: neutral # bg: nagoya_arcade # en: There is still a job awaiting collection. Today we'll check its papers.
ジンは｜裏板《うらいた》を｜床《ゆか》に｜置《お》かない。ぬれた｜靴《くつ》の先で、水を｜戸《と》の外へ｜押し《おし》た。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Jin keeps the backs off the floor and pushes rainwater outside with his shoe.
{lead == "jin":
    店の｜家賃《やちん》の｜袋《ふくろ》から、八千円を出したんです。ここで言うのは、少し｜恥《は》ずかしいけど。 # speaker: jin # expr: embarrassed # bg: nagoya_arcade # en: I took the eight thousand from my shop rent envelope. It's embarrassing to say it here.
    だから紙を見よう。ジンの店の人にも、昨日、｜控《ひか》えを送ってもらうように｜頼ん《たのん》だよ。 # speaker: uta # expr: neutral # bg: nagoya_arcade # en: Then let's read the papers. Yesterday I also asked your shop to forward your copies.
- else:
    この｜袋《ふくろ》を持つと、まだ仕事の｜続《つづ》きみたいです。紙を見せてくださいって、私から｜頼み《たのみ》ます。 # speaker: uta # expr: serious # bg: nagoya_arcade # en: Carrying this sleeve feels like the shift is still going. I'll ask to see the papers myself.
    僕の店にも｜控え《ひかえ》を｜頼ん《たのん》である。ウタが｜頼ん《たのん》だ仕事の本と、｜両方《りょうほう》、ここで待とう。 # speaker: jin # expr: neutral # bg: nagoya_arcade # en: My shop has been asked for my copies too. Let's wait here for both those and the job book you requested.
}
いらっしゃい。物はまだ｜布《ぬの》の下。仕事を進める前に、どこまで｜頼ま《たのま》れたか、紙で決めようね。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Welcome. The goods are still covered. Before we proceed, let's settle what was ordered on paper.
作り手の広い｜前掛《まえか》けに、｜短い《みじかい》えんぴつが一本入っている。時計の下には、｜閉店《へいてん》の｜札《ふだ》。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: A short pencil rests in the maker's broad apron. A closing sign hangs below the clock.
リクです。紙を｜写《うつ》す時は、｜持ち主《もちぬし》に聞きます。この本に、｜写《うつ》した紙の｜番号《ばんごう》を書いてもいいですか。 # speaker: riku # expr: neutral # bg: nagoya_arcade # en: I'm Riku. I'll ask each owner before copying a paper. May I number the copies in this book?
いいよ。元の紙は、私の手元へ｜戻《もど》してね。えんぴつは、使う人の｜側《がわ》に｜置《お》いて。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Yes. Return the originals to me. Put the pencil on the side of whoever will use it.
リクは本を開く。｜背《せ》の｜布《ぬの》は｜固く《かたく》、手のひらを｜離す《はなす》と、ページが少し｜戻《もど》った。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Riku opens the book. Its stiff cloth spine pulls the page back when he lifts his palm.
その本、ずいぶん｜固く《かたく》なったね。水にぬれたの？ # speaker: maker # expr: neutral # bg: nagoya_arcade # en: That book has gone stiff. Did it get wet?
ひびきのの台を洗った時に、少し。｜乾いて《かわいて》も、この｜角《かど》だけは、まだ｜戻《もど》りません。 # speaker: riku # expr: neutral # bg: nagoya_arcade # en: A little, when the Hibikino counter was washed. Even dry, this corner won't lie flat.
作り手は、何も書いていない紙を一つ｜折っ《おっ》て、本の下へ入れた。本の高さがそろう。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The maker folds a blank sheet under the book, bringing its corners level.
これで書けるね。帰る時は、その紙も持っていっていいよ。 # speaker: maker # expr: smile # bg: nagoya_arcade # en: Now you can write. Take that sheet with you when you leave.
ありがとうございます。人から｜預かった《あずかった》紙には、下から物を当てないようにしています。 # speaker: riku # expr: neutral # bg: nagoya_arcade # en: Thank you. I try not to let anything press up through papers entrusted to me.
ウタは二つの｜手首《てくび》の｜輪《わ》を、そでの中へ入れた。机に何かを引っかけないためだ。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta tucks her wrist loops inside her sleeves so they won't catch anything on the table.
ジンは｜上着《うわぎ》をひざに｜置《お》く。長いすそから、水が一度だけ｜床《ゆか》へ落ちた。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Jin puts his coat across his knees. A single drop falls from its long hem.
待つ間に、手を｜温め《あたため》て。｜冷たい《つめたい》｜指《ゆび》だと、紙の｜端《はし》を強くつかんでしまうから。 # speaker: toki # expr: neutral # bg: nagoya_arcade # en: Warm your hands while we wait. Cold fingers can grip paper edges too tightly.
トキは｜両手《りょうて》を開いた。長いそでの中で、｜指《ゆび》の先だけが、小さく動いている。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Toki opens her hands. Only her fingertips move inside the long sleeves.
ウタがその動きをまねる。ジンも｜指《ゆび》を開き、閉じてから、えんぴつを受け取った。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta copies her. Jin opens and closes his fingers before accepting the pencil.
先に、これを｜片づけ《かたづけ》よう。｜近所《きんじょ》の子から｜預かった《あずかった》、｜破れ《やぶれ》たたこ。今日の｜紙月《ペーパームーン》とは別の仕事だよ。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: First let's finish this torn kite, left by a child nearby. It is a separate job from Paper Moon.
-> kite

= kite
ウタが、｜細い《ほそい》｜竹《たけ》を机に｜並べ《ならべ》る。たこの｜羽《はね》は、｜片方《かたほう》だけ先が｜破れ《やぶれ》ている。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta lays thin bamboo on the table. One wing of the kite is torn at the tip.
まず｜竹《たけ》を｜組《く》む。交わる所を｜押さえ《おさえ》て、ひもを回して。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: First assemble the bamboo. Hold the crossing and wind the cord around it.
ウタは二本を交わらせる。ひもを引くと、ばらばらの｜竹《たけ》が、一つの｜形《かたち》になった。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta crosses two spars. When she pulls the cord, the separate pieces become one structure.
ひもは私が持つ。手を｜離し《はなし》ても、動かないか見て。 # speaker: toki # expr: neutral # bg: nagoya_arcade # en: I'll hold the cord. See if it stays put when you let go.
次に、｜破れ《やぶれ》た｜羽《はね》を、別の紙になぞる。紙を｜重ね《かさね》て、｜残《のこ》っているふちを、えんぴつで｜追う《おう》んだ。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Next trace the torn wing onto another sheet. Lay them together and follow the surviving edge with a pencil.
ウタのえんぴつが、｜羽《はね》の｜輪郭《りんかく》をゆっくり進む。｜破れ《やぶれ》た所は、｜反対《はんたい》の｜羽《はね》を見てつないだ。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta's pencil follows the wing's outline slowly. She uses the other wing to bridge the torn part.
｜押す《おす》と、下の紙まで｜破れ《やぶれ》ますね。｜線《せん》が見える強さで、なぞります。 # speaker: uta # expr: neutral # bg: nagoya_arcade # en: Pressing hard would tear the sheet underneath. I'll trace just firmly enough to see the line.
｜竹《たけ》の長さもそろえる。二本の｜端《はし》をここに当てて、長い方に｜印《しるし》をつけよう。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Match the spar lengths too. Put both ends here and mark the longer one.
ジンが｜端《はし》を｜押さえ《おさえ》、ウタが｜印《しるし》をつける。｜短く《みじかく》した｜竹《たけ》は、もう一方と同じ所で止まった。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Jin holds the ends while Uta marks. Once shortened, the spar ends at the same place as the other.
そろった。今度は新しい紙だよ。白い｜線《せん》に｜沿《そ》って、紙を｜切《き》り｜抜《ぬ》く。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: They match. Now use fresh paper. Cut it out along the chalk line.
ウタは紙を回し、はさみを進めた。そでから出た｜手首《てくび》の｜輪《わ》に、｜細い《ほそい》紙が引っかかる。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta turns the sheet and advances the scissors. A narrow offcut catches on a wrist loop that has slipped out of her sleeve.
ジンがそれを外す。新しい｜羽《はね》をのせると、｜竹《たけ》の先まで、紙が｜届い《とどい》た。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Jin frees it. The new wing reaches the ends of the bamboo.
今の四つは、別々の仕事にも使う言葉。何をするかは、｜頼ま《たのま》れた物を読んで決めるよ。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Those four actions are used in other jobs too. What you do depends on what the customer orders.
たこを｜窓《まど》の｜横《よこ》へ｜掛け《かけ》る。机から、｜竹《たけ》も紙も、いったん全部｜片づけ《かたづけ》た。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: They hang the kite by the window and clear all the bamboo and paper from the table.
もう一つだけ。この空気の通り道の｜図《ず》を見て。外の｜線《せん》と、中の｜穴《あな》は、違うね。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: One more thing. Look at this ventilation diagram. The outside line and the hole within it are different.
ここを｜開口部《かいこうぶ》と言う。えんぴつで、｜穴《あな》の｜内側《うちがわ》を｜一周《いっしゅう》してみて。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: This is called the opening. Run a pencil once around its inner edge.
ウタは｜図《ず》の｜内側《うちがわ》をたどる。｜外側《そとがわ》の｜線《せん》には、えんぴつを当てなかった。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Uta follows the inside of the diagram, keeping her pencil off the outer line.
｜図《ず》をしまう。作り手は新しい紙を広げ、｜紙月《ペーパームーン》の仕事の本を、その｜横《よこ》で開いた。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The diagram is put away. The maker spreads fresh paper and opens the Paper Moon job book beside it.
-> intake

= intake
｜開演《かいえん》の日までの｜索引《さくいん》に、K-06が二つある。一番も二番も、トキの｜署名《しょめい》がある。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
一番は｜終了《しゅうりょう》。｜小倉《こくら》で読んだ｜出荷《しゅっか》の紙も、一番の｜袋《ふくろ》にある。二番は、まだ受け取り前。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Inspect
一番の｜返送《へんそう》の行。「｜開演前日《かいえんぜんじつ》 K-06 ｜返送《へんそう》」。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
その次に、会社が｜署名《しょめい》した〖返却品の受領控え〗。「K-06｜受領《じゅりょう》（｜返却品《へんきゃくひん》）」。 # clue: 返却品の受領控え # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
二番の〖注文書〗を、表にする。品物の上の｜布《ぬの》は、そのままにしておく。 # clue: 注文書 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
｜見本《みほん》と同じ大きさの｜開口部《かいこうぶ》がある｜額《がく》／｜数量《すうりょう》 2 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Read the maker's order before authorizing work.
下の四行は、仕事の｜案《あん》。｜頼ま《たのま》れた仕事に入らない行を｜消し《けし》て、｜残《のこ》す行を決めてください。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Inspect / Mark / Revise / Authorize
紙を切る行は、紙の｜人形《にんぎょう》を作る｜案《あん》です。四行とも、｜残《のこ》すことも｜消す《けす》こともできます。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Inspect / Mark / Revise / Authorize
｜見本《みほん》を使って｜枠《わく》を｜組む《くむ》 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
｜見本《みほん》を使って｜輪郭《りんかく》をなぞる # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
｜見本《みほん》を使って｜内側《うちがわ》の｜幅《はば》と高さをそろえる # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
｜見本《みほん》を使って｜線《せん》に｜沿って《そって》紙を｜切り抜く《きりぬく》 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
-> draft

= draft
今の｜案《あん》。一行目：{frame:｜残《のこ》す|｜消す《けす》}。二行目：{edge:｜残《のこ》す|｜消す《けす》}。三行目：{size:｜残《のこ》す|｜消す《けす》}。四行目：{shape:｜残《のこ》す|｜消す《けす》}。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect / Mark / Revise / Authorize
+ [｜見本《みほん》を使って｜枠《わく》を｜組む《くむ》：変える # en: Mark]
    ~ frame = not frame
    -> draft
+ [｜見本《みほん》を使って｜輪郭《りんかく》をなぞる：変える # en: Mark]
    ~ edge = not edge
    -> draft
+ [｜見本《みほん》を使って｜内側《うちがわ》の｜幅《はば》と高さをそろえる：変える # en: Mark]
    ~ size = not size
    -> draft
+ [｜見本《みほん》を使って｜線《せん》に｜沿って《そって》紙を｜切り抜く《きりぬく》：変える # en: Mark]
    ~ shape = not shape
    -> draft
+ [｜注文書《ちゅうもんしょ》を読む # en: Inspect]
    -> order
+ [一番の紙を読む # en: Inspect]
    -> receipt
+ [英語の手がかり # en: Inspect]
    -> hint
+ [｜工房《こうぼう》の意味 # en: Inspect]
    -> gloss
+ [｜案《あん》を見直す # en: Revise]
    -> review
+ [この｜案《あん》で仕事を｜認め《みとめ》る # en: Authorize]
    -> authorize

= order
｜注文書《ちゅうもんしょ》。二番。トキの｜署名《しょめい》。受け取り前。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
｜見本《みほん》と同じ大きさの｜開口部《かいこうぶ》がある｜額《がく》／｜数量《すうりょう》 2 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Read the maker's order before authorizing work.
-> draft

= receipt
一番の紙。「｜開演前日《かいえんぜんじつ》 K-06 ｜返送《へんそう》」。会社の｜署名《しょめい》。「K-06｜受領《じゅりょう》（｜返却品《へんきゃくひん》）」。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
一番の仕事は｜終了《しゅうりょう》。二番の品物は、まだ｜布《ぬの》の下にある。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect
-> draft

= hint
｜注文書《ちゅうもんしょ》を読んでから、仕事を｜認め《みとめ》よう。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Read the maker's order before authorizing work.
-> draft

= gloss
｜工房《こうぼう》。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: 工房 = workshop
-> draft

= review
一行目：{frame:｜残《のこ》す|｜消す《けす》}。二行目：{edge:｜残《のこ》す|｜消す《けす》}。三行目：{size:｜残《のこ》す|｜消す《けす》}。四行目：{shape:｜残《のこ》す|｜消す《けす》}。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect / Mark / Revise / Authorize
全部の｜案《あん》を、一度に出す。まだ、どの行にも｜丸《まる》はついていない。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Inspect / Mark / Revise / Authorize
+ [行を直す # en: Revise] -> draft
+ [この｜案《あん》で仕事を｜認め《みとめ》る # en: Authorize] -> authorize

= authorize
{frame && not edge && size && not shape:
    ~ won = true
    -> accepted
- else:
    -> retry
}

= retry
作り手は、なぞるための紙をもう一度細く切った。時計が進む。｜戸《と》の｜札《ふだ》を｜裏《うら》に返す時間が近づく。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The maker takes out a clean sheet.
四行とも元に｜戻《もど》します。｜残《のこ》す仕事を、もう一度、全部決めてください。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: The maker takes out a clean sheet.
~ frame = true
~ edge = true
~ size = true
~ shape = true
-> draft

= accepted
作り手は、｜案《あん》の一行目と三行目に｜丸《まる》をつけた。それから、机の向こうへ回る。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The maker circles rows one and three, then walks around the table.
作り手が｜布《ぬの》の｜角《かど》を持ち上げる。下から、二つの｜額《がく》が｜現れ《あらわれ》た。中には、何もない。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: The maker lifts a corner of the cloth. Two empty frames appear beneath.
｜額《がく》だけだがね。 # speaker: maker # expr: smile # bg: nagoya_frame_bench # en: Just the frames, you see.
作り手は、前の仕事に使った｜定規《じょうぎ》を出す。｜穴《あな》に当てると、｜横《よこ》も｜縦《たて》も、同じ所で止まる。 # speaker: narrator # expr: neutral # bg: cg_shadow_aperture # en: She brings out the gauge from the earlier job. Against each opening, it stops at the same width and height.
一番で使ったのも、この｜道具《どうぐ》。AとBの｜裏板《うらいた》につけた物と、同じ｜穴《あな》になるように作った。 # speaker: maker # expr: neutral # bg: cg_shadow_aperture # en: This is the gauge used on job one, to match the openings of the frames fitted to backs A and B.
ジンが｜裏板《うらいた》を、机の｜端《はし》へ｜置《お》く。トキの長いそでが、その｜横《よこ》で止まった。 # speaker: narrator # expr: neutral # bg: cg_shadow_aperture # en: Jin sets the backs on the table edge. Toki's long sleeve comes to rest beside them.
｜頼ん《たのん》だ物は、｜額《がく》。そろえる場所は、｜外側《そとがわ》ではなく、｜開口部《かいこうぶ》の｜幅《はば》と高さですね。 # speaker: uta # expr: neutral # bg: nagoya_frame_bench # en: The ordered objects are frames. The dimensions to match are the width and height of their openings.
そう。紙の｜人形《にんぎょう》の｜線《せん》を｜写《うつ》して、もう一つ切る｜注文《ちゅうもん》は、この二つの仕事にはないよ。 # speaker: maker # expr: neutral # bg: nagoya_frame_bench # en: Yes. Neither of these two jobs orders another paper figure traced and cut from the first.
トキは、一番と二番の紙を｜並べ《ならべ》た。自分の｜署名《しょめい》を、｜指《ゆび》で一つずつ｜押さえ《おさえ》る。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Toki lays the two jobs side by side, touching each of her signatures.
同じように、と言った。でも私が書いて｜頼ん《たのん》だのは、これだった。紙を読んでくれて、ありがとう。 # speaker: toki # expr: serious # bg: nagoya_frame_bench # en: I said something just like it. But this is what I put in writing. Thank you for reading it.
一番の｜見本《みほん》は｜戻《もど》った。会社の受け取った｜印《しるし》もある。二番にも、別の｜人形《にんぎょう》はなかった。 # speaker: jin # expr: neutral # bg: nagoya_frame_bench # en: The sample from job one came back, with the company's receipt. Job two didn't contain another figure either.
この二番の｜控え《ひかえ》、私にもください。次の場所で、私から見せたい。 # speaker: toki # expr: neutral # bg: nagoya_frame_bench # en: Please give me a copy of job two. I want to show it myself at the next stop.
受け取る所へ、名前をお｜願《ねが》いします。 # speaker: maker # expr: neutral # bg: nagoya_frame_bench # en: Please sign for the copy here.
トキは名前を書く。作り手が元の本を閉じても、今度は自分の紙が手に｜残《のこ》った。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Toki signs. When the maker shuts the original book, Toki has her own paper to keep.
｜写《うつ》していいですか。紙を持って帰る人の名前も、｜横《よこ》に書きます。 # speaker: riku # expr: neutral # bg: nagoya_frame_bench # en: May I copy it? I'll also record who is taking each paper home.
トキがうなずく。リクは返事を待ってから、｜番号《ばんごう》の下に｜線《せん》を引いた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Toki nods. Riku waits for her answer before ruling a line beneath the number.
-> papers

= papers
店の｜奥《おく》から、ジンあての｜封筒《ふうとう》が｜届く《とどく》。店から送ってもらった、二十三号の紙だ。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: An envelope for Jin arrives from the back of the shop. His shop has forwarded the number 23 papers.
アヤさんの十八号は、別の｜袋《ふくろ》に入っている。二人はそれぞれ、自分の紙だけを取り出した。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Aya's number 18 is in a separate sleeve. Each buyer's papers are taken out separately.
ジンの紙にも、センの名前とK-06。｜代金《だいきん》八千円の文字がある。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Jin's papers also name Sen, K-06, and the price of eight thousand yen.
アヤさんの紙にも、同じ｜番号《ばんごう》と｜金額《きんがく》。けれど、アヤさんはジンの紙を書いた所を見ていない。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Aya's papers have the same stock number and amount. But Aya did not witness Jin's papers being written.
ここで二人分を取った、と言いたくなる。でも、相手の紙のことまで、僕の名前では言えない。 # speaker: jin # expr: serious # bg: nagoya_frame_bench # en: I want to say he took payment from both of us. But my name cannot vouch for someone else's papers.
店から来た自分の紙なら、｜確かめ《たしかめ》られます。センさんの｜側《がわ》の紙も、同じように開いてもらおう。 # speaker: uta # expr: neutral # bg: nagoya_frame_bench # en: You can check the papers from your own shop. Let's have Sen's side opened in the same way.
フサから電話が来る。リクは本を閉じずに、電話を机の｜真ん中《まんなか》へ｜置《お》いた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Fusa calls. Riku leaves the book open and puts the phone in the centre of the table.
会社の古い紙と、｜賃金《ちんぎん》の本は、東京の｜巡業《じゅんぎょう》の机へ先に送りました。 # speaker: fusa # expr: neutral # bg: nagoya_frame_bench # en: The company archive and wage book have gone ahead to the Tokyo tour desk.
センさんが持っている方を見せてもらいましょう。私が持っていた｜写《うつ》しとは、別に｜残《のこ》した物です。 # speaker: fusa # expr: neutral # bg: nagoya_frame_bench # en: Ask to see Sen's own file. It was kept separately from the copies I handled.
お金をどこへ使ったかも、そこにあります。今の紙は、その｜袋《ふくろ》のまま持ってきてください。 # speaker: fusa # expr: serious # bg: nagoya_frame_bench # en: The use of the money is recorded there too. Bring your papers in their own sleeves.
二つの｜袋《ふくろ》は、｜重ね《かさね》ない。リクが間に白い紙を｜置《お》き、｜持ち主《もちぬし》の名前をそれぞれ上に書いた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Riku keeps the sleeves separate with a blank sheet between them, naming each owner above.
トキは切り手たちの名前を、小さな紙で｜包む《つつむ》。「東京で、この人たちの分も見てきて。」 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Toki wraps the cutters' names in a little sheet. "Check their entries in Tokyo too."
働いた人には、｜払っ《はらっ》てほしかった。それは今も同じ。でも、何を書いたかは、別に読もう。 # speaker: toki # expr: serious # bg: nagoya_frame_bench # en: I wanted the workers paid. I still do. But let's read separately what was written.
ジンは｜家賃《やちん》の｜袋《ふくろ》を出しかけて、やめた。ウタは空の｜袋《ふくろ》を、元の｜折り《おり》目で閉じる。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Jin starts to take out his rent envelope, then stops. Uta closes the empty sleeve along its old fold.
机に｜残《のこ》ったのは、｜消し《けし》た二行の｜薄い《うすい》｜跡《あと》。｜残《のこ》した二行の｜横《よこ》には、作り手の小さな｜丸《まる》がある。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Faint traces of two struck rows remain. A small circle sits beside each of the two retained rows.
ジンは｜丸《まる》のそばに手を｜置《お》く。今度は紙にさわらず、えんぴつが動く間、待っていた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Jin rests his hand beside the circles and waits, keeping clear while the pencil moves.
ここへ来る前は、もう一つあれば、と思っていたんです。僕の店に｜掛け《かけ》る場所は、まだ空いているから。 # speaker: jin # expr: serious # bg: nagoya_frame_bench # en: Before coming here, I hoped there might be another. The spot in my shop is still empty.
｜壁《かべ》の｜釘《くぎ》、｜抜いて《ぬいて》ないんだね。 # speaker: uta # expr: neutral # bg: nagoya_frame_bench # en: You haven't taken the hook out, then.
うん。何もない｜壁《かべ》を見て、変な買い物だったって｜笑《わら》うのは、帰ってからでいい。 # speaker: jin # expr: embarrassed # bg: nagoya_frame_bench # en: No. I can wait until I get home to look at the empty wall and laugh at my strange purchase.
ウタは｜笑《わら》わない。自分の名前のある紙を、｜短い《みじかい》そでの下から取り出しかけ、またしまった。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Uta doesn't laugh. She starts to take out the paper bearing her name, then puts it away.
今は、東京へ持っていく紙を先に。私の名前の方も、その後で読んでもらいます。 # speaker: uta # expr: serious # bg: nagoya_frame_bench # en: First the papers for Tokyo. After that, I'll ask for the one with my name to be read too.
トキが小さくうなずく。さっきのたこのひもが、｜窓《まど》から来た風で、机の方へ｜揺れ《ゆれ》た。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Toki nods slightly. The kite cord swings toward the table in a draught from the window.
直ったたこが、先に帰りたそうだね。 # speaker: maker # expr: smile # bg: nagoya_frame_bench # en: That repaired kite looks ready to go home first.
これを｜頼ん《たのん》だ子は、まだ外で待っていますか。｜戸《と》を開けるなら、私が持ちます。 # speaker: uta # expr: neutral # bg: nagoya_frame_bench # en: Is the child who brought it still outside? I'll hold the door when you open it.
作り手がたこを外す。｜戸《と》の外の小さな手が、｜竹《たけ》を｜両方《りょうほう》から、そっと受け取った。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The maker takes down the kite. Small hands outside receive it gently by both spars.
雨がやんでからね。紙が｜乾く《かわく》までは、ひもを引かないで。 # speaker: maker # expr: neutral # bg: nagoya_arcade # en: Wait until the rain stops. Don't pull the cord before the paper dries.
｜戸《と》が閉まる。今度は、外の足音が遠くなるまで、誰も次の紙を開かなかった。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The door closes. Nobody opens the next paper until the footsteps have faded.
リクは本を｜支えて《ささえて》いた白い紙を抜く。｜折り《おり》目を直し、最後のページにはさんだ。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Riku takes the blank support sheet from beneath the book, straightens its fold and slips it into the last page.
紙を持つ手は、来た時より｜温かい《あたたかい》。ジンは｜上着《うわぎ》のぬれたすそを、もう一度ひざから上げた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Their hands are warmer now. Jin lifts the wet hem of his coat away from his knees once more.
-> card

= card
作り手が、｜端《はし》の紙を一つ｜折る《おる》。｜屋根《やね》の上の生き物をかたどった、小さな｜型紙《かたがみ》だ。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: The maker folds a scrap, a little stencil shaped like a creature on a roof.
これは、この店で作った絵。持っていく？　仕事の紙とは、別のページにしてね。 # speaker: maker # expr: smile # bg: nagoya_frame_bench # en: This is a design made here. Would you like it? Keep it on a separate page from the job papers.
｜名古屋城《なごやじょう》の｜屋根《やね》の｜鯱《しゃち》は、水を｜呼《よ》び、火を｜防ぐ《ふせぐ》と考えられていた。この店の｜型紙《かたがみ》は、｜物語《ものがたり》の中の作り物だ。 # yokai: shadow_roof_stencil # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Nagoya Castle's roof creatures were believed to summon water against fire. This workshop stencil is fictional.
リクは新しいページへ、紙をはさむ。紙の下の白い所に、小さく「｜工房《こうぼう》でもらう」と書いた。 # speaker: narrator # expr: neutral # bg: nagoya_frame_bench # en: Riku slips it into a fresh page and writes "Received at the workshop" in the margin.
時計が｜鳴る《なる》。作り手が｜戸《と》の｜札《ふだ》を｜裏《うら》に返すまで、トキは紙の｜角《かど》が｜乾く《かわく》のを待った。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The clock sounds. Toki waits for the paper corners to dry as the maker turns the sign.
-> chapter_end

= chapter_end
次は東京。ジンは｜裏板《うらいた》を｜包み《つつみ》直し、ウタは仕事の｜控え《ひかえ》を、｜袋《ふくろ》の外のポケットへ入れる。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Next is Tokyo. Jin rewraps the backs, and Uta puts the job copies in the sleeve's outer pocket.
雨の下で、トキが先に歩き出す。｜親指《おやゆび》はもう、｜袋《ふくろ》のふちを｜押し《おし》ていない。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Toki steps into the rain first. Her thumb has stopped pressing the sleeve's edge.
-> END

=== function check_link(a, b) ===
~ return won && ((a == "注文書" && b == "返却品の受領控え") || (a == "返却品の受領控え" && b == "注文書"))
