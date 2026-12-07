LIST clues = 六枚目の注文票, 奈保より, 糸と澄より, 娘たちが自分で書いた注文, 祖母の券, 奈保の券
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR saw_leaf = false
VAR saw_naho_book = false
VAR saw_sumi_book = false
VAR saw_note = false
VAR w_link = ""
VAR w_offer = ""
VAR served = false
-> v1_finale

=== v1_finale ===
-> arrive

= arrive
店の｜扉《とびら》の｜鈴《すず》が鳴る。旅の箱を持った三人と、まめが、｜朝《あさ》の店へ帰ってくる。雨は、もう上がっている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: The bell over the café door rings. Three travellers and Mame carry the case back into the morning café. The rain has stopped.
お客の高さで、｜台《だい》を見る。いつもの｜喫茶店《きっさてん》が、少しちがって見える。カップも、さじも、今日は目の前だ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: From a guest's height, you look at the counter. The familiar café looks a little different. Cups and spoons are right in front of you today.
おかえりなさい。……と、私が言うのも変ね。ここは私の店やけど、今日は、客の席から見ようかしら。 # speaker: naho # expr: smile # bg: cafe_counter_guest # en: Welcome back. Though it's odd for me to say it. It's my café, but today I think I'll look at it from the guests' side.
奈保が、台の外の｜椅子《いす》を引く。肩にかけた布が、片方だけ下がっている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Naho pulls out a stool on the guests' side of the counter. The cloth over her shoulder hangs lower on one side.
その横で、もう一つの椅子が、きいと鳴る。眼鏡を｜鼻《はな》にのせた｜祖母《そぼ》が、メニューを｜見《み》ている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Beside her another stool creaks. Grandmother, glasses low on her nose, is reading the menu.
どれ、わたしも座ろうかね。朝の客は、もう一人おってもよかろうが。 # speaker: grandmother # expr: smile # bg: cafe_counter_guest # en: Well then, I think I'll sit down too. There's room for one more morning customer, isn't there?
｜陸《りく》が、帳面を台に置く。｜今週《こんしゅう》の欄に、新しい日付が一つ、読める字で入っている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Riku sets the claim book on the counter. In this week's column a fresh date is written in a clear hand.
六号の日付は、直しました。次回の字には、線を引いただけです。元の字は、読めるまま残してあります。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: I've corrected the date on number six. I only drew a line through the word for next time. The original writing is still legible.
奈保さんに、お電話でもお話ししました。本当に、申し訳ありませんでした。 # speaker: riku # expr: embarrassed # bg: cafe_counter_guest # en: I explained it to Naho by phone as well. I'm truly sorry.
聞いたよ。もう謝らんでいいけ、木曜の朝ごはんの数だけ、先に教えてね。 # speaker: naho # expr: smile # bg: cafe_counter_guest # en: I heard. No more apologies needed. Just tell me in advance how many breakfasts you want on Thursday.
{lead == "ito":
    母さん、台の上は、私が片づけるけ。先にお茶でも飲んどって。……ううん、お茶は、あとやね。 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: Mum, I'll tidy the counter, so have some tea first. No, wait. Tea comes after, doesn't it.
- else:
    母さん、台の上は私が拭きます。……あれ、今日は、拭く方じゃなくて、座る方なんだ。 # speaker: sumi # expr: smile # bg: cafe_counter_guest # en: Mum, I'll wipe the counter. Hold on. Today I'm not on the wiping side, am I? You're the ones sitting.
}
-> chits

