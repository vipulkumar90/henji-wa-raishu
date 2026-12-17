LIST clues = 紙月出荷票, 荷造り記録
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_slip = false
VAR saw_record = false
VAR saw_rule = false
VAR saw_backs = false
VAR sheets = 0
VAR frames = 0
VAR won = false
-> v2_kokura

=== v2_kokura ===
朝の｜喫茶店《きっさてん》は、まだ静かだ。出かける前に、テーブルを一つ空ける。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The café is still quiet this morning. Before they set out, one table has to be cleared.
まず、｜皿《さら》を片づけます。次に、｜売店《ばいてん》の品を数えます。最後に、｜手袋《てぶくろ》をそろえます。 # speaker: fusa # expr: smile # bg: cafe_day # en: First the plates go away. Then we tally the shop goods. Last, the gloves get paired up.
皿が｜棚《たな》に戻る。売店の品が、一つずつ数えられる。手｜袋《ふくろ》が、右と左で組になっていく。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The plates go back on the shelf. The shop goods are tallied one by one. The gloves are matched, right with left.
{lead == "jin":
    僕は売店の品を数えます。……手袋は、最後ですね。 # speaker: jin # expr: neutral # bg: cafe_day # en: I'll tally the shop goods. The gloves come last, right?
- else:
    私は手袋をそろえます。右と左を合わせるだけです。 # speaker: uta # expr: neutral # bg: cafe_day # en: I'll pair the gloves. It's only a matter of matching right and left.
}
皿は四枚。売店の商品は五点。手袋は六組。 # speaker: fusa # expr: neutral # bg: cafe_day # en: Four plates, five shop goods, six pairs of gloves.
物によって、数え方が変わります。覚えておいてくださいね。 # speaker: fusa # expr: serious # bg: cafe_day # en: How you count depends on the thing you are counting. Please remember that.
数えた数は、紙に書いて残します。あとで見返せるように。書いた紙は、フサさんに返します。ここで使う物の｜記録《きろく》ですから。 # speaker: riku # expr: neutral # bg: cafe_day # en: I'll write down the counts for later checking, then return the paper to Fusa. It records the things used here.
{lead == "jin":
    紙に残してくれると、安心です。お金のことは、特に。 # speaker: jin # expr: neutral # bg: cafe_day # en: It's a relief when it's on paper. Especially where money is concerned.
- else:
    紙に残すと、あとで助かります。見返せますから。 # speaker: uta # expr: neutral # bg: cafe_day # en: Putting it on paper helps later. You can look it up again.
}
テーブルは空いた。｜荷造り《にづくり》の｜箱《はこ》は、｜小倉《こくら》で受け取ることになっている。ここでの片づけは、これで終わりだ。 # speaker: narrator # expr: neutral # bg: cafe_day # en: The table is clear. The packing crate is to be collected in Kokura. The tidying here is finished.
小倉で、荷が｜工房《こうぼう》を出た時のとおりに、箱を｜詰め《つめ》直します。借りた箱や｜布《ぬの》を返すために。 # speaker: fusa # expr: smile # bg: cafe_day # en: In Kokura we repack the crate exactly as the load left the workshop, so the borrowed packing can go back.
-> travel

= travel
バスで｜折尾《おりお》へ行き、電車で｜小倉《こくら》へ。｜旦過市場《たんがいちば》の近くの道を、｜背《せ》の板を持って歩く。 # speaker: narrator # expr: neutral # bg: kokura_market # en: They take the bus to Orio and a train on to Kokura. Along a street near Tanga Market they carry the two backing boards.
{lead == "jin":
    板は、｜水平《すいへい》に持ちます。お｜盆《ぼん》みたいに。……壁のフックは、もうつけたんですが。 # speaker: jin # expr: embarrassed # bg: kokura_market # en: I'll keep the board level, like a tray. I have already put the hook in my wall, though.
- else:
    板は私が持ちます。｜角《かど》を折らないように、横にして。 # speaker: uta # expr: neutral # bg: kokura_market # en: I'll carry the board. Sideways, so no corner gets bent.
}
市場の近くの道は、人と荷物でにぎやかだ。かごや木箱の間を、板をぶつけないように通る。向こうから荷が来ると、壁の方へよける。ひと息待って、また歩く。 # speaker: narrator # expr: neutral # bg: kokura_market # en: The street near the market is busy with people and loads. They keep the boards clear of baskets and crates, step aside for an approaching load, then walk on.
｜受取《うけとり》の台は、小さな店の入口の脇です。借りた箱や｜布《ぬの》は、今日中に返します。 # speaker: fusa # expr: neutral # bg: kokura_market # en: The pickup counter is beside a small shop entrance. We return the borrowed packing today.
トキは、長い｜袖《そで》を片手で押さえて、先を歩いている。｜刃《は》を入れたポケットが、かすかに鳴る。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Toki walks ahead, one hand holding down her long sleeve. The pocket where she keeps her blade clicks faintly.
｜受取《うけとり》の台は、市場の近くの店の中です。 # speaker: riku # expr: neutral # bg: kokura_market # en: The pickup counter is inside a shop near the market.
-> counter

