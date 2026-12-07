LIST clues = 横の入口, けったのかご, とわの日記の二枚, かごの絵図, 六号の出席票, 道具袋の目録
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_msg = false
VAR saw_diary = false
VAR saw_sketch = false
VAR w_word = ""
VAR w_leaf = ""
VAR w_support = ""
VAR traced = false
VAR saw_strip = false
VAR saw_cat = false
VAR w_memo = ""
-> v1_nagoya

=== v1_nagoya ===
-> arrive

= arrive
｜大須《おおす》の｜商店街《しょうてんがい》。屋根のあるアーケードの下で、細い道がいくつも交わっている。｜揚《あ》げ｜物《もの》の｜匂《にお》いと、人の声。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Ōsu. Beneath the covered arcade, narrow lanes cross one another. A smell of fried food, and the sound of voices.
｜角《かど》の｜八百屋《やおや》の横に、細い入口がある。｜柱《はしら》に、手書きの紙。〖横の入口〗　荷物の人は、こちら。 # clue: 横の入口 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Beside the greengrocer on the corner there is a narrow doorway. On a pillar hangs a handwritten sign. Side entrance. Parcel people, this way.
表の入口は、お客さん用ですね。荷物の受け渡しは、横の入口から、だそうです。 # speaker: riku # expr: neutral # bg: nagoya_arcade # en: The front doorway is for shoppers. Parcels are handed over at the side entrance, so they say.
{lead == "ito":
    横の入口、ね。迷子になりそうな町やね。まめ、はぐれんでよ。 # speaker: ito # expr: smile # bg: nagoya_arcade # en: Side entrance, is it. This looks like a town where you could easily get lost. Mame, don't wander off, now.
- else:
    地図の入口とは、ちがいますね。｜張《は》り紙を信じて、進みましょう。 # speaker: sumi # expr: neutral # bg: nagoya_arcade # en: That is not the entrance on the map. Let's trust the sign and go in.
}
入口の奥は、八百屋の｜裏庭《うらにわ》。台の上にみかんの箱が｜積《つ》んであって、その横に、布をかけたかごが二つ並んでいる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Beyond the doorway is the greengrocer's back yard. Crates of mandarins are stacked on a stand, and beside them two covered baskets stand side by side.
布は、二つとも同じ｜柄《がら》。長くて、足もとまでたれている。何の上にのっているのかも、わからない。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Both cloths have the same pattern. They hang long, almost to the ground. You can't tell what either one is standing on.
陸が旅の箱をあけて、スプーン巻きと道具袋を出す。空になった箱の中で、ふたが小さく鳴る。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Riku opens the travelling case and takes out the spoon roll and the kit bag. In the emptied case the lid clinks softly.
奥から、ズボンのすそを片方だけ高くとめた女の人が、走ってくる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: From the back, a woman with one trouser cuff clipped high comes running.
とわだがね！　待っとったがね。箱は、あたしが運ぶ約束だったがや。 # speaker: towa # expr: smile # bg: nagoya_greengrocer # en: I'm Towa! I've been waiting for you. I promised to carry the case, didn't I?
空の箱です。先に、東京へお願いします。 # speaker: riku # expr: neutral # bg: nagoya_greengrocer # en: It's empty. Please send it ahead to Tokyo.
任せてちょう。軽いもんだがね。……ごめんなぁ、あたし、あと十分で、次の配達に行かなきゃあ。 # speaker: towa # expr: neutral # bg: nagoya_greengrocer # en: Leave it to me. It's light as anything. Sorry, though. In ten minutes I have to leave for my next delivery.
五杯目のカップは、朝のうちに出しといたでね。どこに入れたかは、メッセージに書いたがね。読んでちょう。 # speaker: towa # expr: neutral # bg: nagoya_greengrocer # en: I put the fifth cup out first thing this morning. Where I put it is in my message. Please read it.
あの、八重さんから、とわさんの日記を預かってきました。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: Excuse me. Yae gave us your diary to look after, Towa.
あっ、あたしの道のり日記！　ありがとさん。……ほんなら、こないだの朝の二枚だけ、｜抜《ぬ》いとくでね。読んだら、役に立つがね。 # speaker: towa # expr: surprised # bg: nagoya_greengrocer # en: Oh, my route diary! Thanks ever so much. Then I'll just pull out the two leaves from that morning the other week. You'll find them useful when you read them.
とわは、ひもをほどいて、｜帳面《ちょうめん》から紙を二枚ぬく。台の上に置いて、帳面は自分のかばんへ。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Towa unties the cord and slides two leaves out of the notebook. She lays them on the stand and tucks the notebook into her bag.
あたしは店先で荷をそろえとるで、出したら呼んでちょう！ # speaker: towa # expr: smile # bg: nagoya_greengrocer # en: I'll be out the front sorting parcels, so call me once you've got it out!
とわは空の箱をかかえて、もう走っていく。足音が、アーケードの音にまぎれる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Towa is already running off with the empty case in her arms. Her footsteps vanish into the noise of the arcade.
八百屋のおじさんが、箱の山のうしろから顔を出す。「その布、二枚ともうちのだでね。あとで返してちょう。」 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: The greengrocer pokes his head out from behind the crates. "Both of those cloths are mine, you know. Give them back afterwards, won't you?"
まめが砂糖つぼから出て、ぬれた指で、布のすみをそっとつまむ。布は、どちらも重たそうだ。 # speaker: mame # expr: neutral # bg: nagoya_greengrocer # en: Mame climbs out of the sugar bowl and gently pinches a corner of a cloth with a wet finger. Both cloths look heavy.
{lead == "ito":
    五杯目は、とわさんの番やね。ちゃんと読んで、確かめてから開けるけね。 # speaker: ito # expr: neutral # bg: nagoya_greengrocer # en: The fifth cup is Towa's turn. I'll read it all properly and be sure before I lift anything.
- else:
    布は、まだ取りません。読むものを、先に全部そろえます。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: I won't take a cloth off yet. Let's gather everything there is to read first.
}
-> exhibits

