// Case 1. Tags: by (speaker expression; no `by` = narration, `by: narrator` also clears the stage), on (who is on stage), en, bg, title, music, amb, sfx, order, serve, msg (thread, "me" = sent), doc, voice, evidence.
// A line with no `en` is a deciding clue: the player has to read it.
VAR served = ""
VAR shown = ""
VAR guess = ""
VAR misses = 0
-> opening

=== opening ===
砂糖つぼから、手が出ていた。 # title: 水曜日　昼 # bg: cg_wet_hand # music: none # amb: none # en: There was a hand sticking out of the sugar bowl.
緑色で、ぬれている。母が拭いていた受け皿を、しっかりつかんでいる。 # en: It was green, and wet, and it had a firm grip on the saucer my mother was drying.
あら。放してちょうだい。 # by: naho neutral # bg: cafe_day # en: Oh. Let go, please.
母が引く。手も引く。 # en: My mother pulls. So does the hand.
うちの店には、河童が住んでいる。名前は、まめ。砂糖が好きで、皿を集めるのも好きだ。 # on: mame neutral # en: A kappa lives in our café. His name is Mame. He likes sugar, and he likes collecting plates.
澄さん、配達の帳面を、ぬれない所に移してもらえますか。 # by: riku neutral # music: day # en: Sumi, could you move the delivery book somewhere dry?
陸さんは、配達のために来てもらっている料理人だ。旅先まで行って、コーヒーを一杯ずつ届けてくれる。 # en: Riku is a cook we hired for the deliveries. He travels out and brings people their coffee, one cup at a time.
帳面を持ち上げると、今週の欄が見えた。配達の丸は、五つ。 # sfx: paper # en: When I pick up the book, I see this week's column. Five deliveries are circled.
でも、流しには、洗ったばかりのスプーンが六本ある。 # en: But there are six freshly washed spoons in the sink.
配達は五件なのに、どうして六本？ # by: sumi neutral # en: Five deliveries. So why six spoons?
陸さんの手が、少しだけ止まった。 # on: riku surprised # en: Riku's hands stop, just for a moment.
……一本、多く洗ったのかもしれません。 # by: riku neutral # en: ...Maybe I washed one too many.
まめの手は、まだ受け皿を放さない。よく見ると、それは今朝、六枚目に出した皿だった。 # en: Mame still won't let go of the saucer. Looking closer, it is the sixth one we put out this morning.
六枚目の皿。六本目のスプーン。そして、丸が一つ足りない帳面。 # en: A sixth saucer. A sixth spoon. And a book that is one circle short.
+ [「六件目があったんですか」と聞く # en: Ask, "Was there a sixth delivery?"]
    六件目は……今回は、ありません。 # by: riku serious # en: A sixth... not this time, no.
    「今回は」という言い方が、少し気になった。 # en: Something about that "this time" bothers me.
+ [何も言わずに、帳面を見つめる # en: Say nothing, and study the book]
    六つ目の欄には、丸の代わりに、薄い鉛筆の跡がある。何かを書いて、消したみたいに。 # en: Where a sixth circle should be, there is a faint pencil mark. As if something had been written and rubbed out.
    あの、その欄は……まだ、途中なので。 # by: riku embarrassed # en: Um, that column is... still in progress.
- 入り口のベルが鳴った。 # by: narrator # sfx: bell # en: The bell over the door rings.
-> ito_visit

=== ito_visit ===
ただいま。ああ、寒かった。 # by: ito smile # en: I'm back. Ooh, it's cold out.
姉の糸だ。昔はこの店で働いていて、今は近くの港で働いている。 # on: ito neutral # en: My sister, Ito. She used to work in this café. Now she works down at the harbour.
座るより先に、注文が飛んでくる。 # en: Her order arrives before she has even sat down.
-> ito_order
= ito_order
いつものブレンド、砂糖抜きで。ミルクは入れんで、横に付けといて。 # by: ito smile # order: ito
+ [お出しする # serve: ito]
{
- served == "blend,nosugar,side":
    そうそう、これ。{misses > 0:今度は正解。|さすが、私の妹。} # by: ito smile # sfx: cup # en: That's the one.
    ~ misses = 0
    -> ito_talk
- served ? "iced":
    ~ misses++
    冷たっ。私の「いつもの」は、温かいブレンドよ。 # by: ito serious # en: That's cold! My usual is a hot blend.
- served ? "blend,sugar":
    ~ misses++
    あまっ。「抜き」って言ったやろ。入れんでって意味よ。 # by: ito serious # en: So sweet! I said "nuki". It means leave it out.
- served ? "in":
    ~ misses++
    あ、入れたんやね。ミルクは別にしてほしかったんよ。 # by: ito neutral # en: Oh, you poured it in. I wanted the milk separate.
- else:
    ~ misses++
    ミルクがないね。使うけん、横に付けといて。 # by: ito neutral # en: There's no milk. I do want it, just on the side.
}
-> ito_order

= ito_talk
……ねえ、奥に椅子が四つ出とるけど、明日、何かあるん？ # by: ito neutral # en: ...Hey, there are four chairs set out in the back. Is something happening tomorrow?
振り返ると、奥のテーブルに椅子が四つ、きちんと並んでいる。明日は木曜日。定休日だ。 # en: I turn round. Four chairs stand neatly at the back table. Tomorrow is Thursday. We're closed.
母さん、私、澄。三人やろ。あと一つは、誰の？ # by: ito serious # en: Mum, me, you. That's three. Whose is the other one?
+ [「律さんかもしれない」 # en: "It might be Ritsu's."]
    律くん？　ああ、木曜も働きたいって、母さんに頼んどったね。 # by: ito neutral # en: Ritsu? Oh, right. He was asking Mum for a shift on Thursday too.
+ [「椅子を出したのは、誰だろう」 # en: "I wonder who put them out."]
    さあ。今朝、私が前を通った時には、もう出とったよ。まだ受付をしとる時間やった。 # by: ito neutral # en: No idea. They were already out when I walked past this morning. The delivery desk was still open.
- 配達も今日で終わりやし、陸さんも忙しいやろうねえ。 # by: ito neutral # en: The deliveries finish today, too. Riku must have his hands full.
姉はカップを両手で包んで、窓の外を見た。空が、だんだん暗くなってきている。 # en: She wraps both hands around the cup and looks out of the window. The sky is slowly getting darker.
-> kayo_visit

=== kayo_visit ===
ごめんください。食器を引き取りに参りました。 # by: kayo smile # sfx: bell # en: Hello. I'm here to collect the crockery.
佳代さんは、博多の食器屋さんだ。配達で使うカップを、いつも貸してくれる。 # on: kayo neutral # en: Kayo runs a crockery shop in Hakata. She always lends us the cups we use for deliveries.
カウンターには、白いカップと、紺のカップが一つずつ残っている。 # en: One white cup and one navy cup are left on the counter.
外は冷えますね。帰る前に、一杯いただこうかしら。 # by: kayo smile # en: It's chilly out. Perhaps I'll have a cup before I go.
-> kayo_order
= kayo_order
白いほうに、ブレンドをお願いします。紺のほうは、空で結構です。 # by: kayo neutral # order: kayo
+ [お出しする # serve: kayo]
{
- served == "white-full,navy-empty":
    ありがとう。{misses > 0:今度は、ぴったりです。|ええ、空のまま持って帰ります。} # by: kayo smile # sfx: cup # en: Thank you.
    ~ misses = 0
    -> kayo_talk
- served ? "navy-full":
    ~ misses++
    あら、紺にも入れてくださったの。「空で結構です」は、「空のままでかまいません」という意味で言ったんですよ。 # by: kayo neutral # en: Oh, you filled the navy one as well. When I said "kara de kekkō desu", I meant that empty was fine.
- else:
    ~ misses++
    あの、白いほうには、ブレンドをいただきたいのですが。 # by: kayo neutral # en: Um, I would like some blend in the white one, please.
}
-> kayo_order

= kayo_talk
この紺のカップ、ふちが少し欠けているでしょう。帰ったら、直そうと思って。 # by: kayo neutral # en: You see this navy cup has a small chip in the rim? I'm going to mend it when I get home.
昨日までは、きれいでしたよね。 # by: sumi neutral # en: It was fine until yesterday, wasn't it?
ええ。でも、誰も何も言わないの。怒ったりしないのにねえ。 # by: kayo smile # en: It was. But nobody has said a word. I wouldn't be angry, you know.
佳代さんは、包んだカップを数えはじめた。 # on: kayo neutral # sfx: paper # en: Kayo starts to count the cups she has wrapped.
一、二、三……。あら、一つ足りないわ。今回は六つ、お貸ししたはずですけど。 # by: kayo surprised # en: One, two, three... Oh, one is missing. I'm sure I lent you six this time.
六つ、ですか。 # by: sumi serious # en: Six?
はい。控えにも、六つと書いてあります。奈保さんが、「今回は六人だから」とおっしゃって。 # by: kayo neutral # en: Yes. My copy says six as well. Naho told me, "It's six people this time."
控えは、もう一枚の紙だ。店の帳面に何が書いてあっても、相手の手元には、同じ記録が残る。 # by: narrator # en: A "hikae" is the other copy. Whatever our own book says, the same record stays in someone else's hands.
六人目は、いた。うちの帳面では、配達を一号、二号と数える。では、六号のコーヒーは、どこへ行ったんだろう。 # en: So there was a sixth person. In our book, deliveries are numbered one, two and so on. Then where did the coffee for number six go?
-> ritsu_visit

=== ritsu_visit ===
佳代さんと入れ違いに、律さんが裏口から入ってきた。豆の仕入れを担当している人だ。 # on: ritsu neutral # sfx: door # en: As Kayo leaves, Ritsu comes in through the back. He's in charge of buying our beans.
お疲れさまです。あの……二つ、いいですか。僕のと、奈保さんのと。 # by: ritsu neutral # en: Hi. Um... could I get two? One for me, and one for Naho.
母は、三十分ほど前に出かけた。行き先は言わなかった。 # en: My mother went out about half an hour ago. She didn't say where.
-> ritsu_order
= ritsu_order
僕はアイスコーヒーで。奈保さんの分は、奈保さんが戻ってきてから入れてください。 # by: ritsu neutral # order: ritsu
+ [お出しする # serve: ritsu]
{
- served == "me-iced,naho-later":
    ありがとうございます。{misses > 0:はい、それでお願いします。|お代は、二杯分、僕が払います。} # by: ritsu neutral # sfx: cup # en: Thank you.
    ~ misses = 0
    -> ritsu_talk
- served ? "naho-now":
    ~ misses++
    あ、今入れると、冷めてしまいます。戻ってきて「から」で、お願いします。 # by: ritsu embarrassed # en: Ah, if you make it now, it'll go cold. After she gets back, please. After.
- else:
    ~ misses++
    すみません、僕のは、冷たいほうで。 # by: ritsu embarrassed # en: Sorry, I'd like mine cold.
}
-> ritsu_order

= ritsu_talk
奈保さんのカップには、もう小さな紙が付いていた。「すみませんでした」とだけ書いてある。 # by: narrator # en: There is already a little note attached to Naho's cup. All it says is "I'm sorry."
律さん、何を謝るんですか。 # by: sumi neutral # en: Ritsu, what are you apologising for?
いえ、あの、たいしたことでは。……いや、たいしたことかもしれません。 # by: ritsu embarrassed # en: Oh, um, it's nothing much. ...No, maybe it is.
+ [「六号のことですか」 # en: "Is it about number six?"]
    ろ、六号？　どうして六号のことを……。いえ、僕は、受付にいただけです。 # by: ritsu serious # en: N-number six? How do you know about... No, I was only at the desk.
    私は、まだ「六号」としか言っていない。 # en: All I said was "number six".
+ [「木曜の朝番のことですか」 # en: "Is it about the Thursday shift?"]
    それは、その……もう一度だけ、木曜の朝に入りたくて。奈保さんがいる時に。 # by: ritsu embarrassed # en: That's, well... I wanted to work one more Thursday morning. While Naho is here.
    明日は定休日なのに？ # by: sumi neutral # en: But we're closed tomorrow.
- 今朝、配達の受付には誰がいたんですか。 # by: sumi serious # en: Who was at the delivery desk this morning?
僕と陸さんと、記録係のとわさんです。僕ととわさんは、すぐに出ました。書類は、全部とわさんが持っています。 # by: ritsu neutral # en: Riku and me, and Towa, who keeps the records. Towa and I left soon after. She has all the papers.
律さんは、アイスコーヒーを半分残して、帰ってしまった。 # by: narrator # sfx: door # en: Ritsu leaves with half his iced coffee still in the glass.
窓に、雨の粒が一つ、当たった。 # en: A single drop of rain hits the window.
-> evening

=== evening ===
店を閉めたあとも、母は帰ってこなかった。 # title: 水曜日　夜 # bg: cafe_night # music: night # amb: rain # by: narrator # en: We close the café, and my mother still isn't back.
陸さんは、奥で黙って鍋を磨いている。もう三回目だ。 # en: Riku is in the back, silently polishing a pot. It's the third time.
カウンターの上で、携帯が光った。 # sfx: message # en: On the counter, my phone lights up.
渡し場で、人を待っています。もう少しだけ待ってみます。先に食べていてね。 # msg: naho # sfx: message # en: I'm at the ferry landing, waiting for someone. I'll give it a little longer. Go ahead and eat without me.
この雨の中で？ # by: narrator # en: In this rain?
+ [傘を持っていきましょうか。 # msg: naho me # en: Shall I bring you an umbrella?]
    大丈夫、持っています。ありがとう。でもね、待つのも、仕事のうちなのよ。 # msg: naho # sfx: message # en: It's all right, I have one. Thank you. But you know, waiting is part of the job.
+ [誰を待っているんですか。 # msg: naho me # en: Who are you waiting for?]
    届けに来てくれる人。来たら、わかるから。 # msg: naho # sfx: message # en: The person coming to deliver something. You'll see when they get here.
- 母は、配達を待っている。来るはずだった、六杯目を。 # by: narrator # en: My mother is waiting for a delivery. The sixth cup, the one that should have come.
書類を持っているのは、とわさんだ。今ごろは、名古屋行きの列車の中だろう。 # en: Towa has the papers. By now, she'll be on the train to Nagoya.
-> towa

= towa
+ [とわさん、六号の書類を見せてもらえませんか。 # msg: towa me # en: Towa, could you show me the papers for number six?]
+ [六号は、本当に中止になったんですか。 # msg: towa me # en: Was number six really cancelled?]
- お、来たね。澄さんなら、聞いてくると思ってた。 # msg: towa # sfx: message # en: Ah, there you are. I thought you'd be the one to ask.
先に言っておくけど、誰が何をしたかは、私の口からは言わないよ。記録係は、書いたもので答えるのが決まりだから。 # msg: towa # sfx: message # en: Just so you know, I'm not going to tell you who did what. A record keeper answers with what's written down. That's the rule.
だから、自分で読んで。まずは、これ。奈保さんが書いた原票。 # msg: towa # sfx: message # doc: genpyo # en: So read it for yourself. First, this one. It's the original order, in Naho's writing.
母は、「次回には回さないで」と書いている。母が延ばしたわけじゃない。 # by: narrator # en: My mother wrote "Don't move it to the next run". So she wasn't the one who put it off.
次は、これ。同じ朝に書かれた、もう一枚の紙。 # msg: towa # sfx: message # doc: furikae # en: Next, this. Another slip, written that same morning.
「振替」。別の日に移すことだ。数え間違いで、こんな紙はできない。 # by: narrator # en: "Furikae". Moving something to another day. You don't get a slip like this from miscounting.
+ [この紙を書いたのは、誰ですか。 # msg: towa me # en: Who wrote this slip?]
+ [名前が書いてありませんね。 # msg: towa me # en: There's no name on it.]
- 名前は書かない決まりなの。その代わり、誰が書く役目かは、受付の決まりを読めばわかるよ。 # msg: towa # sfx: message # doc: kimari # en: Names don't go on it. But read the rules for the desk, and you'll know whose job it is to write one.
書くのは、配達を引き受けた本人。受付にいた陸さんか、律さんのどちらかだ。 # by: narrator # en: It's written by whoever took on the delivery. Either Riku or Ritsu, who were both at the desk.
二人とも、怪しい。陸さんは話をそらした。律さんは、何かを隠している。 # en: They're both acting suspiciously. Riku dodged the question. Ritsu is hiding something.
-> ritsu_chat

= ritsu_chat
律さんに、もう一度聞いてみよう。聞き方を間違えると、返事が来なくなりそうだ。 # by: narrator # en: I'll ask Ritsu once more. If I put it the wrong way, he may stop answering.
+ [責めているわけではありません。何があったのか、聞かせてください。 # msg: ritsu me # en: I'm not blaming you. Please tell me what happened.]
    ……ありがとうございます。実は、紺のカップを欠けさせたのは、僕です。 # msg: ritsu # sfx: message # en: ...Thank you. The truth is, I'm the one who chipped the navy cup.
    奈保さんに謝りたくて。でも、みんながいる所では言えなくて。だから、木曜の朝に入りたかったんです。 # msg: ritsu # sfx: message # en: I wanted to apologise to Naho, but I couldn't say it in front of everyone. That's why I wanted the Thursday morning shift.
+ [どうして隠していたんですか。 # msg: ritsu me # en: Why were you hiding it?]
    すみません。 # msg: ritsu # sfx: message # en: I'm sorry.
    それきり、返事が止まった。五分後、長いメッセージが届いた。 # by: narrator # en: After that, nothing. Five minutes later, a long message arrives.
    怒られると思って、言えませんでした。紺のカップを欠けさせたのは、僕です。木曜の朝、奈保さんに謝るつもりでした。 # msg: ritsu # sfx: message # en: I thought I'd be in trouble, so I couldn't say it. I'm the one who chipped the navy cup. I was going to apologise to Naho on Thursday morning.
- 六号のことは、書類を見てください。僕が受付で何をしたかも、そこに残っています。 # msg: ritsu # sfx: message # en: As for number six, please look at the papers. What I did at the desk is recorded there too.
律さんの秘密は、カップだった。でも、それだけでは、六号を動かしていない証拠にはならない。 # by: narrator # en: Ritsu's secret was the cup. But that alone doesn't prove he didn't move number six.
-> record

= record
受付での会話の記録、見つけたよ。発言した人は、番号で書いてある。列車がトンネルに入るから、声でも送っておくね。 # msg: towa # sfx: message # en: I found the record of what was said at the desk. The speakers are listed by number. We're going into a tunnel, so I'll send it as a voice message too.
一番、「では、六号をお届けします。」二番、「はい。私は受付に立ち会います。」 # msg: towa # voice: record # sfx: message # doc: kiroku
あとは、番号と名前が結びつけばいい。 # by: narrator # en: Now I only need to match the numbers to the names.
出席票は、別の袋に入ってた。これで全部。じゃあ、あとは澄さんの仕事だね。 # msg: towa # sfx: message # doc: shusseki # en: The attendance slip was in a different envelope. That's everything. The rest is up to you.
五枚の紙が、カウンターに並んだ。 # by: narrator # sfx: paper # en: Five sheets of paper, laid out along the counter.
+ [六号を次回に回したのは、陸さんだ。 # en: It was Riku who moved number six.]
    ~ guess = "riku"
+ [六号を次回に回したのは、律さんだ。 # en: It was Ritsu who moved number six.]
    ~ guess = "ritsu"
+ [まだ、決められない。 # en: I can't decide yet.]
    ~ guess = "none"
- 入り口のベルが、静かに鳴った。 # by: narrator # sfx: bell # en: The bell over the door rings softly.
ただいま。……来なかったわ。 # by: naho neutral # en: I'm home. ...They didn't come.
母の肩は、傘を差していたのに、ぬれていた。奥で、鍋を磨く音が止まった。 # en: My mother's shoulders are wet, in spite of the umbrella. In the back, the sound of polishing stops.
明日の朝、話そう。書いてあることを、全部読んでから。 # by: narrator # en: Tomorrow morning, we'll talk. Once I've read everything that's written here.
今日わからなかった言葉を、寝る前に黒板に書いてみた。 # review: night # en: Before bed, I write the words I didn't know today on the menu board.
-> morning

=== morning ===
雨は上がっていた。 # title: 木曜日　朝 # bg: cafe_day # music: day # amb: none # by: narrator # en: The rain has stopped.
定休日なのに、カウンターには三人も座っている。まだ帰りたくない佳代さんと、港へ行く前の姉。そして、母。 # en: We're closed, and yet three people are at the counter. Kayo, who isn't ready to go home. My sister, on her way to the harbour. And my mother.
昨日は、ゆっくりできなかったでしょう。何か入れましょうか。 # by: sumi smile # en: You didn't get to rest yesterday. Shall I make you something?
-> naho_order
= naho_order
私の分は後回しにして。急いでいる糸を先に。佳代さんは、その次にお願い。 # by: naho smile # order: naho
+ [お出しする # serve: naho]
{
- served == "ito,kayo,naho":
    {misses > 0:うん、その順番。|ありがとう。よく聞いてくれているのね。} # by: naho smile # sfx: cup # en: Lovely, thank you.
    ~ misses = 0
    -> naho_talk
- served ? "naho,":
    ~ misses++
    私は後でいいのよ。「後回し」は、順番を後にすること。 # by: naho neutral # en: I can wait. "Atomawashi" means putting something later in the order.
- else:
    ~ misses++
    糸は、もうすぐ出なくちゃいけないの。糸が一番先よ。 # by: naho neutral # en: Ito has to leave soon. She goes first.
}
-> naho_order

= naho_talk
いつもそうだ。母は、自分のことを後回しにする。 # by: narrator # en: It's always like this. My mother puts herself last.
昨日も、そうだったんですか。渡し場で。 # by: sumi neutral # en: Was it like that yesterday too? At the ferry landing?
……二時間くらいね。でも、雨の港も、きれいだったのよ。 # by: naho smile # en: ...About two hours. But you know, the harbour is lovely in the rain.
台所の入り口で、陸さんが動かなくなっていた。手には、五人分のトースト。 # on: riku surprised # en: Riku is standing frozen in the kitchen doorway. He's holding toast for five.
二時間……？　あの雨の中を、ですか。 # by: riku serious # en: Two hours...? In that rain?
陸さん、律さんにも来てもらいました。六号の話をしてもいいですか。 # by: sumi serious # music: truth # en: Riku, I've asked Ritsu to come too. May we talk about number six?
-> truth

=== truth ===
{guess == "riku":昨日の夜から、答えは決めてある。でも、名前を言うだけでは、だめだ。|昨日の夜の考えが正しいかどうか確かめるために、書いてあることを、順番に読んでいく。} # by: narrator # en: I'll go through what is written, one step at a time.
澄、六号って、ただの数え間違いやないん？ # by: ito neutral # en: Sumi, wasn't number six just a miscount?
-> q1
= q1
数え間違いではないと、わかる一行を見せよう。 # by: narrator # en: Show the line that proves this was not a miscount.
+ [この一行を見せる # evidence: 1]
{
- shown == "furikae2":
    「今回から次回へ振替」。誰かが、わざわざ紙に書いて、六号を動かしたんです。 # by: sumi serious # sfx: thread # en: Someone took the trouble to write this down, and moved number six.
    -> q2
- shown == "genpyo3":
    母が次回を断っていたことは、これでわかる。でも、そのあと何が起きたかは、別の紙だ。 # by: narrator # en: This shows my mother said no to the next run. But what happened after that is on a different sheet.
- else:
    うーん、それだけやと、まだ間違いかもしれんよ。 # by: ito neutral # en: Hmm. That alone could still be a mistake.
}
-> q1

= q2
でも、振替票に名前はないんですよね。誰が書いたか、わからないのでは。 # by: kayo neutral # en: But there's no name on the transfer slip. So we can't tell who wrote it, can we?
-> q2_ask
= q2_ask
振替票を書くのは誰の役目か、わかる一行を見せよう。 # by: narrator # en: Show the line that tells us whose job it is to fill in the slip.
+ [この一行を見せる # evidence: 2]
{
- shown == "furikae3" || shown == "furikae4" || shown == "kimari2":
    書くのは、配達を引き受けた本人だけです。とわさんも、本人が書いたと確認しています。 # by: sumi serious # sfx: thread # en: Only the person who took on the delivery writes it. And Towa confirmed that they did.
    -> q3
- else:
    それは、書いた人の役目とは、違うお話みたいですね。 # by: kayo neutral # en: That seems to be about something else, not whose job it was.
}
-> q2_ask

= q3
僕も……受付にいました。それは、本当です。 # by: ritsu serious # en: I was... at the desk too. That's true.
-> q3_ask
= q3_ask
一番と二番、配達を引き受けたのはどちらか。それがわかる一行を見せよう。 # by: narrator # en: Speaker one or speaker two: who took on the delivery? Show a line that tells us.
+ [この一行を見せる # evidence: 3]
{
- shown == "kiroku2" || shown == "kiroku3":
    二番は「立ち会います」と言っています。だから、「お届けします」と言った一番が、配達を引き受けた人です。 # by: sumi serious # sfx: thread # en: Speaker two says they will be the witness. So speaker one, who says they'll deliver it, is the one who took it on.
    -> q4_ask
- else:
    その紙には、誰が何を言ったかは、書いてありません。 # by: ritsu neutral # en: That one doesn't say who said what.
}
-> q3_ask

= q4_ask
では、一番は誰か。最後の一行を見せよう。 # by: narrator # en: Then who is speaker one? Show the last line.
+ [この一行を見せる # evidence: 4]
{
- shown == "shusseki2":
    -> named
- shown == "shusseki3":
    二番は、僕です。立ち会っただけですが……止めなかった責任は、あります。 # by: ritsu serious # en: Speaker two is me. I was only the witness... though I'm to blame for not stopping it.
- else:
    番号と名前が、一緒に書いてある紙があったよね。 # by: ito neutral # en: There was a sheet with the numbers and the names together, wasn't there?
}
-> q4_ask

= named
一番は、陸さん。六号を次回に回したのは、あなたですね。 # by: sumi serious # sfx: thread # music: none # en: Speaker one is Riku. You're the one who moved number six to the next run.
陸さんは、トーストの皿を、そっとテーブルに置いた。 # on: riku serious # sfx: cup # en: Riku gently sets the plate of toast on the table.
……はい。僕が書きました。 # by: riku serious # en: ...Yes. I wrote it.
-> confess

=== confess ===
配達が終わったら、僕の仕事も終わりです。六号を届けたら、もう、この店に来る理由がない。 # by: riku embarrassed # music: warm # en: When the deliveries end, so does my job. Once I'd delivered number six, I'd have no reason to come here any more.
一週間だけ、延ばしたかったんです。もう一度だけ、木曜の朝に、四人で朝ごはんを食べたくて。 # by: riku embarrassed # en: I only wanted to put it off for a week. I wanted the four of us to have breakfast together, just one more Thursday.
四つ目の椅子。あれは、陸さんの椅子だった。 # by: narrator # en: The fourth chair. It was Riku's.
奈保さんが待っているとは、知りませんでした。届け先の紙も、開けていません。……本当に、すみませんでした。 # by: riku serious # en: I didn't know Naho would be waiting. I never opened the sheet that says who it was for. ...I'm truly sorry.
+ [「どうして、母に言わなかったんですか」 # en: "Why didn't you tell my mother?"]
    断られるのが、怖かったんです。「もう少しいてもいいですか」と、一言、聞けばよかった。 # by: riku embarrassed # en: I was afraid she'd say no. I should have just asked: may I stay a little longer?
+ [「届け先を見てください」 # en: "Please look at who it's for."]
    僕が見ても、いいんでしょうか。 # by: riku surprised # en: Is it all right for me to look?
    いいのよ。あなたが見ないと、始まらないの。 # by: naho smile # en: It is. Nothing can start until you do.
- 母は、エプロンのポケットから、小さな封筒を出した。六号の届け先が入っている。 # on: naho neutral # sfx: paper # en: My mother takes a small envelope from her apron pocket. Inside is the name of the person number six is for.
陸さん、読んでくれる？ # by: naho smile # en: Riku, would you read it for me?
陸さんは封を開けて、しばらく、何も言わなかった。 # on: riku surprised # sfx: paper # doc: todoke # en: Riku opens it, and for a while he says nothing at all.
+ [その一行を、声に出して読む # en: Read the line aloud]
- 受取人は、「この一杯を届けに来た人」。……つまり。 # by: sumi surprised
最後の一杯は、最初から、あなたの分だったのよ。渡し場で、一緒に飲もうと思って。 # by: naho smile # en: The last cup was yours from the very beginning. I thought we could drink it together at the ferry landing.
陸さんは、自分のコーヒーを、自分で延ばしていたのだ。 # by: narrator # en: The coffee Riku had put off was his own.
何それ。……二人とも、言葉が足りんのよ。 # by: ito smile # en: Honestly. ...The two of you just don't say enough.
陸さんは振替票を出した。「次回」に、線を一本。字は、消さない。その横に、「今回」と書いて、自分の名前も書いた。 # on: riku serious # sfx: paper # en: Riku takes out the transfer slip. He draws one line through "next run", without rubbing it out. Beside it he writes "this run", and then his own name.
律さんは母に頭を下げ、佳代さんは欠けたカップを見て笑った。謝る人が二人もいる、変な木曜日だ。 # by: narrator # en: Ritsu bows to my mother. Kayo looks at the chipped cup and laughs. What an odd Thursday, with two people saying sorry.
さあ、六杯目を入れましょう。 # by: sumi smile # en: Now then. Let's make the sixth cup.
-> last_order

=== last_order ===
陸さんは、いつも人の注文ばかり聞いている。だから、今日は私が聞く番だ。 # by: narrator # en: Riku is always taking other people's orders. So today, it's my turn to take his.
-> riku_order
= riku_order
では……温かいブレンドを。ミルクはたっぷり入れて、砂糖は、抜いてください。 # by: riku embarrassed # order: riku
+ [お出しする # serve: riku]
{
- served == "blend,nosugar,in":
    -> done
- served ? "iced":
    えっと、温かいほうを、お願いします。 # by: riku smile # en: Er, a hot one, please.
- served ? "blend,sugar":
    少し、甘いです。砂糖は「抜いて」と……。いえ、これでも、うれしいです。 # by: riku embarrassed # en: It's a little sweet. I did say to leave out the sugar... No, I'm happy with this too.
- else:
    ミルクは、カップの中に入れてもらえますか。たっぷり。 # by: riku embarrassed # en: Could you put the milk in the cup, please? Plenty of it.
}
-> riku_order

= done
あ、でも、皆さんの分が先です。僕の分は、後回しで……。 # by: riku embarrassed # sfx: cup # en: Oh, but everyone else first. Mine can wait...
後回しは、もうなし。 # by: naho smile # en: No more putting it off.
砂糖つぼから、ぬれた手が出てきた。ずっと放さなかった六枚目の受け皿を、陸さんの前に、ことんと置く。 # by: narrator # sfx: cup # en: A wet hand comes out of the sugar bowl. It takes the sixth saucer, the one it has never let go of, and sets it down in front of Riku with a clunk.
まめは、最初から、誰の皿か知っていたらしい。 # on: mame neutral # en: Mame, it seems, had known whose saucer it was all along.
いただきます。 # by: narrator # bg: cg_finale_cup # en: "Itadakimasu."
帳面の今週の欄に、私は六つ目の丸を書いた。 # sfx: paper # en: In this week's column of the book, I draw a sixth circle.
来週の欄にも、小さく、一つ。来週からは木曜日も、店を開けることになったから。 # en: And one more, a small one, in next week's. From next week, we're opening on Thursdays too.
-> END