= counter
この店は、お話の中の店だ。小さな｜受取《うけとり》の台の脇に、｜棚《たな》が一つ。たたんだ箱と、｜無地《むじ》の｜紙袋《かみぶくろ》が並んでいる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: This shop belongs to the story. Beside its small pickup counter stands one shelf. A folded-flat crate and plain paper sleeves lie on it.
借りた箱や｜布《ぬの》を返す前に、荷がどう出たかを確かめます。 # speaker: fusa # expr: serious # bg: kokura_counter # en: Before the borrowed packing goes back, we confirm how the load left the workshop.
荷が｜工房《こうぼう》を出た時の形が分かれば、返す箱や布も、迷わずにそろいます。順番に、紙から読みましょう。 # speaker: fusa # expr: smile # bg: kokura_counter # en: Once we know the shape of the load as it left the workshop, the packing we return will match without guesswork. Let's read the papers in order.
｜荷造り《にづくり》の図は、わたしが｜描いた《かいた》。 # speaker: toki # expr: serious # bg: kokura_counter # en: I drew the packing diagram myself.
係の人が、返す箱や布を、指で確かめている。箱と、｜毛布《もうふ》と、ひも。ひもの先は、何度も結んだため、少し細くなっている。トキは、その先を手の中にしまった。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The attendant checks the crate, blanket and cord. Repeated tying has thinned the cord's end. Toki cups it in her hand.
{lead == "jin":
    ｜給料《きゅうりょう》は、いつまでに必要なんですか。 # speaker: jin # expr: neutral # bg: kokura_counter # en: When do the wages need to be paid by?
    次の夜も、仕事はある。……働いた夜に、渡してほしい。 # speaker: toki # expr: neutral # bg: kokura_counter # en: There is work next evening too. I want them paid the evening they work.
- else:
    荷造りの図を、あとで見てもいいですか。 # speaker: uta # expr: neutral # bg: kokura_counter # en: May I look at the packing diagram afterwards?
    いい。でも、図は図だ。｜詰め《つめ》た物とは、別。 # speaker: toki # expr: neutral # bg: kokura_counter # en: Yes. But a diagram is a diagram. It is not the same as what was packed.
}
切った人たちの｜給料《きゅうりょう》は、毎晩いる。二つあれば、次の夜も安心なのに。 # speaker: toki # expr: neutral # bg: kokura_counter # en: My cutters need their wages every evening. If there were two, the next evening would be secure too.
トキが、｜練習用《れんしゅうよう》の白い紙を、強くした｜角《かど》で持ち上げる。本物は、ここにはない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Toki lifts a blank practice stand-in by its reinforced corner. The real figure is absent.
うちでいう｜原画《げんが》は、紙を切って作る、もとの形。これは、その代わりの白い紙。持つ時は、角。 # speaker: toki # expr: neutral # bg: kokura_counter # en: Our company calls its original cut-paper figure the master. This blank paper stands in for it. Hold it by the corner.
｜額《がく》は、木の｜枠《わく》と、｜背《せ》の板。もう、できあがった品。 # speaker: toki # expr: neutral # bg: kokura_counter # en: A frame is a wooden rim and a backing board. It is already a finished product.
紙の写しを取ります。……どなたの｜許可《きょか》が、要りますか。 # speaker: riku # expr: neutral # bg: kokura_counter # en: I will make copies of the papers. Whose permission do I need?
紙月の｜控え《ひかえ》です。写していただいてかまいません。 # speaker: fusa # expr: smile # bg: kokura_counter # en: These are Paper Moon's copies. You may copy them.
陸が、背の固い｜控《ひか》え帳を台に置く。台を洗った水で、布の背が固くなったらしい。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku sets a stiff-backed claim book on the counter. Water from washing the counter seems to have hardened its cloth spine.
{lead == "jin":
    ｜帳面《ちょうめん》は、ジンさんの側に向けます。｜鉛筆《えんぴつ》も、こちらに。名前は、ジンさんの字で。 # speaker: riku # expr: neutral # bg: kokura_counter # en: I'll turn the book to Jin's side, and the pencil too. The name goes in Jin's hand.
- else:
    ｜帳面《ちょうめん》は、ウタさんの側に向けます。｜鉛筆《えんぴつ》も、こちらに。名前は、ウタさんの字で。 # speaker: riku # expr: neutral # bg: kokura_counter # en: I'll turn the book to Uta's side, and the pencil too. The name goes in Uta's hand.
}
一番上の紙は〖紙月出荷票〗。陸が、番号をつけて、写しを取る。 # clue: 紙月出荷票 # speaker: narrator # expr: neutral # bg: kokura_counter # en: The top paper is the dispatch slip. Riku numbers it and makes a copy.
｜出荷票《しゅっかひょう》は、もう終わった仕事の紙です。荷が工房を出た時の｜記録《きろく》です。 # speaker: riku # expr: neutral # bg: kokura_counter # en: A dispatch slip belongs to a finished job. It records the load as it left the workshop.
陸が、紙に番号をつける。一番、｜出荷票《しゅっかひょう》。二番、荷造り記録。三番、棚の｜札《ふだ》。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku numbers each paper in turn: the dispatch slip, the packing record, the shelf card.
トキが、｜見本《みほん》の紙を、そっと棚に戻した。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Toki lays the sample paper back on the shelf with care.
陸さんの控えは、わたしも見る。……間違いがあったら、言って。 # speaker: toki # expr: serious # bg: kokura_counter # en: I'll look at Riku's copies too. If there's a mistake, say so.
はい。間違いは、鉛筆で書いて、消せるようにしておきます。元の紙には、何も書き足しません。直す場所は、写しの横に空けました。 # speaker: riku # expr: neutral # bg: kokura_counter # en: Yes. Corrections go in pencil. I won't add anything to the original. I've left space beside the copy for corrections.
-> toki_claim