= exhibits
とわのメッセージと日記、それに絵図を、同じ台に広げる。布は、まだはずさない。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [とわのメッセージを読む # en: Inspect]
    -> msg
+ [日記の二枚を読む # en: Inspect]
    -> diary
+ [絵図を読む # en: Inspect]
    -> sketch
+ {saw_msg && saw_diary && saw_sketch} [線を引いて、たどる # en: Trace]
    -> word

= msg
｜澄《すみ》の電話に、とわからのメッセージ。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
朝、〖けったのかご〗に入れた。 # clue: けったのかご # speaker: towa # expr: neutral # bg: nagoya_greengrocer # en: 朝 = morning
メッセージは、それだけ。送った時刻は、今朝になっている。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
~ saw_msg = true
+ [台に戻す # en: Inspect]
    -> exhibits

= diary
〖とわの日記の二枚〗。同じ朝の、二枚の紙。どちらも、とわの字だ。 # clue: とわの日記の二枚 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
一枚目。けったをこいで｜坂《さか》を上った。帰りはパンクして、｜押《お》して帰った。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
二枚目。買い物かごを｜腕《うで》にかけて歩いた。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
どちらも日付は、先週の同じ朝。すみの「つかれ」の｜欄《らん》に、星がついている。一枚目は星四つ、二枚目は星二つ。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
~ saw_diary = true
+ [台に戻す # en: Inspect]
    -> exhibits

= sketch
とわの手書きの〖かごの絵図〗。裏庭の、かごの置き場だ。 # clue: かごの絵図 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
左の絵。輪が二つの乗り物。ハンドルの前に、かご。かごに、布がかかっている。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
右の絵。地面に立つ、市場の買い物かご。かごに、布がかかっている。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
二つの布は、柄も大きさも同じ。絵の下に、矢印と「横の入口」。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
~ saw_sketch = true
+ [台に戻す # en: Inspect]
    -> exhibits

= word
机の上に、｜鉛筆《えんぴつ》と白い紙。メッセージの言葉に｜下線《かせん》を引いて、日記へたどる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
「けったのかご」。どの言葉から、たどる？ # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [「けった」 # en: Trace]
    ~ w_word = "けった"
    -> leaf
+ [「かご」 # en: Trace]
    ~ w_word = "かご"
    -> leaf
+ [台を見直す # en: Inspect]
    -> exhibits

= leaf
「{w_word}」から、日記の一枚へ、線を引く。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [一枚目「けったをこいで坂を上った。帰りはパンクして、押して帰った。」 # en: Trace]
    ~ w_leaf = "一枚目"
    -> support
+ [二枚目「買い物かごを腕にかけて歩いた。」 # en: Trace]
    ~ w_leaf = "二枚目"
    -> support
+ [台を見直す # en: Inspect]
    -> exhibits

= support
次は「の」。かごから、そのかごを｜支《ささ》えているものへ、線を引く。絵図で選ぶ。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [ハンドルの前（左の絵） # en: Trace]
    ~ w_support = "ハンドルの前"
    -> proof
+ [地面（右の絵） # en: Trace]
    ~ w_support = "地面"
    -> proof
+ [台を見直す # en: Inspect]
    -> exhibits

= proof
引いた線は、「{w_word}」から「{w_leaf}」へ。「の」から「{w_support}」へ。布をはずす前に、手元の紙を一枚、みんなに見せる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
八百屋の声。「どっちでも、かごはかごだでね。早う布をはずしてちょう。」 # contradiction: basket # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [この紙を見せて、布をはずす # en: Unwrap # present: basket]
    -> check_trace
+ [はずす前に、線を引き直す # en: Trace]
    -> revise
+ [台を見直す # en: Inspect]
    -> exhibits

= revise
~ w_word = ""
~ w_leaf = ""
~ w_support = ""
-> word

= check_trace
{w_word == "けった" && w_leaf == "一枚目" && w_support == "ハンドルの前" && submitted_clue == "けったのかご" && present("けったのかご"):
    ~ traced = true
    -> served
- else:
    ~ w_word = ""
    ~ w_leaf = ""
    ~ w_support = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
布を一枚はずしかけたところで、八百屋が飛んでくる。「待て待て！　その布は、これから店先の野菜にかけるんだがね！」 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Both parcels are ready to trace again.
布はかけ直されて、かごは元のとおり。時計を見ると、五分たっている。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Both parcels are ready to trace again.
店先から、とわの声。「まだかぁ！　早う、出してちょう！」 # speaker: towa # expr: surprised # bg: nagoya_greengrocer # en: Both parcels are ready to trace again.
引いた線は、全部消えた。もう一度、台から。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Both parcels are ready to trace again.
+ [台からやり直す # en: Trace]
    -> exhibits

= served
布を、そっとはずす。出てきたのは、ハンドルの前の、小さな丸いかご。中に、手ぬぐいで｜包《つつ》んだものが一つ。 # speaker: narrator # expr: neutral # bg: cg_nagoya_basket # en: The cloth comes off. Under it is a small round basket in front of the handlebars, and inside it a bundle wrapped in a hand towel.
手ぬぐいの下は、白いカップ。持ち手の下に、「とわ」の札。うしろの地面に、輪が二つの、小さな影。 # speaker: narrator # expr: neutral # bg: cg_nagoya_basket # en: Under the towel is a white cup with a tag under the handle that reads Towa. On the ground behind it falls the small shadow of two wheels.
八百屋が、もう一枚の布も取っていく。「ありがとさん。これで野菜が守れるがね。」 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: The greengrocer collects the other cloth as well. "Thanks very much. Now I can protect my vegetables."
出た！　やっぱり、けったのかごだがね！ # speaker: towa # expr: surprised # bg: nagoya_greengrocer # en: There it is! Just as I said, the basket on the bicycle!
けったっていうのは、自転車のことだがね。名古屋では、そう言うんだわ。 # speaker: towa # expr: smile # bg: nagoya_greengrocer # en: That word means bicycle. That's what we call it in Nagoya.
坂を上って、帰りはパンクで押して帰ったのは、けったの方。買い物かごを、腕にかけて歩いたのは、八百屋の方だがね。 # speaker: towa # expr: neutral # bg: nagoya_greengrocer # en: The one I pedalled up the slope and pushed home with a flat tyre was the bicycle. The shopping basket I carried on my arm and walked with was from the greengrocer.
{lead == "ito":
    こいで、パンクして、押して帰った。……ああ、そっちの言葉やったんやね。「けったの」は、けったに付いとるかご、ってことか。 # speaker: ito # expr: smile # bg: nagoya_greengrocer # en: Pedalled, got a flat, pushed it home. Ah, so that was the word. The basket on the bicycle, then, that's what that means.
- else:
    「けった」は、日記の一枚目が説明していました。「の」は、そのかごが付いている乗り物を指していたんですね。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: The first diary leaf explained the word. So the particle was pointing at the vehicle the basket is fixed to.
}
日記は、どちらも本当の朝のことです。メッセージが指していたのは、そのうちの一つ、というわけですね。 # speaker: riku # expr: neutral # bg: nagoya_greengrocer # en: Both diary leaves are true accounts of that morning. The message was pointing at just one of them, wasn't it.
{lead == "ito":
    とわさん、どうぞ。五杯目よ。 # speaker: ito # expr: smile # bg: nagoya_greengrocer # en: Here you are, Towa. Your fifth cup.
- else:
    とわさん、五杯目です。どうぞ。 # speaker: sumi # expr: smile # bg: nagoya_greengrocer # en: Towa, your fifth cup. Please.
}
とわが、持ち手をにぎる。渡す手が、そっとはなれる。二つそろって、受け取りだ。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Towa takes the handle. The hand that was passing it eases away. With both together, it is a handover.
とわは手ぬぐいをほどいて、自転車のスタンドを立てる。台のすみに、どすんと腰をおろした。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Towa unwinds the hand towel, puts the bicycle's stand down, and drops heavily onto the corner of the platform.
陸の｜腰《こし》のスプーン巻きで、五本目のスプーンの輪が、すうっとかわく。まめが、指で小さく丸を作る。 # speaker: mame # expr: neutral # bg: nagoya_greengrocer # en: On the spoon roll at Riku's hip the damp ring under the fifth spoon dries away. Mame makes a small circle with a finger.
ほんとに、うみゃあ。坂のあとの一杯は、特別だがね。 # speaker: towa # expr: smile # bg: nagoya_greengrocer # en: Oh, that's good. A cup after a hill is something special.
-> kit

= kit
道具袋の口を、陸がほどく。いちばん上に、細長い紙が一枚。糸でも澄でも、すぐ読める。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
-> strip

= strip
〖六号の出席票〗。細長い紙に、短い字。 # clue: 六号の出席票 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
六号・朝番／発言①　陸　発言②　律 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
紙には、｜発言《はつげん》の番号と名前だけ。誰が何をしたのかは、書いていない。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
~ saw_strip = true
-> strip_talk

= strip_talk
これが、あの朝のもう一枚です。六号と朝番の印は、私のノートの見出しと同じです。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: This is the other half of that morning. The number six and the morning seal match the heading in my notebook.
①と②は、発言の番号です。仕事の名前ではありません。運ぶ人が①とは、限りません。 # speaker: sumi # expr: serious # bg: nagoya_greengrocer # en: The one and the two are only speaker numbers. They are not job titles. The one who carries need not be number one.
僕の名前と、律さんの名前ですね。二人とも、あの机に座っていました。 # speaker: riku # expr: neutral # bg: nagoya_greengrocer # en: My name and Ritsu's. We both sat at that desk.
律さんには、木曜の当番願いがあります。会計の引き出しの前では、話を変えました。｜綴《と》じ袋をしまったのも、律さんです。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: Ritsu has a request for Thursday's shift. At the till he changed the subject. And it was Ritsu who put away the sleeve.
{lead == "ito":
    陸さんは、木曜を空けておこうか、って聞きよったね。……どっちの席にも、わけがあるっちゃね。 # speaker: ito # expr: neutral # bg: nagoya_greengrocer # en: Riku asked whether to keep Thursday free. Either seat could have a reason behind it, couldn't it.
- else:
    陸さんは、木曜を空けておきましょうか、と聞きました。どちらの席にも、理由はあります。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: Riku asked whether to keep Thursday free. There is a reason behind either seat.
}
名前を見ただけでは、決められません。何を言ったかは、東京で読み上げます。 # speaker: sumi # expr: serious # bg: nagoya_greengrocer # en: A name on a strip isn't enough to decide anything. What was said, I'll read aloud in Tokyo.
-> kit_hub

= kit_hub
出席票のとなりに、ノートの｜余白《よはく》がある。道具袋には、まだ紙が残っている。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
+ [出席票に、鉛筆で書いてみる # en: Trace]
    -> pencil
+ [道具袋の目録を出す # en: Inspect]
    -> catalogue
+ {saw_cat} [ノートを閉じる # en: Inspect]
    -> wrap

= pencil
鉛筆で書いた字は、消しゴムで消せる。何度書き直しても、いい。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
{w_memo == "":
    余白は、白いまま。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
- else:
    余白に、うすい字。「{w_memo}」 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
}
+ [①の陸に、「運ぶ人」と書く # en: Trace]
    ~ w_memo = "①陸　運ぶ人"
    -> pencil_note
+ [②の律に、「運ぶ人」と書く # en: Trace]
    ~ w_memo = "②律　運ぶ人"
    -> pencil_note
+ [消しゴムで、消す # en: Inspect]
    ~ w_memo = ""
    -> pencil_note
+ [書かずに戻す # en: Inspect]
    -> kit_hub

= pencil_note
鉛筆の字は、うすい。紙は、何も答えない。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
-> pencil

= catalogue
〖道具袋の目録〗。「家の棚に置いてきたもの」の下に、二行が並んでいる。 # clue: 道具袋の目録 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
糸と澄の店／注文の見本 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
奈保の店／注文の見本 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
どちらの行にも、同じ字で小さく「持ってきていない」。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Compare the message with the earlier entries.
~ saw_cat = true
-> catalogue_talk

= catalogue_talk
{lead == "ito":
    あ、うちの「店」の帳面。昔、台所で毎日やりよったね。まだ取ってあったんやね。 # speaker: ito # expr: smile # bg: nagoya_greengrocer # en: Oh, our shop book. We used to play at it in the kitchen every day. So it's still there.
- else:
    姉さんと私の「店」の帳面です。台所で、毎日遊びました。まだ家に残っています。 # speaker: sumi # expr: smile # bg: nagoya_greengrocer # en: That's Sis's and my shop book. We played at it in the kitchen every day. It's still at home.
}
母さんの「店」の帳面も、同じ棚です。二冊とも、家に置いてきました。中は、ここでは開けません。 # speaker: sumi # expr: neutral # bg: nagoya_greengrocer # en: Mum's shop book is on the same shelf. We left both at home. We can't open either one here.
二つの世代の、二冊の帳面ですね。覚えておきましょう。 # speaker: riku # expr: neutral # bg: nagoya_greengrocer # en: Two generations, two books. Let's keep that in mind.
-> kit_hub

= wrap
陸が道具袋の口を結ぶ。ノートに挟んだ鉛筆が、一本だけ、ころんと転がる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Riku ties the mouth of the kit bag. A single pencil tucked into the notebook rolls out with a little tumble.
とわが、カップを両手で持ったまま、立ち上がる。 # speaker: narrator # expr: neutral # bg: nagoya_greengrocer # en: Towa gets to her feet, still holding the cup in both hands.
さぁて、行かなきゃあ。……あ、これ、持ってきゃあ。 # speaker: towa # expr: smile # bg: nagoya_greengrocer # en: Well then, off I go. Oh, take this with you.
-> postcard

= postcard
とわが、小さな荷物の｜判《はん》を、絵はがきのすみに押してくれる。屋根の上に、魚のような形がのっている。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Towa stamps a little parcel mark in the corner of a postcard. On a roof sits a creature shaped like a fish.
名古屋城の屋根には、｜鯱《しゃち》っていうのがのっとるがね。水を呼んで、火を｜防《ふせ》ぐと信じられとったんだわ。 # speaker: towa # expr: smile # bg: nagoya_arcade # en: On the roof of Nagoya Castle there are shachi. They were believed to call water and protect against fire.
七枚目のカード。名古屋城の屋根にのる鯱は、水を呼んで、火事から城を守ると信じられていた。 # yokai: castle_shachi # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: The seventh casebook card. The shachi on the roof of Nagoya Castle were believed to call water and protect the castle from fire.
とわの判には、小さな鯱。荷物の上に、ぽんと押すと、波のような線が出る。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Towa's stamp holds a tiny shachi. Pressed on a parcel, it leaves a wavy line.
澄の電話が鳴る。奈保からの、短い知らせだ。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Sumi's phone buzzes. A short message from Naho.
お店の時計が一分進むの。お湯が沸くのだけは早くならないね。 # speaker: naho # expr: smile # bg: nagoya_arcade # en: The shop clock runs a minute fast. Funny that the water boiling is the one thing it never speeds up.
{lead == "ito":
    母さんの時計、やっぱり進んどるんやね。帰ったら、私がやかんを見張るけ、安心して。 # speaker: ito # expr: smile # bg: nagoya_arcade # en: So Mum's clock is still fast. When I'm back I'll keep an eye on the kettle, so don't worry.
- else:
    時計が進んでも、お湯は同じ速さですね。帰ったら、私がやかんを見ています。 # speaker: sumi # expr: smile # bg: nagoya_arcade # en: The clock runs ahead and the water stays the same speed. When I'm back I'll watch the kettle.
}
-> chapter_end

= chapter_end
次は東京。かっぱ橋。箱は先に着いて、待っている。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: Next is Tokyo and Kappabashi. The case goes on ahead and will be waiting there.
アーケードの屋根の下で、とわが、空になったカップを高くかかげる。「また、荷物があったら、呼んでちょう！」 # speaker: towa # expr: smile # bg: nagoya_arcade # en: Beneath the arcade roof, Towa holds up her empty cup. "If there's another parcel, call me!"
スプーン巻きの中で、五本のスプーンがそろって、小さく鳴る。 # speaker: narrator # expr: neutral # bg: nagoya_arcade # en: In the spoon roll five spoons ring together, quietly.
-> END

=== function check_link(a, b) ===
// The board records these only after the trace is accepted or the strip is read. It gives no partial verdict during the move.
~ return (traced && (((a == "けったのかご" || a == "横の入口") && b == "かごの絵図") || (a == "かごの絵図" && (b == "けったのかご" || b == "横の入口")) || (a == "けったのかご" && b == "とわの日記の二枚") || (a == "とわの日記の二枚" && b == "けったのかご"))) || (saw_strip && ((a == "六号の出席票" && b == "六号の見出し") || (a == "六号の見出し" && b == "六号の出席票")))