= chits
二人の母が、台の上に、小さな紙を一枚ずつ出す。〖祖母の券〗と〖奈保の券〗。どちらも、まだ使っていない。 # clue: 祖母の券 # clue: 奈保の券 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Both mothers lay a small slip of paper on the counter, one each. Coffee chits. Neither has been used yet.
わたしのは、朝の布を直した分。眼鏡入れの中で、ずっと待っとったんよ。 # speaker: grandmother # expr: neutral # bg: cafe_counter_guest # en: Mine is for mending the breakfast cloths. It's been waiting in my glasses case all this time.
私のは、旅の支度をした分。エプロンの中。私のにも、日付は書いてないの。 # speaker: naho # expr: neutral # bg: cafe_counter_guest # en: Mine is for arranging the trip. It was in my apron. There's no date on this one either.
どちらの券にも、「今回」とは書かれていません。この旅の注文とは、別の約束ですね。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: Neither slip says this run. These are separate promises from the trip's orders.
そこは、まめ君が決める店のきまりやね。書いた名前の人に、一杯。……まめ、お願いね。 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: That's down to Mame's house rule. One cup for the person whose name is written. Mame, over to you.
砂糖つぼのふちに、まめが腰かける。ぬれた手が、スプーン巻きの最後の一本を、ぽんとたたく。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Mame perches on the rim of the sugar bowl. A wet hand pats the last spoon in the spoon roll.
名前を書いたカップは、その人のものです。お客様が持ち手をにぎって、渡す手がはなれた時に、受け取りになります。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: A cup with a name written on it belongs to that person. It counts as received when the guest takes the handle and the server's hand lets go.
どちらの券も、別の約束です。六杯目は、六枚目の紙の言葉どおりに、お出しします。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: Both chits are separate promises. The sixth cup is served exactly as the sixth leaf says.
-> messages

= messages
澄の電話が、台の上で、短く震える。旅の先々の人から、メッセージが、一つずつ届く。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Sumi's phone buzzes briefly on the counter. Messages arrive one by one from the people along the way.
豆は、無事に店へ。木曜の朝番、まだ空いていますか。ぼくは、いつでも入ります。 # speaker: ritsu # expr: embarrassed # bg: cafe_counter_guest # en: The beans got to the shop safely. Is the Thursday morning shift still open? I'm ready to take it any time.
スプーンは、洗ったら、食器棚になおしたと。次は、デザートの皿も、一緒にね。 # speaker: kayo # expr: smile # bg: cafe_counter_guest # en: Once the spoons were washed, they went back in the cupboard, ok? Next time let's do the dessert plates as well.
コーヒー、ごちそうさん。ラベルの字、ええやん。今度は、うちの劇場に、お客さんとして来てや。 # speaker: yae # expr: smile # bg: cafe_counter_guest # en: Thanks for the coffee. Lovely handwriting on that label. Next time come to our theatre as a guest.
けったは、パンクを直してもらったでね。また、荷物があったら、呼んでちょう！ # speaker: towa # expr: smile # bg: cafe_counter_guest # en: My bike's puncture is mended now. If there's another parcel, call me!
{lead == "ito":
    みんな、元気やね。律さん、木曜は、朝ごはんの方に来ればええけね。 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: Everyone sounds well. Ritsu, come for the breakfast on Thursday instead.
- else:
    皆さん、お元気ですね。律さんには、木曜の朝ごはんに来てくださいと、返事を書きます。 # speaker: sumi # expr: smile # bg: cafe_counter_guest # en: Everyone sounds well. I'll write back to Ritsu and ask him to come to Thursday's breakfast.
}
奈保が、店の｜封筒《ふうとう》から、折ったままの紙を出す。六枚目は、封筒の中で、旅の間もずっと待っていた。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Naho takes a folded paper from the café's service envelope. The sixth leaf has waited in there unopened for the whole trip.
帰ったら、ここで開けようって、言ったよね。……糸、澄、あんたたちの手で、開けて。 # speaker: naho # expr: neutral # bg: cafe_counter_guest # en: I said we'd open it right here once we got home. Ito, Sumi, you two open it.
-> exhibits