= toki_claim
｜膝《ひざ》に、｜四角《しかく》いものが二つ、当たってた。荷物を運んだ時。わたしは、そう覚えてる。 # speaker: toki # expr: serious # bg: kokura_counter # en: Two square-edged things pressed against my knees when I carried the load. That is how I remember it.
あの日は、｜工房《こうぼう》から駅まで歩いた。荷物は、膝の高さで、ずっと揺れてた。わたしは、そこまでしか覚えてない。 # speaker: toki # expr: neutral # bg: kokura_counter # en: That day I walked from the workshop to the station. The load swung at knee height the whole way. That is as much as I remember.
{lead == "jin":
    ジン、しゃがんで。ここ。膝の前。 # speaker: toki # expr: neutral # bg: kokura_counter # en: Jin, crouch down. Here, in front of the knees.
    ジンが、トキと並んでしゃがむ。腕を、荷が膝に当たった高さまで下ろす。四角い｜縁《ふち》の感じが、手に伝わってくる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Jin crouches beside Toki and lowers his arms to the height where the load touched her knees. He feels the straight edges on his hands.
    ……四角い縁が、二つ。でも、これだけでは、何が二つなのか分かりません。 # speaker: jin # expr: serious # bg: kokura_counter # en: Two straight edges. But this alone doesn't tell us what the two are.
- else:
    ウタ、紙を持って。角で折って。破らないで。 # speaker: toki # expr: neutral # bg: kokura_counter # en: Uta, take the paper. Fold it round the corner. Don't tear it.
    ウタが、｜棚《たな》の白い紙を、台の角に当てて折る。紙は、すっと曲がった。破れない。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Uta presses a white paper against the corner of the counter and folds it. It bends easily and does not tear.
    ……紙は、角に沿って曲がります。でも、これだけでは、膝に当たったものが何かは分かりません。 # speaker: uta # expr: serious # bg: kokura_counter # en: The paper bends round the corner. But that alone doesn't say what touched your knees.
}
……そうか。わたしの膝では、決められない。紙で、決める。 # speaker: toki # expr: smile # bg: kokura_counter # en: I see. My knees can't settle it. The papers will.
{lead == "jin":
    ええ。僕も、聞きにくいことは聞きます。お金の話も、全部。 # speaker: jin # expr: serious # bg: kokura_counter # en: Yes. I will ask the awkward questions too, money included, all of it.
- else:
    はい。順番に読みます。写しを、折らずに。 # speaker: uta # expr: serious # bg: kokura_counter # en: Yes. We'll read them in order, and keep the copies unfolded.
}
-> exhibits

