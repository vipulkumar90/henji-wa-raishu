LIST clues = 拍手の写真, 進行表
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR hat_source = ""
VAR bow_source = ""
VAR won = false
-> v2_hibikino

=== v2_hibikino ===
-> opening

= opening
白い｜布《ぬの》の上で、紙のかっぱが頭を下げる。曲がった｜小指《こゆび》が、上がる時に一度止まる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: A paper kappa bows on the white cloth. On the way up, its bent little finger catches for a moment.
トキが笑ってほしかった所で、客の一人が笑う。少し遅れて、店いっぱいの｜拍手《はくしゅ》になる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Someone laughs exactly where the cutter hoped they would. A moment later the whole café is clapping.
ジンは買った｜額《がく》を持ち上げる。光の中の小指が、｜四角《しかく》の中に入る。 # speaker: narrator # expr: neutral # bg: cg_shadow_bow # en: Jin lifts the frame he bought into the light. For a moment the little finger fits inside its rectangle.
これなら、待っているお客にも見える。店の壁に、もうフックをつけたんだ。 # speaker: jin # expr: neutral # bg: cafe_night # en: Customers could see this while they wait. I've already put a hook in the wall at my shop.
光が消える。ジンの指が、額のまん中を通る。向こうに自分の上着が見える。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The light goes out. Jin puts a finger through the middle of the frame. He can see his own coat through it.
｜裏《うら》の板が外れ、台の角をすべる。ウタが手を出す。ジンも同じ角に手を出す。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The backing board comes loose and slides over the edge of the counter. Uta and Jin both reach for the same corner.
空ですよね。私が包んだ時の話を、先に聞いてください。 # speaker: uta # expr: serious # bg: cafe_night # en: It's empty, yes. Please hear what happened when I packed it before you decide anything.
でも、今そこにいた。トキさんの人形と、同じ所で指が止まった。 # speaker: jin # expr: serious # bg: cafe_night # en: But it was there just now. The finger caught in the very same place as Toki's rehearsal puppet.
見えたことと、包んだことを、一つの話にしないで。板が落ちます。 # speaker: uta # expr: serious # bg: cafe_night # en: Please don't put what you saw and what I packed into one story yet. The board is falling.
* [僕が持ちます。ここ、僕の名前でしょう。 # en: Jin · I'll hold it. That's my name here, isn't it?]
    ~ lead = "jin"
    -> caught
* [私が持ちます。角を折らないで。 # en: Uta · I'll hold it. Don't bend the corner.]
    ~ lead = "uta"
    -> caught

= caught
{lead == "jin":
    僕が持ちます。ここ、僕の名前でしょう。 # speaker: jin # expr: neutral # bg: cafe_night # en: I'll hold it. That's my name here, isn't it?
- else:
    私が持ちます。｜角《かど》を折らないで。 # speaker: uta # expr: neutral # bg: cafe_night # en: I'll hold it. Don't bend the corner.
}
板は二人の手の間で止まる。名前の紙が、雨のついた指に少しだけくっつく。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The board stops between their hands. Its name label sticks for a moment to a finger wet with rain.
奥で、センが｜給料《きゅうりょう》を入れる小さな｜封筒《ふうとう》を数えている。客の最後の上着が戸口を通る。 # speaker: narrator # expr: neutral # bg: cafe_night # en: At the back Sen counts small wage envelopes. The last guest's coat passes through the doorway.
お待たせしております。お話は台で｜伺《うかが》います。紙も、そこへお持ちください。 # speaker: sen # expr: serious # bg: cafe_night # en: Thank you for waiting. I'll hear you at the counter. Please bring your papers there as well.
セン、帰る人の分を先に。こちらには、私がいるから。 # speaker: fusa # expr: serious # bg: cafe_night # en: Sen, see to the people leaving first. I'll stay here with these two.
フサは｜半月形《はんげつがた》の｜帽子《ぼうし》を直す。紙を置く所だけ、もう一度ふく。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Fusa adjusts her half-moon visor and wipes the part of the counter where the papers will go once more.
陸さん、お願いした｜帳面《ちょうめん》は？　今日は、ここで使いたいの。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Riku, did you bring the claim book I asked for? I'd like to use it here tonight.
はい。帳面の｜背《せ》の｜布《ぬの》が、まだ少しかたいですね。開いたままにしておきます。 # speaker: riku # expr: neutral # bg: cafe_night # en: Yes. The cloth spine is still a little stiff from drying after the wash. I'll keep it open for you.
｜陸《りく》はスプーンを包んだ布を横へ動かす。帳面には番号と、直すための｜空白《くうはく》がある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Riku moves his spoon roll aside. There are numbered spaces in the book, with room beside each for corrections.
空の｜額《がく》についての申し出は、二十時。この｜時刻《じこく》だけ、先に書くね。 # speaker: fusa # expr: neutral # bg: cafe_night # en: The complaint about the empty frame came at twenty hundred. I'll put down the time before we go any further.
出す｜報告《ほうこく》に写真をつけたいの。今夜何があったか、明日も読めるように。 # speaker: fusa # expr: neutral # bg: cafe_night # en: I want to attach photographs to the stage report, so someone reading it tomorrow can see what happened tonight.
ジンの手の下で、板が小さく鳴る。ウタは角に布を当てて、台へ下ろす。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The board gives a little creak under Jin's hand. Uta pads its corner with a cloth before they lower it onto the counter together.
｜裏《うら》に名前をつける時は、うれしかった。売れたら、最後まで仕事ができたと思って。 # speaker: uta # expr: neutral # bg: cafe_night # en: I was pleased when I put the name on the back. I thought a sale meant I'd managed to finish my part of the work.
買う時も、終わりだと思った。家に持って帰って、｜掛ける《かける》ことしか考えてなかった。 # speaker: jin # expr: neutral # bg: cafe_night # en: I thought buying it was the end too. All I was thinking about was carrying it home and hanging it on the wall.
フサの｜鉛筆《えんぴつ》が、二人の間に置かれる。帳面の最初の行は、まだ空いている。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Fusa puts the pencil between them. The first line in the claim book is still open; neither person's worry has been written as a finding.
-> setup

= setup
トキは｜練習用《れんしゅうよう》の｜紙人形《かみにんぎょう》の｜角《かど》を持つ。そこだけ、細い紙が重ねてある。指で持っても曲がらない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Toki lifts a practice cut-paper figure by a reinforced corner. The extra strip there keeps it from bending under her fingers.
うちでは、｜作品《さくひん》のもとになる切り紙を｜原画《げんが》と呼ぶ。今持っているのは練習用。｜額《がく》は外側。｜裏《うら》の板も別の物。 # speaker: toki # expr: neutral # bg: cafe_night # en: Our company calls its cut-paper master the original. This one is for practice. The frame goes around it. The removable back is a separate object too.
品物の名前と番号の表を見るよ。「K-06　原画」。数を調べる紙は、今ここにはない。 # speaker: toki # expr: neutral # bg: cafe_night # en: Here is the stock key: K-06, original. The paper that counts the load isn't here at the café tonight.
ウタが額を立て、板を横に置く。物の名前が、手の動きに合わせて分かれる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Uta stands the frame up and lays the backing board beside it. Their names separate as her hands separate the objects.
先に、売る時のきまりを出します。うちの会の紙です。ほかの店の話ではありません。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Let's put up the company's terms first. These are Paper Moon's own terms for tonight's show; they aren't rules for other shops.
｜代金《だいきん》、｜税込《ぜいこみ》、｜予約金《よやくきん》。言葉を読んでから、表を見る。「代金（税込） 八千円／予約金 二千円（代金の一部）」 # speaker: fusa # expr: neutral # bg: cafe_night # en: Fusa reads the price notice aloud. The figures and labels remain on the paper, in the same type throughout.
｜予約金《よやくきん》は、先に払う｜代金《だいきん》の一部です。お茶の会の｜予約《よやく》でも、同じ言葉を使います。 # speaker: fusa # expr: neutral # bg: cafe_night # en: A reservation payment is part of the price paid in advance. We use the same word for our separate tea gathering.
｜入金《にゅうきん》、｜別途《べっと》、｜記録《きろく》。次の紙も読む。「取り置きのみ。ご入金は別途記録します。」 # speaker: fusa # expr: neutral # bg: cafe_night # en: She reads a second notice. A hold is recorded separately from any payment; both papers can be examined in their own right.
｜取り置き《とりおき》は、品をよけて待つ約束。たとえば、明日の｜茶葉《ちゃば》の｜袋《ふくろ》です。 # speaker: fusa # expr: neutral # bg: cafe_night # en: A hold means setting something aside while it waits, like a bag of tea a customer will collect tomorrow.
約束の紙と、お金の紙を、同じ｜欄《らん》にしない。間違えたら、ここに直します。 # speaker: fusa # expr: serious # bg: cafe_night # en: We give a promise and a payment separate spaces in this book. If we make a mistake, there's room here to correct it.
「引き渡すまで、保管は制作側」。こちらも読んでおきます。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Fusa reads the custody notice too, leaving it pinned beside the other terms for anyone to examine later.
｜引き渡す《ひきわたす》、｜保管《ほかん》、｜制作側《せいさくがわ》。むずかしい所は、声に出してゆっくり。 # speaker: fusa # expr: neutral # bg: cafe_night # en: She takes the three unfamiliar expressions slowly: hand over, safekeeping, and the production side. Nobody has to hurry through the notice.
お金の申し出は、売った人の台へ。センの名前も、ここに出しておきます。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Financial complaints go to the sales desk. I'll leave Sen's name on the notice so nobody has to guess whose desk that is.
戸口に、お茶を飲み終えた客が戻る。台に五百円の｜硬貨《こうか》を置く。 # speaker: narrator # expr: neutral # bg: cafe_night # en: A guest who has finished a four-hundred-and-thirty-yen tea comes back to the till and puts down a five-hundred-yen coin.
お茶は四百三十円でございます。｜領収書《りょうしゅうしょ》は、ご入り用でしょうか。 # speaker: sen # expr: neutral # bg: cafe_night # en: Your tea is four hundred and thirty yen. Would you like a receipt? Sen uses the same careful courtesy with a familiar guest.
センは七十円を客の手に置く。客は小さい硬貨を数えて、うなずく。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Sen puts seventy yen into the guest's palm. The guest counts the smaller coins and nods before taking them away.
｜お預り《おあずかり》五百円／｜お釣《おつり》七十円 # speaker: sen # expr: neutral # bg: cafe_night # en: Sen reads the two till labels from the tea slip. The coins have already moved between the customer's hand and his.
客が帰ると、フサはその紙をお茶の箱へ戻す。今夜の品の紙とは重ねない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: When the guest leaves, Fusa files that slip with the tea papers. It stays separate from the papers for tonight's sale.
もう一つ、明日の茶葉の｜注文《ちゅうもん》です。同じ人の分が、二枚あります。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Here is another unrelated job, tomorrow's tea order. There are two papers for the same customer to compare.
お茶の紙は、向きを変えて置く。いつも同じ場所に、同じ言葉があるわけではない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Fusa turns the practice slips around as she lays them out. The labels need reading; they won't always appear in the same places on a paper.
「茶葉をお取り置きします」。こちらは、袋をよけて待つ紙です。 # speaker: sen # expr: neutral # bg: cafe_night # en: One says that I will hold the tea. That records the promise to set the bag aside while it waits.
「茶葉の代金を｜頂戴《ちょうだい》しました」。こちらは、お金を受け取って書いた紙です。 # speaker: sen # expr: neutral # bg: cafe_night # en: The other acknowledges that I received the price of the tea. I wrote it when the customer paid.
｜頂戴《ちょうだい》する、は受け取る時の言い方です。｜控《ひか》えは、私の所にも残します。 # speaker: sen # expr: neutral # bg: cafe_night # en: That is my courteous expression for receiving something. I keep a counterpart of each paper in my own file as well.
私もお茶の｜控え《ひかえ》を持つけれど、センの分はセンの所。字を写す人は、一人ではないの。 # speaker: fusa # expr: neutral # bg: cafe_night # en: I have the café's tea copies, but Sen keeps his own file. Several people handle the company's paperwork; no single hand writes every copy.
｜荷造《にづく》りは、運ぶ物を包む仕事。ウタは自分の短い｜袖《そで》を、一度引っぱる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Packing is the work of wrapping things for their journey. Uta tugs at her short sleeve before she brings her printed credit into the light.
ウタは新しい｜番組表《ばんぐみひょう》を出す。「荷造り　ウタ」の横に、鉛筆の「？」がある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Uta brings out the printed program. A pencilled question mark sits beside her packing credit, the first paid credit she has had.
これが、私の仕事の名前です。小さくしないで、ほかの人と同じ字で残したい。 # speaker: uta # expr: serious # bg: cafe_night # en: This is the name of my work. I want it to stay here, in the same size of type as everyone else's.
まだ消さないよ。誰が何をしたか、紙ごとに確かめよう。 # speaker: fusa # expr: serious # bg: cafe_night # en: We won't erase it while we're still checking. Let's find out what each person did, one paper at a time.
ジンは上着の内側を押さえる。店に置いた｜家賃《やちん》の袋と、そこに重ねた紙を思い出す。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Jin presses the inside of his raincoat. He thinks of his rent envelope and the shop papers folded with it, both left at his shop.
家賃の分から、八千円を出しました。言うのが、ちょっと恥ずかしくて。 # speaker: jin # expr: embarrassed # bg: cafe_night # en: I took eight thousand yen out of what I'd put aside for rent. I've been embarrassed to say where it came from.
フックの下に椅子を置くつもりだった。お客が一人、待てるように。 # speaker: jin # expr: neutral # bg: cafe_night # en: I meant to put a chair below the hook. There'd be somewhere for one customer to sit and wait at my shop.
フサは片づけの｜皿《さら》を集める。ウタが商品を数え、ジンが手袋を二つずつ合わせる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Fusa collects the dishes from the tables. Uta counts the shop goods while Jin pairs the gloves used for cleaning.
皿は四枚。売店の商品は五点。手袋は六組。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Four plates, five shop items, six pairs of gloves. Fusa records the different counts as each unrelated group is put away.
皿は｜棚《たな》へ。商品は箱へ。左右の手袋を合わせたら、ここの片づけは終わり。 # speaker: uta # expr: neutral # bg: cafe_night # en: Plates on the shelf, goods in their box, gloves in pairs. That finishes this table; we can clear a different space for the photographs.
最後の皿が消えた台に、乾いた｜布《ぬの》が広がる。雨の音が、また聞こえる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: With the last plate put away, a dry cloth is spread on the empty counter. You can hear the rain again.
数えた物は、もうしまった。台の上には、今から読む紙のための場所がある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Everything from the clearing-up count is put away. The space left on the counter belongs to the photographs and the papers they are about to read.
-> rehearsal

= rehearsal
トキが、｜稽古《けいこ》を全部写した｜記録《きろく》を開く。最初から最後まで、切っていない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Toki opens the full rehearsal recording. You can inspect it from beginning to end, with neither of its movements cut out.
これを｜再生《さいせい》する機械に入れる。読みこんだら、使う所を選ぶ。 # speaker: toki # expr: neutral # bg: cafe_night # en: I load the recording into the playback system. Loading it makes the take available; the operator still selects what runs.
紙のかっぱが｜帽子《ぼうし》を上げる。次に、体を前へ曲げる。どちらでも、｜小指《こゆび》が止まる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: In the recording the kappa raises its hat, then bends forward. The same crooked little finger catches during each movement.
最初の名前は「帽子」。次は「｜一礼《いちれい》」。頭を下げる、おじぎのこと。 # speaker: toki # expr: neutral # bg: cafe_night # en: Toki names the two rehearsal poses: the hat movement, then a single bow. She says the formal name aloud as she labels the take.
稽古の人形も、ここにある。曲がった指が、二つの動きで同じように止まる。 # speaker: toki # expr: neutral # bg: cafe_night # en: The rehearsal puppet is here too. Its bent finger can catch during both movements, just as it does in the recording.
ジンとウタは｜布《ぬの》の同じ側に立つ。今夜も、二人は客の側から｜両方《りょうほう》の形を見た。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Jin and Uta stand on the audience side of the cloth. Tonight both of them watched both poses from that side.
トキは記録を最初に戻す。止める所は、自分で選べる。待っても、先には進まない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Toki returns the full recording to its beginning. You can choose where to freeze it, and a still won't advance while you take time to read.
帽子の場面もおじぎも、幕の裏で人が動かしたよ。 # speaker: jin # expr: neutral # bg: cafe_night # en: Jin gives his account. Both people watched the whole sequence; each is describing what they believe they saw from the audience side.
帽子の場面もおじぎも、映像を流したのよ。 # speaker: uta # expr: neutral # bg: cafe_night # en: Uta gives her account. Both people watched the whole sequence; each is describing what they believe they saw from the audience side.
指が同じに見えたのは本当。でも、僕の言い方まで本当か、紙と比べて。 # speaker: jin # expr: neutral # bg: cafe_night # en: The finger really did look familiar to me. But please compare my account with the written record before you use it.
私も、読みこむ所を見た。そこから先を、見たことにしているかもしれない。 # speaker: uta # expr: neutral # bg: cafe_night # en: I saw the recording being loaded. I may be treating what I assumed after that as something I actually watched.
二人とも、同じ所へ座って。写真は、選んだ人ではない方が持っていて。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Sit here together. Whoever isn't reading can hold the photographs. We'll use the same papers whichever person has the pencil.
写真は客の席から見た形を写した白黒の図。周りは、白い布の｜四角《しかく》で切れている。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The exhibits use tight monochrome pose drawings based on the audience view. Each image ends at the rectangle of the cloth.
読む人が｜鉛筆《えんぴつ》を取る。向かいの人が写真の｜両端《りょうはし》を持ち、文字の場所を空ける。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The chosen reader takes the pencil. Across the book, the other person holds the photographs by their edges, leaving a clear place for the marks.
私が覚えていることも、紙に書いたことと比べて。私の顔を見て決めなくていい。 # speaker: toki # expr: neutral # bg: cafe_night # en: Compare what I remember with the written record too. You don't have to decide by watching my face; everyone can read the same completed cue.
二つの動きを止めて、書いてから、｜根拠《こんきょ》の紙をつけて。一つずつの答え合わせはしません。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Freeze both poses, mark your complete draft, then attach a paper to the claim. We'll consider the whole report together.
-> exhibits

= exhibits
写真につける｜印《しるし》は、｜帽子《ぼうし》「{hat_source}」、｜一礼《いちれい》「{bow_source}」。まだ｜提出《ていしゅつ》していない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Read the cue before marking the photographs.
+ [写真と記録を見る # en: Inspect]
    -> evidence
+ [帽子の形を止める # en: Freeze]
    -> hat
+ [一礼の形を止める # en: Freeze]
    -> bow
+ [報告を出す # en: Submit]
    -> proof

= evidence
〖拍手の写真〗。白い｜布《ぬの》に、頭を下げた形。周りに手や機械は写っていない。 # clue: 拍手の写真 # speaker: narrator # expr: neutral # bg: cafe_night # en: Inspect
｜拍手《はくしゅ》という字は、手をたたく音の名前。 # speaker: toki # expr: neutral # bg: cafe_night # en: 拍手 = applause
〖進行表〗。今夜の｜実施《じっし》の｜印《しるし》は「✓」。書いた予定だけではない。 # clue: 進行表 # speaker: narrator # expr: neutral # bg: cafe_night # en: Inspect
「帽子のあと、一礼だけ再生」。横に、終わったことを示す印がある。 # speaker: toki # expr: neutral # bg: cafe_night # en: Inspect
この進行表は、二つの場面について書いた物。今夜は、この紙のとおりに行った。 # speaker: toki # expr: neutral # bg: cafe_night # en: Inspect
各場面は、手で動かすか、｜記録《きろく》を使うかのどちらか。同時にはしないきまり。 # speaker: toki # expr: neutral # bg: cafe_night # en: Inspect
｜帽子《ぼうし》の図にも｜一礼《いちれい》の図にも、｜小指《こゆび》の曲がりがある。図の外は見えない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Inspect
紙を写してもよいですか。｜許可《きょか》をいただいたら、番号をつけて、｜両方《りょうほう》残します。 # speaker: riku # expr: neutral # bg: cafe_night # en: Inspect
+ [台へ戻る # en: Inspect]
    -> exhibits

= hat
｜帽子《ぼうし》の形を止める。急がなくていい。どちらの｜印《しるし》も、何度でも書き直せる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Freeze
+ [手で動かした場面 # en: Mark]
    ~ hat_source = "手で動かした場面"
    -> exhibits
+ [映像を流した場面 # en: Mark]
    ~ hat_source = "映像を流した場面"
    -> exhibits

= bow
｜一礼《いちれい》の形を止める。急がなくていい。どちらの｜印《しるし》も、何度でも書き直せる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Freeze
+ [手で動かした場面 # en: Mark]
    ~ bow_source = "手で動かした場面"
    -> exhibits
+ [映像を流した場面 # en: Mark]
    ~ bow_source = "映像を流した場面"
    -> exhibits

= proof
｜帽子《ぼうし》「{hat_source}」、｜一礼《いちれい》「{bow_source}」。この二つの｜印《しるし》と、選ぶ紙を一緒に出す。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Submit
この｜拍手《はくしゅ》の写真なら、｜原画《げんが》が｜舞台《ぶたい》にあった｜根拠《こんきょ》にできるのでは。 # contradiction: stage_claim # speaker: fusa # expr: neutral # bg: cafe_night # en: Submit
+ [根拠をつけて提出する # en: Submit # present: stage_claim]
    -> check_report
+ [出す前に見直す # en: Inspect]
    -> exhibits

= check_report
{hat_source == "手で動かした場面" && bow_source == "映像を流した場面" && submitted_clue == "進行表" && present("進行表"):
    ~ won = true
    -> accepted
- else:
    ~ hat_source = ""
    ~ bow_source = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
ランプが冷える間、フサはガラスについた雨をふく。二つの｜印《しるし》と、つけた紙を外す。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The lamp has warmed up again.
ランプがまた温まる。写真と｜進行表《しんこうひょう》は、同じ所に置いてある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The lamp has warmed up again.
+ [台からやり直す # en: Inspect]
    -> exhibits

= accepted
二つの図に印が入る。帽子は手で動かした場面。一礼は映像を流した場面。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The complete report marks the hat as live and the bow as playback. Both marks and the attached cue have been accepted together.
「あと」は順番。「だけ」は｜範囲《はんい》を決めている。｜再生《さいせい》したのは、｜一礼《いちれい》の所。 # speaker: toki # expr: neutral # bg: cafe_night # en: The cue gives an order, then restricts what was played. It names both poses, but limits playback to the bow.
名前が二つあるから、二つとも流したと思った。私は、そこを読み飛ばしたのね。 # speaker: uta # expr: neutral # bg: cafe_night # en: I saw two pose names and treated both as playback. I skipped the little word that tells us how much of the take ran.
僕も、指の曲がりから決めていた。同じ形なら、同じ物だと思って。 # speaker: jin # expr: neutral # bg: cafe_night # en: I decided from the crooked finger. I treated a matching shape as proof that the same physical object was there.
この写真を、「｜原画《げんが》が｜舞台《ぶたい》にあった」という｜根拠《こんきょ》から外します。写真は捨てません。 # speaker: fusa # expr: serious # bg: cafe_night # en: I'll withdraw the bow photograph as evidence that the master was onstage. We'll keep the photograph itself with the corrected report.
｜帽子《ぼうし》の時は手で動かした。でも、｜稽古《けいこ》の人形でも、その形は作れる。 # speaker: toki # expr: neutral # bg: cafe_night # en: The hat movement was live. Even so, the rehearsal puppet could have made that silhouette. It doesn't establish where K-06 was.
原画の場所も、買った人も、この写真からは決めない。次の紙がいるね。 # speaker: fusa # expr: neutral # bg: cafe_night # en: We can't use the bow to identify the master, its location, or a buyer. Those findings will need other papers.
陸は外した写真を、｜報告《ほうこく》と同じ｜袋《ふくろ》に入れる。｜余白《よはく》に、直した日を書きこむ。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Riku files the withdrawn photograph in the same sleeve as the report. He dates the correction in the space left beside it.
写真が間違いなのではなくて、つけた説明を直すのね。そこも残しておこう。 # speaker: fusa # expr: neutral # bg: cafe_night # en: The photograph itself isn't mistaken. It's the explanation we attached that needs correcting. Let's preserve that distinction in the report as well.
ウタは写真の端から指を離す。指の下にあった白い場所へ、ジンが日付を書く。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Uta lifts her fingers from the photograph's edge. Jin writes the date in the white space they were covering. They can both see the correction now.
僕の言い方も残してください。あとで、最初から知っていたようには書きたくない。 # speaker: jin # expr: neutral # bg: cafe_night # en: Keep what I first said too, please. When I read this later, I don't want the page to make it look as if I knew all along.
私の分も。読みこんだ所までは見た。その先は、紙で直したと書いて。 # speaker: uta # expr: neutral # bg: cafe_night # en: Mine too. I did see the recording loaded. Please write that I corrected what I assumed after that by reading the cue with everyone here.
お二人の｜印《しるし》のまま、写します。元の紙を持ち帰る方の名前は、ここへお願いします。 # speaker: riku # expr: neutral # bg: cafe_night # en: I'll copy the report with your marks intact. Please write here who needs to take the original home when we're finished.
陸は｜帳面《ちょうめん》を回す。｜鉛筆《えんぴつ》の先は、読んだ人の手の方を向いている。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Riku turns the book around. The pencil rests on the reader's side, beside the space where the finding belongs.
-> booth

= booth
トキが｜幕《まく》の｜裏《うら》の戸を開ける。今はじめて、客の席から見えない所へ入る。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Toki opens the booth. Only now do you step into the part of the setup that couldn't be seen from the audience seats.
手で動かす時は、こちらの灯り。｜投影《とうえい》の口は閉める。 # speaker: toki # expr: neutral # bg: cafe_night # en: For a live movement the puppeteer works behind the cloth with this lamp. The projector is shuttered while that happens.
｜記録《きろく》を流す時は、その灯りを切る。人は光の道から外れる。 # speaker: toki # expr: neutral # bg: cafe_night # en: For playback the live lamp is cut and the operator stands clear of the projection beam. Toki demonstrates the separate positions.
ウタが二つの位置に手を置く。どちらの仕事にも、動かす手と、待つ手がある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Uta lays a hand at each station. Both kinds of work involve a hand that moves and another that has to wait.
｜仕組み《しくみ》を見たからって、今夜の｜原画《げんが》の場所まで見たことにはならないよ。 # speaker: toki # expr: serious # bg: cafe_night # en: Seeing how the setup works doesn't mean we've seen where the master was tonight. Keep the demonstration separate from that question.
センは空になった｜封筒《ふうとう》をそろえる。フサは番組表の｜疑問符《ぎもんふ》を、そのまま残す。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Sen squares the empty envelopes. Fusa leaves the question mark on the program for the later inquiry; nobody turns it into a verdict tonight.
｜支払い《しはらい》の紙は、私の分もお見せします。今夜の写真だけで終わらせません。 # speaker: sen # expr: serious # bg: cafe_night # en: I'll show you my own sales papers too. I won't ask you to close the matter on the strength of tonight's photograph.
｜小倉《こくら》で、荷物を送り出した時の紙を開こう。｜額《がく》の裏も、｜両方《りょうほう》持っていく。 # speaker: toki # expr: neutral # bg: cafe_night # en: In Kokura we'll open the papers from the maker's dispatch. Bring both removable backs along so we can examine them together.
原画と額は、同じ旅をしたとは限らない。約束の紙も、お金の紙も、別にたどろう。 # speaker: fusa # expr: serious # bg: cafe_night # en: A master and a frame needn't have travelled together. We'll follow each of them, and follow the promises and payments on their own papers too.
トキは長い｜袖《そで》をたたむ。ウタの｜手首《てくび》の｜輪《わ》が、板を包む｜布《ぬの》の下から出てくる。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Toki folds back her long flat sleeve. One of Uta's wrist loops slips out from under the cloth being wrapped around the loose backing board.
陸さん、元の写真は私が預かる。お二人には、同じ物を一組ずつ。 # speaker: fusa # expr: neutral # bg: cafe_night # en: Riku, I'll keep the original photograph with the café report. Give each of them the same set of copies so nobody has to rely on someone else's account.
はい。文字を確かめてから、お渡しします。ぬれない｜袋《ふくろ》も、ここにあります。 # speaker: riku # expr: neutral # bg: cafe_night # en: Yes. Please check the lettering before I hand them over. There are dry sleeves here too; the copies can travel without their ink getting wet.
フサはきまりの紙の｜角《かど》を折る。ぬれた指でも、明日はそこから開ける。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Fusa folds a corner of the posted terms. A damp thumb will be able to lift them there tomorrow without tearing the edge.
-> insert

= insert
窓の外の赤い色が、雨の向こうへ遠くなる。トキは｜帳面《ちょうめん》に、小さな紙をはさむ。 # speaker: narrator # expr: neutral # bg: wakato_dusk # en: The red beyond the window recedes into the rain. Toki tucks a small paper illustration into the claim book before it closes.
前の｜河童《かっぱ》のカードに、これを足して。私が切った指。曲げたままでいい。 # speaker: toki # expr: neutral # bg: wakato_dusk # en: Add this to the earlier kappa card. It's the finger I cut for our fictional show. Leave the little bend in it.
｜火野葦平《ひのあしへい》の『｜石と釘《いしとくぎ》』では、｜山伏《やまぶし》が二組の河童を｜高塔山《たかとうやま》の下に閉じこめる。 # speaker: narrator # expr: neutral # bg: wakato_dusk # en: In Hino Ashihei's Stone and Nail, a mountain ascetic seals two rival bands of kappa beneath Takatōyama.
この曲がった指は、トキが作ったお話の絵。昔の話にあった指ではない。 # note: paper_kappa # speaker: narrator # expr: neutral # bg: wakato_dusk # en: This crooked paper finger is Toki's fictional addition to the existing card. It is an illustration from Paper Moon, not a detail from the older tale.
紙の指は、帳面の外へ少し出る。閉じても、今夜読んだページが分かる。 # speaker: narrator # expr: neutral # bg: wakato_dusk # en: The paper finger sticks a little way out of the closed book. It marks tonight's page without anybody having to turn down the corner of an exhibit.
フサはその指を押しこまない。台に置いた｜帽子《ぼうし》の横へ、帳面をそっと寝かせる。 # speaker: narrator # expr: neutral # bg: wakato_dusk # en: Fusa leaves the little finger where it is and lays the book carefully beside her folded visor. It can keep its crooked shape until tomorrow.
-> chapter_end

= chapter_end
ジンは｜裏《うら》の板を、｜盆《ぼん》のように｜水平《すいへい》に持つ。ウタが、上に写真の｜袋《ふくろ》を置く。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Jin carries the backing board level as a tray. Uta lays the sleeve of photographs on it so the corrected report stays flat.
｜角《かど》は、まだ折れていない。名前の紙も、元の大きさのままついている。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The corner hasn't bent. The label is still there at its original size, and nobody has scraped either person's name away.
明日は数を見よう。今日は、見えた形を紙に戻せたから。 # speaker: uta # expr: neutral # bg: cafe_night # en: Tomorrow we'll look at the count. Tonight we managed to put what we saw back into a report we can correct.
フックは、そのままにしておく。何を｜掛ける《かける》かは、まだ決めなくていい。 # speaker: jin # expr: neutral # bg: cafe_night # en: I'll leave the hook in the wall. I don't have to decide tonight what will hang there when this is finished.
｜帳面《ちょうめん》が閉じる。板の上には、光の代わりに、持ち帰れる紙の重さがある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The claim book closes. On the board, where Jin tried to catch a shadow, there is now the weight of papers someone can take home.
-> END

=== function check_link(a, b) ===
~ return won && ((a == "拍手の写真" && b == "進行表") || (a == "進行表" && b == "拍手の写真"))