= exhibits
六枚目の紙、二冊の帳面、奈保のメモを、同じ台に広げる。どれも、手の届くところに。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
+ [六枚目の紙を開ける # en: Inspect]
    -> leaf
+ [奈保の帳面を開ける # en: Inspect]
    -> naho_book
+ [糸と澄の帳面を開ける # en: Inspect]
    -> sumi_book
+ [奈保のメモを読む # en: Inspect]
    -> note
+ {saw_leaf && saw_naho_book && saw_sumi_book && saw_note} [線を引いて、持ち手を向ける # en: Link]
    -> link

= leaf
{lead == "ito":
    開けるね。……母さん、手が震えとらん？　私が先に読むけ。 # speaker: ito # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
- else:
    私が開けます。二つに折ってある紙を、角から、そっと。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
}
〖六枚目の注文票〗。旅に出る前、封筒に入れてから、一度も開けていない。 # clue: 六枚目の注文票 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
｜表《おもて》には、「注文主　奈保」。ふたつ折りの中に、小さな字が一行。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
「母にも一杯。」 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
名前は、どこにも書いてありません。「母」と書いてあるだけです。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
注文主は、母さん。だから、「母」は、母さんの母、おばあちゃんのことかしら、とも読める。……でも、ちょっと待って。 # speaker: sumi # expr: serious # bg: cafe_counter_guest # en: Read the note and both books.
~ saw_leaf = true
+ [台に戻す # en: Inspect]
    -> exhibits

= naho_book
奈保が、古い帳面を台にすべらせる。表紙の角は、まるくなっている。昔の、奈保の「店」の帳面だ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
｜見返《みかえ》しの上の方に、いちばん古い字。「母へ　〖奈保より〗」 # clue: 奈保より # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
その下に、鉛筆の線が引かれて、一行。「母にも一杯。」 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
ほかのページには、注文の行は、一つもない。この一行だけだ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
ページの上での場所は、六枚目の紙と同じ。字の黒さも、同じインクに見える。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
{lead == "ito":
    小さい頃の母さんが、おばあちゃんにこれを書いたんやね。……字が、昔から、角ばっとる。 # speaker: ito # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
- else:
    小さい頃の母さんが、おばあちゃんに書いた帳面ですね。字が、思ったより角ばっています。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
}
~ saw_naho_book = true
+ [台に戻す # en: Inspect]
    -> exhibits

= sumi_book
糸と澄の帳面は、台所の棚に、ずっとあった。ページのすみが、ジャムでよごれている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
｜見返《みかえ》しの上の方に、二人の字。「母へ　〖糸と澄より〗」 # clue: 糸と澄より # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
その下に、鉛筆の線が引かれて、一行。「母にも一杯。」 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
こちらにも、注文の行は、ほかにない。この一行だけだ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
ページの上での場所は、六枚目の紙と同じ。字の黒さも、同じインクに見える。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
二冊とも、同じ場所に、同じ色で、同じ一行。どちらの帳面でも、六枚目の紙と、見分けはつかない。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
{lead == "ito":
    うちらの帳面にも、同じ行があるんやね。思い出せんけど……子どもの字は、どれもよう似とるけね。 # speaker: ito # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
- else:
    私たちの帳面にも、同じ一行があります。覚えていませんが、子どもの字は、どれも似ていますね。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
}
~ saw_sumi_book = true
+ [台に戻す # en: Inspect]
    -> exhibits

= note
封筒の底に、奈保の短いメモがはさまっている。六枚目の紙とは、別の一枚だ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
娘たちに頼まれて、〖娘たちが自分で書いた注文〗を一字ずつ写しました。 # clue: 娘たちが自分で書いた注文 # speaker: naho # expr: neutral # bg: cafe_counter_guest # en: 一字ずつ = one character at a time
メモは、それだけ。写した元の帳面の名前は、ここには書いていない。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
写したのは、母さん。でも、元を書いたのは、メモの言葉のとおり。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
~ saw_note = true
+ [台に戻す # en: Inspect]
    -> exhibits

= link
台の上に、鉛筆と、赤い糸。メモの〖娘たちが自分で書いた注文〗を、見返しの一つへ、結ぶ。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
「娘たちが自分で書いた注文」。どの見返しの、字と結ぶ？ # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
+ [「母へ　奈保より」の見返し # en: Link]
    ~ w_link = "奈保より"
    -> offer
+ [「母へ　糸と澄より」の見返し # en: Link]
    ~ w_link = "糸と澄より"
    -> offer
+ [台を見直す # en: Inspect]
    -> exhibits

= offer
赤い糸は、「母へ　{w_link}」の見返しに結んだ。次は、六杯目の持ち手の向き。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
「母にも一杯。」の「母」は、誰のこと？　持ち手を、その人へ向ける。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
+ [奈保へ向ける # en: Invite]
    ~ w_offer = "奈保"
    -> proof
+ [奈保の母へ向ける # en: Invite]
    ~ w_offer = "奈保の母"
    -> proof
+ [台を見直す # en: Inspect]
    -> exhibits

= proof
結んだ糸は、「母へ　{w_link}」へ。持ち手は、「{w_offer}」へ。布の下のカップが、湯気を待っている。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
二人の手は、まだ台の上。祖母が、眼鏡を上げる。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
どっちの帳面も、同じ字やろう？　どっちの母でも、おんなじことやないかね。 # contradiction: order # speaker: grandmother # expr: neutral # bg: cafe_counter_guest # en: Read the note and both books.
+ [この紙を見せて、注ぐ # en: Pour # present: order]
    -> check_offer
+ [注ぐ前に、糸を結び直す # en: Link]
    -> revise
+ [台を見直す # en: Inspect]
    -> exhibits

= revise
~ w_link = ""
~ w_offer = ""
-> link

= check_offer
{w_link == "糸と澄より" && w_offer == "奈保" && submitted_clue == "娘たちが自分で書いた注文" && present("娘たちが自分で書いた注文"):
    ~ served = true
    -> accepted
- else:
    ~ w_link = ""
    ~ w_offer = ""
    ~ submitted_clue = ""
    -> retry
}

= retry
湯気が少しだけ立って、すぐに消える。二人の手は、台の上から、動かない。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Both guests wait while you read again.
時計を見ると、八分たっている。やかんのお湯が、少しぬるくなった。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Both guests wait while you read again.
「急がんでよかよ。ゆっくり、読み直し。」祖母が、メニューのページを、そっとめくる。 # speaker: grandmother # expr: neutral # bg: cafe_counter_guest # en: Both guests wait while you read again.
結んだ糸は、全部ほどけた。もう一度、台から。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Both guests wait while you read again.
+ [台からやり直す # en: Inspect]
    -> exhibits

= accepted
赤い糸が、「母へ　糸と澄より」の見返しに、ぴんと張る。メモの字と、帳面の字が、一本につながる。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: The red thread pulls taut to the flyleaf reading "To Mum, from Ito and Sumi." The writing in the note and the writing in the book join along a single line.
メモには、「娘たちが自分で書いた注文」とありました。母さんが写したのは、私たちの帳面の方です。 # speaker: sumi # expr: neutral # bg: cafe_counter_guest # en: The note says it was the order the daughters wrote themselves. So what Mum copied came from our book.
{lead == "ito":
    私らの「母」は、母さんやん。……なんや、ずっと、母さんの目の前にあったんやね。 # speaker: ito # expr: surprised # bg: cafe_counter_guest # en: Our "Mum" is you, Mum. Well, I'll be. It was sitting right under your nose the whole time.
- else:
    私たちの「母」は、母さんです。注文主が母さんでも、頼んだ私たちには、母さんが「母」なんですね。 # speaker: sumi # expr: surprised # bg: cafe_counter_guest # en: Our "Mum" is you, Mum. Even though you're the orderer, to us who asked, you are the one called Mum.
}
「にも」は、もう一人、足す言葉です。おばあさまの券は、別の約束のままです。六杯目は、奈保さんの分です。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: The word for "also" adds one more person. Your grandmother's chit stays a separate promise. The sixth cup is Naho's.
私の分？　……ああ、そうか。注文したのは私でも、書いたのは、あんたたち。あんたたちが、私に、一杯。 # speaker: naho # expr: surprised # bg: cafe_counter_guest # en: Mine? ...Oh, I see. I placed the order, but you two wrote it. A cup from you two, for me.
わたしの番は、またの朝よ。木曜に、この券を使うけね。今日は、奈保の番よ。 # speaker: grandmother # expr: smile # bg: cafe_counter_guest # en: My turn is another morning. I'll use this chit on Thursday. Today it's Naho's turn.
-> memory

= memory
ずいぶん前にね、二人に頼まれたの。旅の最後の一杯は、この注文で出してって。 # speaker: naho # expr: smile # bg: cafe_counter_guest # en: A long time ago the two of you asked me. For the last cup of the trip, serve it on this order.
二人とも、すっかり忘れていたでしょう。だから、メモには、写した元の帳面の名前は、書かなかったの。 # speaker: naho # expr: smile # bg: cafe_counter_guest # en: And you'd both forgotten completely, hadn't you. That's why I didn't write the name of the book I copied from on the note.
{lead == "ito":
    忘れとったよ。小さい私が、母さんに一杯って書いたこと。……母さん、そんなの、ずっと取っとったん？ # speaker: ito # expr: embarrassed # bg: cafe_counter_guest # en: I'd forgotten. That my little self wrote down a cup for Mum. Mum, you kept something like that all this time?
- else:
    忘れていました。小さい私が、母さんに一杯と書いたこと。……母さん、ずっと取っておいたんですか。 # speaker: sumi # expr: embarrassed # bg: cafe_counter_guest # en: I'd forgotten. That my little self wrote down a cup for Mum. Mum, did you keep it all this time?
}
奈保の帳面の一行は、わたしが、昔、ちゃんと飲んだけね。あの時の湯のみは、まだ｜戸棚《とだな》にあるっちゃ。 # speaker: grandmother # expr: smile # bg: cafe_counter_guest # en: As for the line in Naho's book, I drank that one long ago, properly. The cup from that day is still in the cupboard.
一冊は、昔の一杯。もう一冊は、今日の一杯。二つの世代の帳面が、同じ一行で、つながっていたんですね。 # speaker: riku # expr: smile # bg: cafe_counter_guest # en: One book holds an old cup and the other holds today's cup. Two generations of books joined by the same single line.
-> service

= service
{lead == "ito":
    糸が、椅子の前に立つ。「お席へどうぞ。」 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: Ito stands by the stool. "Please, take a seat."
    澄が、台の内側で、お湯を持つ。お湯は、細く、まっすぐ落ちる。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Sumi takes the kettle on the working side of the counter. The water falls in a thin, straight line.
- else:
    澄が、椅子の前に立つ。「母さん、今日はここに座って。」 # speaker: sumi # expr: smile # bg: cafe_counter_guest # en: Sumi stands by the stool. "Mum, today you sit here."
    糸が、台の内側で、お湯を持つ。お湯は、細く、まっすぐ落ちる。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Ito takes the kettle on the working side of the counter. The water falls in a thin, straight line.
}
奈保が、客の側の席に、ゆっくり座る。肩にかけていた布が、そっとすべって、台の下に落ちる。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Naho sits slowly on the guests' side. The cloth over her shoulder slips off quietly and falls beneath the counter.
拾わない。拾う手は、今日は、お客の手だから。 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: She doesn't pick it up. Today her hands are guest's hands.
お待たせしました。六杯目を、お届けします。 # speaker: riku # expr: neutral # bg: cafe_counter_guest # en: Thank you for waiting. I'll bring you the sixth cup.
陸が、カップを両手で運ぶ。持ち手が、奈保の方を向く。｜縁《ふち》に、小さな｜欠《か》けが一つ。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: Riku carries the cup in both hands. The handle turns towards Naho. There is one small chip on the rim.
奈保の手が、持ち手を、そっとにぎる。陸の指は、まだ離れていない。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: Naho's hand closes gently round the handle. Riku's fingers have not let go yet.
奈保は、待つ。急がない。台の上で、時計が、一分だけ進む。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: Naho waits. She doesn't hurry. On the counter the clock moves ahead by a minute.
陸の指が、持ち手から、そっとほどける。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: Riku's fingers gently loosen from the handle.
持ち手をにぎる手と、渡す手の、はなれる音。まめが、スプーンを一本、受け皿へ落とす。ちりん。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: The sound of one hand holding the handle and the other letting go. Mame drops a spoon onto the saucer. Ting.
スプーン巻きの最後の穴が、からっぽになる。六つの丸い跡は、もう乾いている。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: The last slot in the spoon roll is empty. The six round marks have dried.
まだ熱いね。 # speaker: naho # expr: smile # bg: cg_finale_cup # en: It's still hot.
奈保は、カップを持ったまま、席にいる。冷めるまで、立たない。 # speaker: narrator # expr: neutral # bg: cg_finale_cup # en: Naho keeps hold of the cup and stays seated. She won't stand until it has cooled.
{lead == "ito":
    母さん、熱いうちは、持つだけでええけ。飲まんでも、座っとって。 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: Mum, while it's hot you only need to hold it. You can sit there without drinking.
- else:
    母さん、熱いうちは持っているだけでいいよ。飲まなくても、ここにいて。 # speaker: sumi # expr: smile # bg: cafe_counter_guest # en: Mum, while it's hot, just holding it is fine. Even if you don't drink, stay here.
}
-> thursday

= thursday
祖母が、自分の券を、眼鏡のつるにはさむ。「これは、木曜の朝ごはんにな。」 # speaker: narrator # expr: neutral # bg: cafe_counter_guest # en: Grandmother tucks her own chit behind the arm of her glasses. "This is for Thursday's breakfast."
奈保は、カップから目を上げずに、言う。「私の券も、木曜。六人分、先に数えておくね。」 # speaker: naho # expr: neutral # bg: cafe_counter_guest # en: Without lifting her eyes from the cup, Naho says, "Mine's for Thursday too. I'll count out six settings ahead of time."
六人。……では、四人ではなくて、六人分、お席をご用意します。 # speaker: riku # expr: smile # bg: cafe_counter_guest # en: Six. Then it's not four. I'll set out seats for six.
木曜も、ちゃんと帰ってくるけね。あの紙の日付は、もう直してもろうたけ。 # speaker: ito # expr: smile # bg: cafe_counter_guest # en: We'll be here on Thursday properly. You've already fixed the date on that paper.
-> harbour

= harbour
昼すぎ、みんなで外へ出る。港の風が、ぬれた石の道を、ゆっくり乾かしていく。 # speaker: narrator # expr: neutral # bg: harbour_wakamatsu # en: After noon everyone steps outside. A wind off the harbour slowly dries the wet stone road.
陸が、旅の箱から、古いラベルを一枚、はがす。「六枚の受け皿」。インクは、もう薄い。 # speaker: narrator # expr: neutral # bg: harbour_wakamatsu # en: Riku peels an old label off the travelling case. "Six Saucers." The ink has faded.
この名前での旅は、これで終わりです。次の旅の箱は、別の名前で出します。 # speaker: riku # expr: neutral # bg: harbour_wakamatsu # en: Our trips under this name end here. I'll send the next case out under a different name.
{lead == "ito":
    最後の最後で、私ら、一番近くの母さんに、一杯出せたね。……遠回りして、よかったわ。 # speaker: ito # expr: smile # bg: harbour_wakamatsu # en: At the very end we managed to pour a cup for the person closest to us. It was worth the detour.
- else:
    一番遠くまで行って、一番近くの人に出しました。遠回りして、よかったです。 # speaker: sumi # expr: smile # bg: harbour_wakamatsu # en: We went the furthest we could, and served the person nearest to us. It was worth the detour.
}
十枚目のカード。｜若松《わかまつ》は、｜筑豊《ちくほう》の石炭を船で積み出した港。いまも、水辺には、古い｜商《あきな》いの建物が残っている。 # note: harbour # speaker: narrator # expr: neutral # bg: harbour_wakamatsu # en: The tenth casebook card. Wakamatsu was a port that shipped coal from Chikuhō. Historic commercial buildings still stand along the waterfront.
まめが、ポケットから顔を出して、水の上の船を見る。ぬれた指が、一本だけ、波の方を指す。 # speaker: narrator # expr: neutral # bg: harbour_wakamatsu # en: Mame peeks out of a pocket and looks at the boats on the water. One wet finger points towards the waves.
-> epilogue

= epilogue
夜。店の台は、きれいに拭かれている。台の上には、カップが一つ、ふせてある。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Night. The café counter has been wiped clean. One cup sits upside down on it.
壁のこよみに、鉛筆の字が一行、増えている。近所のフサが、帰りぎわに、書いていったらしい。 # speaker: narrator # expr: neutral # bg: cafe_night # en: A new line of pencil has appeared on the wall calendar. It seems Fusa from next door wrote it on her way home.
「ペーパームーンの晩、ここで。」 # speaker: narrator # expr: neutral # bg: cafe_night # en: "Paper Moon evening, here."
いい字ね。……まあ、消しゴムで消せるように、鉛筆なんでしょうけど。 # speaker: naho # expr: smile # bg: cafe_night # en: Nice handwriting. Though I suppose she used pencil so it could be rubbed out.
消さなくて、いいと思います。晩は、私がコーヒーを｜淹《い》れます。 # speaker: riku # expr: smile # bg: cafe_night # en: I don't think we need to erase it. I'll make the coffee that evening.
陸が、帳面を閉じて、台の端にのせる。「この帳面は、次の旅の人にも、貸します。」 # speaker: narrator # expr: neutral # bg: cafe_night # en: Riku closes the claim book and rests it on the edge of the counter. "I'll lend this book to someone on the next trip as well."
読んだ人が、また、誰かに一杯、出すかもしれませんね。 # speaker: sumi # expr: smile # bg: cafe_night # en: Whoever reads it might go on to pour a cup for somebody else.
-> chapter_end

= chapter_end
旅の箱は、戸口で、朝を待つ。ラベルのはがれたふたの上に、スプーンは、もう一本もない。 # speaker: narrator # expr: neutral # bg: cafe_night # en: The case waits at the door for morning. On its lid, where the label was peeled away, there is not a single spoon left.
でも、中から、小さな音がする。まめが、空っぽの箱の中で、次の旅の｜拍子《ひょうし》を、ひとりで、とっている。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Yet a small sound comes from inside. In the empty case Mame is quietly tapping out the beat of the next journey, all alone.
第一巻　六杯目は誰に。おわり。 # speaker: narrator # expr: neutral # bg: cafe_night # en: Volume 1, Who Gets the Sixth Cup? The end.
-> END

=== function check_link(a, b) ===
// Recorded only after the invitation is accepted. It gives no partial verdict during the move.
~ return served && ((a == "娘たちが自分で書いた注文" && b == "糸と澄より") || (a == "糸と澄より" && b == "娘たちが自分で書いた注文") || (a == "六枚目の注文票" && b == "糸と澄より") || (a == "糸と澄より" && b == "六枚目の注文票"))