= exhibits
紙を読んでから、箱を｜詰め《つめ》る。詰めるのは、あとから。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
箱は、閉める前なら、何度でも詰め直せる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: 箱 = box
紙は三つ。板も見る。順番は、自由。読み終わった紙も、台の上に残しておく。手を止めて、いつでも戻れる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [出荷票を読む # en: Inspect]
    -> slip
+ [荷造り記録を読む # en: Inspect]
    -> record
+ [棚の札を読む # en: Inspect]
    -> rule
+ [背の板を、両方見る # en: Inspect]
    -> backs
+ {saw_slip && saw_record && saw_rule && saw_backs} [箱に詰める # en: Pack]
    -> pack

= slip
~ saw_slip = true
〖紙月出荷票〗を開く。右上に、｜工房《こうぼう》の｜判《はん》。名前の｜欄《らん》は、トキ。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
「荷物は三つ。一枚と二点。」 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
品の名前は、書いていない。数だけだ。判の赤い色は、紙の｜裏《うら》までしみている。｜角《かど》を持って、字をもう一度読む。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
上に「仕事1・K-06・｜出荷済《しゅっかず》み」。｜名古屋《なごや》で待つ仕事とは、別の紙だ。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
下に、小さな字。「｜記録《きろく》の書き方は、｜棚《たな》の｜札《ふだ》と同じ。」 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [台に戻す # en: Inspect]
    -> exhibits

= record
~ saw_record = true
〖荷造り記録〗を開く。借りた箱や｜布《ぬの》を返すための、会社の紙だ。 # clue: 荷造り記録 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
｜積《つ》み荷の｜欄《らん》に、｜原画《げんが》と｜額《がく》。数の欄は、どちらも空いている。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
数は、箱を閉めたあとに、一度だけ書きます。 # speaker: riku # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
会社の紙は、これだけ。荷物の数は、ここに残る。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
その下に、｜当番《とうばん》の欄がある。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
｜保管《ほかん》は、物をしまって守ること。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
｜保管《ほかん》、｜担当《たんとう》。その下に名前がある。保管担当：ウタ # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [台に戻す # en: Inspect]
    -> exhibits

= rule
~ saw_rule = true
｜棚《たな》に、店の小さな｜札《ふだ》がある。この棚の数え方が、書いてある。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
｜薄《うす》い紙、｜完成品《かんせいひん》、｜商品《しょうひん》。札の言葉を声に出す。薄い紙は紙の枚数で、完成品は商品の点数で記録する。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
札の端に、小さな字。「出荷の紙も、この書き方を使う。」 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
この札も、陸が写しを取る。長い文の途中で、｜鉛筆《えんぴつ》を置いた。書いた字と、札の字を、初めから確かめ直す。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [台に戻す # en: Inspect]
    -> exhibits

= backs
~ saw_backs = true
｜背《せ》の板が、台に二つ並ぶ。ひっくり返すと、｜裏《うら》に｜判《はん》が一つずつ。「A」と「B」。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
どちらも、会社の｜在庫《ざいこ》の板。形も、重さも、同じだ。どちらの｜枠《わく》にも合う。外した背は、また元どおりにはめられる。裏の字を読んでから、｜両方《りょうほう》を台に戻す。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
{lead == "jin":
    ……軽い。裏にも、傷はありません。 # speaker: jin # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
- else:
    ｜角《かど》は、どちらもきれいです。折れていません。 # speaker: uta # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
}
トキが、二つの板を、指でなぞる。何も言わない。フサは台の端を空けて、板を横に置く場所を作る。紙の上に重ならないよう、ひもを向こうへ動かした。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
どちらの板も、先に｜劇場《げきじょう》にあったかもしれません。 # speaker: fusa # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [台に戻す # en: Inspect]
    -> exhibits

= pack
同じ形の｜見本《みほん》が、いくつでも｜棚《たな》にある。数だけ、決めればいい。足りなくなれば、係の人が同じ物を出してくれる。使わない物は、棚へ戻せる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
｜毛布《もうふ》は、箱の底に敷く。｜詰め《つめ》たら、｜毛布《もうふ》を折って、ふたをする。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
いま、額は{frames}。原画は{sheets}。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Read the load entry before closing the crate.
+ [額　0 # en: Pack]
    ~ frames = 0
    -> pack
+ [額　1 # en: Pack]
    ~ frames = 1
    -> pack
+ [額　2 # en: Pack]
    ~ frames = 2
    -> pack
+ [額　3 # en: Pack]
    ~ frames = 3
    -> pack
+ [原画　0 # en: Pack]
    ~ sheets = 0
    -> pack
+ [原画　1 # en: Pack]
    ~ sheets = 1
    -> pack
+ [原画　2 # en: Pack]
    ~ sheets = 2
    -> pack
+ [原画　3 # en: Pack]
    ~ sheets = 3
    -> pack
+ [全部出して、並べ直す # en: Reopen]
    -> reopen
+ [紙を読み直す # en: Inspect]
    -> exhibits
+ [毛布をたたんで、箱を閉める # en: Close]
    -> check_close

= reopen
~ sheets = 0
~ frames = 0
-> pack

= check_close
{sheets == 1 && frames == 2:
    ~ won = true
    -> accepted
- else:
    -> crate_fail
}

= crate_fail
｜毛布《もうふ》をたたんで、箱のふたを閉める。台の係の人が、｜台車《だいしゃ》を押して通りかかった。次の荷の時間らしい。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: There is room to lay everything out again.
……ひもを、ほどく。 # speaker: toki # expr: neutral # bg: kokura_counter # en: There is room to lay everything out again.
トキが、箱のひもをほどく。｜毛布《もうふ》が、また広がった。｜詰め《つめ》た物は、全部出される。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: There is room to lay everything out again.
{lead == "jin":
    ……急ぎすぎました。もう一度、紙から読みます。 # speaker: jin # expr: embarrassed # bg: kokura_counter # en: There is room to lay everything out again.
- else:
    もう一度、紙から読みます。｜棚《たな》の｜札《ふだ》も、全部。 # speaker: uta # expr: serious # bg: kokura_counter # en: There is room to lay everything out again.
}
-> retry

= retry
~ sheets = 0
~ frames = 0
~ submitted_clue = ""
箱の中身は、また台の上に出ている。もう一度、並べられる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: There is room to lay everything out again.
+ [並べ直す # en: Reopen]
    -> exhibits

= accepted
たたんだ｜毛布《もうふ》の向こうに、トキの｜膝《ひざ》が見える。箱のふたが、すっと閉まる。 # speaker: narrator # expr: neutral # bg: cg_shadow_crate # en: Toki's knees show beyond the folded blanket. The lid of the crate slides shut.
ウタが、同じ形のただ一つの｜見本《みほん》を、一つ目の｜額《がく》の｜背《せ》に差す。次に、二つ目の背に。 # speaker: narrator # expr: neutral # bg: cg_shadow_crate # en: Uta slides the one stand-in behind the first framed back, then behind the second.
……｜縁《ふち》が、膝に当たった。二つの縁。わたしの膝は、額を覚えてた。 # speaker: toki # expr: smile # bg: cg_shadow_crate # en: The rims pressed my knees. Two rims. My knees remembered the frames.
わたしは、紙を切るのが仕事。でも、縁の固さは、体が覚えてた。……切ったものより、運んだものの方が、残るんだな。 # speaker: toki # expr: smile # bg: kokura_counter # en: Cutting paper is my work. But my body remembered the hardness of the rims. What you carry stays with you more than what you cut.
{lead == "jin":
    ｜出荷票《しゅっかひょう》の「一枚」は｜原画《げんが》で、「二点」は額でした。原画は、一枚だけ、あの｜工房《こうぼう》を出たんです。 # speaker: jin # expr: serious # bg: kokura_counter # en: On the slip, the first count was the master drawing and the second was the frames. Only one master left that workshop.
- else:
    出荷票の「一枚」は原画で、「二点」は額です。原画は、一枚だけ、あの工房を出ました。 # speaker: uta # expr: serious # bg: kokura_counter # en: On the slip, the first count is the master drawing and the second is the frames. Only one master left that workshop.
}
｜荷造り《にづくり》｜記録《きろく》に、数を書き込みます。原画1、額2。 # speaker: fusa # expr: serious # bg: kokura_counter # en: I'll write the counts in the packing record. Master drawing 1, frames 2.
二つって言ったのは、わたしだ。……間違ってた。 # speaker: toki # expr: serious # bg: kokura_counter # en: I'm the one who said two. I was wrong.
間違いじゃありません。膝は、｜嘘《うそ》をつきませんでした。 # speaker: fusa # expr: smile # bg: kokura_counter # en: It isn't a mistake. Your knees told no lie.
陸が、荷造り記録の写しを、きれいに取る。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku makes a clean copy of the packing record.
｜原本《げんぽん》は、トキさんの手元に戻します。写しは、僕の｜帳面《ちょうめん》に。どちらにも、同じ番号をつけました。次に紙を見る人も、元と写しを並べて読めます。 # speaker: riku # expr: neutral # bg: kokura_counter # en: The original goes back to Toki, the copy in my book. Both have the same number so the next reader can compare them.
これで、借りた箱や｜布《ぬの》が返せます。毛布も、ひもも、そろいました。返す前に、係の方にも記録を見ていただきましょう。あとで困った時、同じ紙を見ながら話せます。 # speaker: fusa # expr: smile # bg: kokura_counter # en: The borrowed packing can go back. Let's show the attendant the record too, so any later question can be discussed over the same paper.
……ただ、｜名古屋《なごや》に、｜署名《しょめい》した仕事が、まだ一つ待ってる。そっちから、別の物が出たかもしれない。見本を送っていた間、店の｜鍵《かぎ》も、わたしが持ってた。 # speaker: toki # expr: serious # bg: kokura_counter # en: But another signed job waits in Nagoya. Something else might have come from it. I also held the shop key while the sample was away.
別の物？ # speaker: fusa # expr: serious # bg: kokura_counter # en: Something else?
{lead == "jin":
    それは、まだ分かりません。……名古屋で、聞きます。 # speaker: jin # expr: serious # bg: kokura_counter # en: We don't know that yet. We'll ask in Nagoya.
- else:
    まだ分かりません。名古屋で、その仕事の紙を見ます。 # speaker: uta # expr: serious # bg: kokura_counter # en: We don't know yet. In Nagoya we'll see the papers for that job.
}
-> duty

= duty
｜荷造り《にづくり》の｜当番《とうばん》の｜欄《らん》を、陸が写す。小さな字の行が、一つだけある。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Riku copies the duty entry on the packing record. It is a single line in small writing.
｜保管《ほかん》｜担当《たんとう》。保管担当：ウタ。 # speaker: riku # expr: neutral # bg: kokura_counter # en: Custody duty: Uta.
{lead == "jin":
    ウタさんの名前ですね。覚えておきます。 # speaker: jin # expr: neutral # bg: kokura_counter # en: That's Uta's name. I'll remember it.
- else:
    私の名前です。……はい。覚えておきます。 # speaker: uta # expr: surprised # bg: kokura_counter # en: That is my name. Yes. I'll remember it.
}
トキの長い｜袖《そで》が、ウタの短い｜輪《わ》に、かるく触れる。 # speaker: narrator # expr: neutral # bg: kokura_counter # en: Toki's long sleeve brushes against Uta's short wrist loops.
ウタ。……荷造りの時、気をつけてくれて、ありがとう。 # speaker: toki # expr: smile # bg: kokura_counter # en: Uta. Thank you for taking such care when you packed.
-> exit_scene

= exit_scene
切った人たちに、次の夜も｜給料《きゅうりょう》を。ツアーを止める前に、約束してほしい。 # speaker: toki # expr: serious # bg: kokura_counter # en: Pay my cutters next evening too. I want that promise before anyone stops the tour.
給料のことは、センさんと話します。……今夜、｜連絡《れんらく》します。 # speaker: fusa # expr: serious # bg: kokura_counter # en: I'll talk to Sen about the wages. I'll get in touch tonight.
センさんは、売りの｜記録《きろく》を書いています。まず、数字を聞きます。 # speaker: fusa # expr: serious # bg: kokura_counter # en: Sen writes up the sales. I'll ask him for the figures first.
そのとき、スマホが鳴った。アヤからの、音声メッセージだ。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Just then a phone rings. It is a voice message from Aya.
紙は、ちゃんと持っとうよ。｜博多《はかた》で、晩ごはん、一緒に食べんね。その時に、｜控え《ひかえ》を渡すけん。 # speaker: aya # expr: smile # bg: kokura_market # en: I've got my paper safe with me. Come and eat supper with me in Hakata. I'll hand you my copy then.
電話の向こうで、｜食器《しょっき》の音がする。アヤは、もう晩ごはんの用意を始めているらしい。フサが音声を止め、｜返事《へんじ》を書くために画面を開く。台の紙は、まだ誰も動かさない。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Dishes clatter behind Aya's voice. Fusa stops the message and opens a reply. Nobody moves the papers on the counter yet.
{lead == "jin":
    行きます。……僕にも、聞きたいことがあります。 # speaker: jin # expr: serious # bg: kokura_market # en: I'll come. There are things I need to ask her too.
- else:
    行きます。控えは、｜角《かど》を折らずに受け取ります。 # speaker: uta # expr: neutral # bg: kokura_market # en: I'll come. I'll take the copy without bending a corner.
}
トキが、残った｜包み紙《つつみがみ》で、小さなきつねを切る。耳のとがった、白いきつねだ。｜刃《は》をしまうと、耳を指で起こす。さっきまで箱の角を包んでいた紙が、台に立った。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Toki cuts a white fox from leftover wrapping, puts away her blade and lifts its pointed ears. Paper that protected a crate corner now stands on the counter.
｜小倉三鈴《こくらみすず》の｜土鈴《どれい》の一つは、地元の｜歌舞伎《かぶき》「｜小笠原騒動《おがさわらそうどう》」の白いきつねをかたどっている。この紙のきつねは、紙月の作り話だ。 # yokai: shadow_fox_bell # speaker: narrator # expr: neutral # bg: kokura_market # en: One of the Kokura Misuzu clay bells shows the white fox from the local kabuki play Ogasawara Sodo. The paper fox is Paper Moon's own invention.
フサが、きつねの足をカードの端にはさむ。陸は、紙が折れないよう、｜帳面《ちょうめん》の間に白い紙を入れる。今日の記録とは、別の場所だ。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Fusa tucks the fox's feet over the card's edge. Riku places plain paper between the book's leaves to protect it, apart from today's records.
トキは、ひもを丸く巻いて、箱の上に置いた。結び目を作った指が、今は何も持たずに台の端で休んでいる。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Toki coils the cord on the crate. The fingers that tied it rest empty at the edge of the counter.
-> chapter_end

= chapter_end
次は｜博多《はかた》。箱は、閉じたままだ。ジンは、上着を片腕にかけている。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Next is Hakata. The crate stays closed. Jin carries his coat over one arm.
写しは、きれいに取れました。｜原本《げんぽん》は、お持ち帰りください。白い｜袋《ふくろ》も、どうぞ。雨が降っても、紙がぬれないように。僕の写しは、この｜帳面《ちょうめん》にはさんで運びます。 # speaker: riku # expr: neutral # bg: kokura_market # en: The copies came out cleanly. Please take the originals in this sleeve to keep off the rain. I'll carry my copies in the book.
{lead == "jin":
    次は、お金の話ですね。……聞きにくい話から、先にします。 # speaker: jin # expr: serious # bg: kokura_market # en: Next it's about money. I'll start with the questions that are hardest to ask.
- else:
    次は、紙を受け取る番です。｜角《かど》を折らないで、持ち帰ります。 # speaker: uta # expr: neutral # bg: kokura_market # en: Next it's our turn to receive a paper. I'll bring it home without bending a corner.
}
トキの長い｜袖《そで》と、ウタの短い｜輪《わ》が、並んで駅へ歩いていく。 # speaker: narrator # expr: neutral # bg: kokura_market # en: Toki's long sleeve and Uta's short wrist loops go side by side toward the station.
-> END

=== function check_link(a, b) ===
~ return won && ((a == "紙月出荷票" && b == "荷造り記録") || (a == "荷造り記録" && b == "紙月出荷票"))
