// Case 2. Tags are explained at the top of case1.ink. New: `# evidence: <n> pair` asks for two lines; `shown` is then "a+b" in either order.
// A line with no `en` is a deciding clue: the player has to read it.
VAR served = ""
VAR shown = ""
VAR guess = ""
VAR misses = 0
-> opening

=== opening ===
白い布の上で、かっぱの影が、ゆっくりとおじぎをした。 # title: 木曜日　昼 # bg: cg_shadow_bow # music: none # amb: none # en: On the white cloth, the shadow of a kappa takes a slow bow.
頭を下げたところで、小指が、ぴくっと動く。 # en: Just as its head goes down, its little finger twitches.
もう一度、おじぎ。小指が、ぴくっ。さっきと、まったく同じところで。 # en: It bows again. The finger twitches. At exactly the same point as before.
今の、まめじゃないよね？ # by: sumi surprised # en: That wasn't Mame just now, was it?
砂糖つぼから、ぬれた手が出てきて、横に揺れた。違う、と言いたいらしい。 # by: narrator # bg: cafe_day # music: day # en: A wet hand comes out of the sugar bowl and waves from side to side. It seems to be saying no.
うちの店に住んでいる河童、まめは、朝から影絵の稽古に夢中だ。 # on: mame neutral # en: Mame, the kappa who lives in our café, has been glued to the shadow-play rehearsal since morning.
今日から、木曜日も店を開ける。その最初の夜に、影絵の一座「ペーパームーン」が、ここで公演をする。 # en: From today, we open on Thursdays too. On this first night, a shadow-play troupe called Paper Moon is performing here.
すみません、カウンターの端を貸していただけますか。大事な物なので、ぬれない所に置きたくて。 # by: uta neutral # en: Excuse me, could I borrow the end of the counter? This is important, so I want to keep it somewhere dry.
ウタさんは、一座でいちばん若い人だ。布に包んだ四角い物を、両手で運んできた。 # en: Uta is the youngest in the troupe. She carries over something square, wrapped in cloth, with both hands.
布の結び目に、赤い札が付いている。「売約済み」。 # en: A red tag hangs from the knot in the cloth. "Baiyaku-zumi."
売約済み……もう売れた、ということですか。 # by: sumi neutral # en: "Baiyaku-zumi"... Does that mean it's already been sold?
はい、買う方が決まっています。トキさんが紙を切って作った、かっぱの原画です。世界に一枚しかありません。 # by: uta neutral # en: Yes, it's promised to a buyer. It's the original kappa, cut from paper by Toki. There's only one in the world.
私、原画の保管を任されたのは、初めてなんです。プログラムに名前が載るのも。 # by: uta surprised # sfx: paper # doc: program # en: It's the first time I've been trusted with looking after the original. And the first time my name is in the programme.
「保管　ウタ」。ウタさんは、その一行を、指でそっとなでた。 # by: narrator # on: uta neutral # en: "Safekeeping: Uta." She runs a finger gently along that one line.
ウタさんが稽古に戻ったあと、私は布の結び目を見て、首をかしげた。 # by: narrator # en: After Uta goes back to rehearsal, I look at the knot in the cloth and tilt my head.
札がない。その代わりに、カウンターに、ぬれた指の跡が三つ。 # en: The tag is gone. In its place, there are three wet fingerprints on the counter.
……まめ。 # by: sumi serious # en: ...Mame.
+ [「今すぐ返しなさい」 # en: "Give it back right now."]
    砂糖つぼのふたが、内側から、かちゃんと閉まった。 # by: narrator # sfx: cup # en: The lid of the sugar bowl clinks shut, from the inside.
+ [「あとで、ちゃんと返してね」 # en: "Give it back later, all right?"]
    砂糖つぼの中から、返事の代わりに、水の音がした。 # by: narrator # en: Instead of an answer, there is a splash from inside the sugar bowl.
- 布の中身は、ちゃんとある。札は、あとで返せばいい。その時は、そう思った。 # by: narrator # en: What was inside the cloth is still there. We can return the tag later. That's what I thought at the time.
-> toki_visit

=== toki_visit ===
一枚、終わり。……コーヒー。 # by: toki neutral # sfx: spoon # en: One done. ...Coffee.
はさみを置いて、トキさんがカウンターに座った。原画を切った人だ。言葉は少ない。 # on: toki neutral # en: Toki puts down her scissors and sits at the counter. She is the one who cut the original. She doesn't say much.
-> toki_order
= toki_order
温かいブレンド。砂糖は控えめ、ミルクは多めで。 # by: toki neutral # order: toki
+ [お出しする # serve: toki]
{
- served == "blend,sugar-less,milk-more":
    ……うん。{misses > 0:これだ。|いい手だね。} # by: toki smile # sfx: cup # en: ...Mm. Good.
    ~ misses = 0
    -> toki_talk
- served ? "iced":
    ~ misses++
    手が冷えると、はさみが動かない。温かいのを。 # by: toki serious # en: My scissors won't move if my hands get cold. A hot one.
- served ? "sugar-more":
    ~ misses++
    甘すぎる。「控えめ」は、少なめってことだよ。 # by: toki serious # en: Too sweet. "Hikaeme" means on the light side.
- served ? "sugar-none":
    ~ misses++
    砂糖が入ってない。控えめでも、少しは欲しいんだ。 # by: toki neutral # en: There's no sugar. Light, but I do want a little.
- else:
    ~ misses++
    ミルクは多め。たっぷり入れとくれ。 # by: toki neutral # en: Plenty of milk. Be generous.
}
-> toki_order

= toki_talk
さっきのおじぎ、二回とも、小指が同じところで動きましたね。 # by: sumi neutral # en: In that bow just now, the little finger moved at the same point both times.
……よく見てるね。人の手で、まったく同じ動きは、二度とできないよ。 # by: toki surprised # en: ...You have good eyes. A human hand can never make exactly the same movement twice.
どういう意味か聞く前に、トキさんはカップに口を付けた。 # by: narrator # on: toki neutral # en: Before I can ask what she means, she has raised the cup to her lips.
+ [「原画を売るのは、寂しくないですか」 # en: "Isn't it sad, selling the original?"]
    寂しいさ。でも、切るのが私の仕事。売るのは、別の者の仕事だ。 # by: toki neutral # en: Of course it is. But cutting is my job. Selling is someone else's.
+ [「もう一枚、同じものは作れませんか」 # en: "Couldn't you make another one the same?"]
    似たものなら切れる。でも、それは別の一枚だ。切るのは私の仕事で、売るのは、別の者の仕事。 # by: toki neutral # en: I can cut something similar. But that's a different piece. Cutting is my job. Selling is someone else's.
- トキさんは、紙の切れ端で、小さな河童の手を切って、砂糖つぼの横に置いていった。 # by: narrator # sfx: paper # en: From a scrap of paper, Toki cuts a tiny kappa hand, and leaves it beside the sugar bowl.
-> sen_visit

=== sen_visit ===
本日は、場所をお貸しくださいまして、ありがとうございます。 # by: sen neutral # en: Thank you very much for letting us use your café today.
センさんは、一座の世話をしている。荷物も、宿も、お弁当も、全部この人が手配するそうだ。 # on: sen neutral # en: Sen looks after the troupe. The luggage, the inns, the lunches: I hear he arranges all of it.
-> sen_order
= sen_order
私以外の三人に、温かいブレンドをお願いいたします。私は、お水で結構です。 # by: sen neutral # order: sen
+ [お出しする # serve: sen]
{
- served == "sen-water,crew-blend":
    ありがとうございます。{misses > 0:はい、これで全員分です。|皆、喜びます。} # by: sen neutral # sfx: cup # en: Thank you very much.
    ~ misses = 0
    -> sen_talk
- served ? "sen-blend":
    ~ misses++
    あ、いえ、私の分は……。「私以外」と申しました。私は、お水だけで。 # by: sen embarrassed # en: Ah, no, not for me... I said "everyone except me". Just water for me, please.
- else:
    ~ misses++
    申し訳ございません。水をいただくのは、私だけです。三人には、ブレンドを。 # by: sen embarrassed # en: I'm so sorry. I'm the only one having water. Blend for the other three, please.
}
-> sen_order

= sen_talk
センさんは、水のコップの横に、封筒を三つ並べた。どれも、ぺたんこだ。 # by: narrator # on: sen serious # sfx: paper # en: Next to his glass of water, Sen lines up three envelopes. All of them are flat.
+ [「お給料の封筒ですか」 # en: "Are those pay envelopes?"]
    ええ。公演の夜に、必ず三人に渡します。それだけは、一度も遅れたことがございません。 # by: sen neutral # en: Yes. I always hand them to the three on the night of a show. That's the one thing I have never been late with.
+ [「今夜は、お客さんがたくさん来そうですね」 # en: "It looks like you'll have a big audience tonight."]
    ……夜は、雨だそうです。雨の日は、どうしても。でも、三人のお給料だけは、必ず今夜渡します。 # by: sen serious # en: ...They say it will rain tonight. On rainy days, well. But I will hand those three their pay tonight, without fail.
- センさんは封筒を数えた。三つしかないのに、二回も。 # by: narrator # on: sen neutral # en: Sen counts the envelopes. There are only three, but he counts them twice.
-> aya_visit

=== aya_visit ===
四時半を過ぎたころ、知らないお客さんが入ってきた。平たい包みを、胸に抱えている。 # by: narrator # on: aya neutral # sfx: bell # en: A little after half past four, a customer I don't know comes in, holding a flat parcel to her chest.
今、よかですか。電車まで、ちょっと時間があるけん。 # by: aya smile # en: Is it all right to come in? I've got a little time before my train.
-> aya_order
= aya_order
ぬれると困る荷物やけん、窓から離れた席がよか。飲み物は後でいいけん、先に、トーストだけお願い。 # by: aya neutral # order: aya
+ [お出しする # serve: aya]
{
- served == "seat-back,toast-now,drink-later":
    わあ、よか匂い。{misses > 0:うん、ばっちり。|ここなら、ぬれんね。} # by: aya smile # sfx: cup # en: Ooh, that smells good.
    ~ misses = 0
    -> aya_talk
- served ? "seat-window":
    ~ misses++
    ごめん、窓際は困ると。「離れた席」って、遠い席のこと。雨が入ったら大変やけん。 # by: aya surprised # en: Sorry, not by the window. "Hanareta seki" means a seat away from it. It'd be awful if the rain got in.
- served ? "drink-now":
    ~ misses++
    あ、飲み物は後でよかよ。先に食べたいけん。 # by: aya neutral # en: Oh, the drink can wait. I'd like to eat first.
- else:
    ~ misses++
    トーストは、今ちょうだい。おなかがすいとうと。 # by: aya neutral # en: Can I have the toast now? I'm starving.
}
-> aya_order

= aya_talk
陸さんが焼いたトーストを、お客さんは、うれしそうに食べはじめた。包みは、膝の上に置いたままだ。 # by: narrator # on: aya smile # en: Riku made the toast, and she tucks into it happily. The parcel stays on her lap.
+ [「大事なお荷物なんですね」 # en: "That parcel must be important."]
    十年ぶりに、自分のためだけに買い物したと。早く帰って、壁に掛けたくてね。 # by: aya smile # en: It's the first thing I've bought just for myself in ten years. I can't wait to get home and hang it on the wall.
+ [「今夜の影絵は、ご覧にならないんですか」 # en: "Aren't you staying for the shadow play tonight?"]
    見たいっちゃけど、雨がひどくなる前に帰らんと。これを、ぬらしたくないけん。 # by: aya neutral # en: I'd love to, but I need to get home before the rain gets bad. I don't want this getting wet.
- あ、もうこんな時間。コーヒーは、次に来た時にゆっくり飲むけん。ごちそうさま。 # by: aya surprised # sfx: door # en: Oh, look at the time. I'll have that coffee next time, when I can take it slowly. Thank you!
-> jin_visit

=== jin_visit ===
五時ごろ、眼鏡の人が来た。壁の時計と、舞台と、自分の財布を、順番に見ている。 # by: narrator # on: jin neutral # sfx: bell # en: At around five, a man in glasses comes in. He looks at the clock, at the stage, and at his own wallet, one after another.
-> jin_order
= jin_order
アイスコーヒーをください。それと、領収書をお願いします。宛名は、店の名前ではなく、僕の名前で。ジンです。 # by: jin neutral # order: jin
+ [お出しする # serve: jin]
{
- served == "iced,receipt,to-jin":
    ありがとうございます。{misses > 0:はい、これで間違いありません。|きれいな字ですね。} # by: jin neutral # sfx: paper # en: Thank you.
    ~ misses = 0
    -> jin_talk
- served ? "blend":
    ~ misses++
    あの、冷たいほうを頼んだんですが……。 # by: jin embarrassed # en: Um, I asked for a cold one...
- served ? "nothing":
    ~ misses++
    すみません、領収書もください。お金を払った、という証明の紙です。 # by: jin serious # en: Sorry, a receipt as well, please. The paper that proves I paid.
- else:
    ~ misses++
    店の名前「ではなく」、僕の名前でお願いします。自分のお金で払うので。 # by: jin embarrassed # en: Not the shop's name, my own, please. I'm paying with my own money.
}
-> jin_order

= jin_talk
小さな古本屋をやっています。お客さんが座る所の壁に、釘を一本打ちました。絵は、まだないのに。 # by: jin embarrassed # en: I run a small second-hand bookshop. I've put a nail in the wall where my customers sit. I don't have a picture yet.
でも、今日、見つけたんです。あの、かっぱの原画。 # by: jin neutral # en: But today I found one. That kappa, the original.
……え？　あれは、もう売れたと聞きましたけど。 # by: sumi surprised # en: ...What? I heard that one was already sold.
そうなんですか？　札は、付いていませんでしたよ。さっき、受付で名前も書いてきました。 # by: jin serious # en: Really? There was no tag on it. I've just put my name down at the front desk.
札。私は、砂糖つぼを見た。ふたは、まだ閉まっている。 # by: narrator # en: The tag. I look at the sugar bowl. The lid is still shut.
+ [「もう一度、一座の人に確かめてください」 # en: "Please check with the troupe once more."]
    はい。お金を払う前に、制作の方に、きちんと聞いてみます。 # by: jin neutral # en: I will. Before I pay, I'll ask the person from production properly.
+ [「実は、札は……」 # en: "Actually, about the tag..."]
    でも、その時、新しいお客さんが入ってきて、私の話は途中で終わってしまった。 # by: narrator # sfx: bell # en: But just then new customers come in, and I never get to finish.
    制作の方に聞いてみます。お金は、それから払います。 # by: jin neutral # en: I'll ask the person from production. I'll pay after that.
- ジンさんは、うちの領収書を二つに折って、大事そうに財布にしまった。 # by: narrator # sfx: door # en: Jin folds our receipt in two and puts it away in his wallet with care.
-> show

=== show ===
七時。外は雨。お客さんは、九人だった。 # title: 木曜日　夜 # bg: cafe_shadow_screen # music: night # amb: rain # by: narrator # en: Seven o'clock. Rain outside. There were nine people in the audience.
布の向こうで、かっぱが帽子を風に飛ばされ、追いかけ、転び、また飛ばされる。九人とは思えないほど、笑い声が響く。 # en: Behind the cloth, the kappa loses its hat to the wind, chases it, falls over, and loses it again. You'd never think it was only nine people laughing.
そして最後に、ゆっくりと、おじぎ。小指が、ぴくっ。 # bg: cg_shadow_bow # en: And at the end, slowly, a bow. The little finger twitches.
拍手。 # bg: cafe_shadow_screen # en: Applause.
ジン様、お待たせいたしました。お買い上げの原画でございます。 # by: fusa smile # en: Jin, thank you for waiting. Here is the original you have purchased.
受付のフサさんが、包みを運んできて、ゆっくりと布をほどいた。 # on: fusa neutral # sfx: paper # en: Fusa from the front desk brings the parcel over and slowly unties the cloth.
額の向こうに、フサさんのエプロンが見えた。 # on: fusa serious # music: none # en: Through the frame, I can see Fusa's apron.
原画が、ない。 # en: The original is gone.
でも、たった今、舞台でおじぎをしていたじゃないですか。 # by: jin serious # en: But it was on the stage, bowing, just a moment ago!
では、なくなったのは、そのあと……。片付けをしたのは、確か……。 # by: fusa serious # en: Then it must have gone missing after that... And the one who cleared up was, if I'm not mistaken...
みんなの目が、ウタさんに集まった。 # by: narrator # on: uta surprised # en: Everyone's eyes turn to Uta.
私、触っていません。でも……保管の担当は、私です。 # by: uta serious # en: I didn't touch it. But... I'm the one in charge of looking after it.
進行表を見な。話は、それからだ。 # by: toki serious # en: Read the running order. We'll talk after that.
代金は、もうお支払いしたんです。制作の方に。八千円、確かに。 # by: jin serious # en: I've already paid. To the person from production. Eight thousand yen, I'm certain.
お代は、必ず……必ず、お返しいたします。今夜は、どうか。 # by: sen embarrassed # en: Your money will be returned... I promise it will. But for tonight, please.
センさんは、ウタさんのほうを見て、口を開いて、また閉じた。 # by: narrator # on: sen serious # en: Sen looks towards Uta, opens his mouth, and closes it again.
+ [「ウタさんのせいだと、まだ決まっていません」 # en: "Nobody has shown yet that it's Uta's fault."]
    ……ありがとうございます。でも、名前が載るって、こういうことなんですね。 # by: uta serious # en: ...Thank you. But I suppose this is what it means to have your name printed.
+ [「まず、座りましょう。温かいものを入れます」 # en: "Let's sit down first. I'll make something hot."]
    すみません。今は、何も飲めそうにないです。 # by: uta serious # en: I'm sorry. I don't think I could drink anything right now.
- ウタさんは、傘も持たずに、裏口から出ていった。 # by: narrator # on: narrator # sfx: door # en: Uta goes out through the back door without even taking an umbrella.
ごみ箱のそばに、プログラムが一枚落ちていた。「保管　ウタ」の横に、誰かが鉛筆で「？」と書いている。 # sfx: paper # en: By the bin, a programme has been dropped. Next to "Safekeeping: Uta", someone has pencilled a question mark.
-> phone_uta

=== phone_uta ===
店を閉めた。額は、空のまま、カウンターにある。 # bg: cafe_night # music: night # amb: rain # by: narrator # en: We've closed. The frame is still on the counter, empty.
札を取ったのは、うちのまめだ。だから、これは、うちの店の問題でもある。 # en: It was our Mame who took the tag. So this is our café's problem too.
+ [ウタさん、もう宿に着きましたか。 # msg: uta me # en: Uta, are you back at the inn yet?]
    はい。ぬれましたけど、大丈夫です。 # msg: uta # sfx: message # en: Yes. I got wet, but I'm all right.
+ [ウタさんの話を、聞かせてください。 # msg: uta me # en: Please tell me your side of it.]
    ……聞いてくれるんですか。 # msg: uta # sfx: message # en: ...You'll listen?
- 朝、原画を額に入れて、布で包みました。そのあとは、一度も開けていません。中を確かめなかったのは、私の失敗です。 # msg: uta # sfx: message # en: This morning I put the original in the frame and wrapped it in cloth. I never opened it after that. Not checking inside was my mistake.
四時ごろは、外でいすを運んでいました。その間、包みのそばには、誰もいなかったと思います。 # msg: uta # sfx: message # en: At around four, I was outside carrying chairs. I don't think anyone was near the parcel then.
トキさんが言っていた進行表です。いつも、舞台の裏に貼ってあります。 # msg: uta # sfx: message # doc: shinko # en: This is the running order Toki was talking about. It's always pinned up behind the stage.
帽子の場面と、最後の一礼。同じかっぱに見えたけれど、やり方が違うらしい。 # by: narrator # en: The scene with the hat, and the bow at the end. It looked like the same kappa, but it seems they were done differently.
それから、一座の決まりです。初めて担当になった日に、写真を撮りました。 # msg: uta # sfx: message # doc: okite # en: And these are the rules of the troupe. I took a photo on the day I was first put in charge.
四つの決まり。どれも短いのに、どれも大事そうだ。 # by: narrator # en: Four rules. Each one is short, and each one looks important.
-> phone_toki

= phone_toki
+ [トキさん、かっぱの原画は、もう一枚ありますか。 # msg: toki me # en: Toki, is there a second original of the kappa?]
+ [トキさん、あの額のことを教えてください。 # msg: toki me # en: Toki, please tell me about that frame.]
- 原画は一枚だ。だから、原画と言うんだよ。 # msg: toki # sfx: message # en: There's one original. That's why it's called an original.
でも、疑うのは悪いことじゃない。これも見な。先週、私が出した注文だ。 # msg: toki # sfx: message # doc: gaku # en: Still, there's nothing wrong with doubting. Look at this too. It's an order I placed last week.
額が、二点。原画は一枚なのに、どうして額が二つ要るんだろう。 # by: narrator # en: Two frames. There's one original, so why would she need two?
+ [二つ目の額には、何を入れるんですか。 # msg: toki me # en: What goes in the second frame?]
- ……それは、今は言えない。 # msg: toki # sfx: message # en: ...I can't tell you that right now.
-> phone_fusa

= phone_fusa
夜分に失礼いたします。受付のフサでございます。 # msg: fusa # sfx: message # en: Forgive me for writing so late. This is Fusa, from the front desk.
お恥ずかしい話ですが、控えを見直したら、同じ原画に、お二人のお名前がございました。 # msg: fusa # sfx: message # doc: desk # en: I'm ashamed to say it, but when I went over my copy, I found two people's names against the same original.
アヤ様と、ジン様。名前が、二つ。 # by: narrator # en: Aya, and Jin. Two names.
アヤ様には、澄さんの連絡先をお伝えしてあります。ご迷惑でなければ、お話を聞いていただけませんか。 # msg: fusa # sfx: message # en: I have given Aya your contact details. If it's no trouble, would you hear what she has to say?
返事を書く前に、携帯がまた光った。 # by: narrator # en: Before I can write back, my phone lights up again.
-> phone_aya

= phone_aya
こんばんは。今日、トーストを食べた者です。原画がなくなったって聞いて、びっくりして。 # msg: aya # sfx: message # en: Good evening. I'm the one who had the toast today. I heard the original is missing, and I got such a surprise.
なくなっとらんよ。今、うちの壁に掛かっとるもん。 # msg: aya # sfx: message # en: It's not missing. It's hanging on my wall right now.
私は、その一行を、三回読んだ。 # by: narrator # en: I read that line three times.
平たい包み。窓から離れた席。……目の前に、あったんだ。 # en: The flat parcel. The seat away from the window. ...It was right in front of me.
+ [それは、どうやって手に入れたんですか。 # msg: aya me # en: How did you get it?]
    買ったに決まっとるやん。昨日お金を払って、今日受け取ったと。 # msg: aya # sfx: message # en: I bought it, of course! I paid yesterday and picked it up today.
+ [何か、紙は残っていますか。 # msg: aya me # en: Do you have any papers for it?]
    あるよ。昨日お金を払った時のと、今日受け取った時の。 # msg: aya # sfx: message # en: I do. One from when I paid yesterday, and one from when I picked it up today.
- 制作の人が、店の裏まで持ってきてくれたと。名前は聞かんかったけど、ていねいな人やったよ。写真、送るね。 # msg: aya # sfx: message # doc: ayaslip # en: The person from production brought it to the back of the café for me. I didn't ask their name, but they were very polite. I'll send you photos.
もう一枚は、これ。明日の朝、原画を持って、そっちに行こうか？ # msg: aya # sfx: message # doc: handover # en: And here's the other one. Shall I bring the original over tomorrow morning?
+ [お願いします。雨は、朝には上がるそうです。 # msg: aya me # en: Yes, please. They say the rain will stop by morning.]
- うん。しっかり包んで行くけん。 # msg: aya # sfx: message # en: OK. I'll wrap it up well.
-> phone_jin

= phone_jin
原画は、なくなっていない。でも、それなら、ジンさんは何を買ったんだろう。 # by: narrator # en: The original isn't missing. But in that case, what did Jin buy?
+ [疑っているわけではありません。領収書を見せていただけますか。 # msg: jin me # en: I'm not doubting you. Could you show me your receipt?]
    もちろんです。そのために、いつも、もらっているんですから。 # msg: jin # sfx: message # doc: jinslip # en: Of course. This is exactly why I always ask for one.
+ [本当に、お金を払ったんですか。 # msg: jin me # en: Did you really pay?]
    ……払いました。言葉より、紙を見てください。 # msg: jin # sfx: message # doc: jinslip # en: ...I did. Don't take my word for it. Look at the paper.
- 僕の店の釘には、まだ、何も掛かっていません。 # msg: jin # sfx: message # en: The nail in my shop still has nothing hanging on it.
カウンターに、八枚の紙が並んだ。プログラムも入れて、八枚だ。 # by: narrator # sfx: paper # en: Eight sheets of paper are lined up on the counter. Eight, counting the programme.
誰か一人だけ、今夜、本当のことを知っていて、黙っている。 # en: Just one person knows the truth tonight, and is keeping quiet about it.
+ [それは、ウタさんだと思う。 # en: I think it's Uta.]
    ~ guess = "uta"
+ [それは、トキさんだと思う。 # en: I think it's Toki.]
    ~ guess = "toki"
+ [それは、センさんだと思う。 # en: I think it's Sen.]
    ~ guess = "sen"
+ [まだ、わからない。 # en: I don't know yet.]
    ~ guess = "none"
- 砂糖つぼのふたが、少しだけ開いた。中から、ぬれた目が、空の額を見ている。 # by: narrator # on: mame neutral # en: The lid of the sugar bowl opens a crack. From inside, a pair of wet eyes is looking at the empty frame.
明日、一緒に謝ろうね。 # by: sumi neutral # en: Tomorrow, we'll say sorry together, all right?
寝る前に、今日の言葉を黒板に書く。 # by: narrator # on: narrator # review: night # en: Before bed, I write today's words on the menu board.
-> morning

=== morning ===
雨は上がった。朝いちばんに、一座の四人と、ジンさんが来た。 # title: 金曜日　朝 # bg: cafe_day # music: day # amb: none # by: narrator # en: The rain has stopped. First thing in the morning, the four from the troupe arrive, and Jin with them.
ウタさんは、いちばん端の席に座って、プログラムを裏返しにして置いた。 # on: uta serious # en: Uta takes the seat at the very end, and lays her programme face down.
飲み物は、フサさんがまとめて頼んでくれた。 # on: fusa neutral # en: Fusa orders the drinks for everyone.
-> asa_order
= asa_order
ウタさんの分が出るまで、私の分はお待ちください。ジン様は電車のお時間がありますので、最初にお願いいたします。 # by: fusa neutral # order: asa
+ [お出しする # serve: asa]
{
- served == "jin,uta,fusa":
    ありがとうございます。{misses > 0:その順番でございます。|よくお聞きくださいましたね。} # by: fusa smile # sfx: cup # en: Thank you.
    ~ misses = 0
    -> asa_talk
- served == "jin,fusa,uta":
    ~ misses++
    あら、私が先になってしまいました。ウタさんの分が出る「まで」は、待つ、という意味でございます。 # by: fusa neutral # en: Oh dear, mine came first. "Made" means I wait until Uta has hers.
- else:
    ~ misses++
    ジン様は、お急ぎでいらっしゃいます。いちばん先にお願いいたします。 # by: fusa neutral # en: Jin is in a hurry. His should come before all the others, please.
}
-> asa_order

= asa_talk
おはよう！　……え、なに、お葬式？ # by: aya surprised # sfx: bell # en: Good morning! ...Wait, what is this, a funeral?
アヤさんが包みを開けた。紙のかっぱが、朝の光の中で、おじぎをしていた。 # by: narrator # on: aya neutral # sfx: paper # en: Aya opens her parcel. In the morning light, the paper kappa is taking its bow.
……あった。 # by: uta surprised # en: ...It's here.
皆さん。昨日の夜、何があったのか、紙に書いてあることだけで、お話しします。 # by: sumi serious # music: truth # en: Everyone. I'm going to tell you what happened last night, using only what is written on paper.
-> truth

=== truth ===
{guess == "none":昨日の夜は、わからなかった。だから、一枚ずつ、読んでいこう。|昨日の夜、一人の名前を思い浮かべた。でも、名前より先に、紙を読もう。} # by: narrator # en: The papers come first. One sheet at a time.
-> q1
= q1
待ってください。公演の最後に、かっぱは舞台でおじぎをしていました。それなら、原画は、昨日の夜までここにあったはずです。 # by: jin serious # en: Hold on. At the end of the show, the kappa was on the stage, taking its bow. In that case, the original must have been here until last night.
-> q1_ask
= q1_ask
あの時、原画が舞台になくてもよかった。そうわかる一行を見せよう。 # by: narrator # en: Show the line that tells us the original didn't have to be on the stage at that moment.
+ [この一行を見せる # evidence: 1]
{
- shown == "shinko2":
    最後のおじぎ「だけ」は、録画です。だから、小指が、毎回同じところで動いたんですね。 # by: sumi serious # sfx: thread # en: The bow at the end, and only the bow, was a recording. That's why the little finger moved at the same point every time.
    言っただろ。人の手で、同じ動きは二度とできない。 # by: toki neutral # en: I told you. A human hand can't make the same movement twice.
    -> q2
- shown == "shinko1":
    それは、帽子の場面のことだよ。聞かれてるのは、おじぎだ。 # by: toki neutral # en: That's the scene with the hat. The question is about the bow.
- else:
    それを読んでも、舞台で何が動いていたのかは、わかりません。 # by: jin neutral # en: That doesn't tell me what was moving on the stage.
}
-> q1_ask

= q2
でも、保管の担当は、私です。なくなったのに気がつかなかったのは、私の責任です。 # by: uta serious # en: But I was in charge of looking after it. It was gone and I didn't notice. That's my responsibility.
-> q2_ask
= q2_ask
責任は、いつ終わるのか。本当に終わっていたのか。二行を並べて見せよう。 # by: narrator # en: When does her responsibility end? Had it really ended? Show two lines, side by side.
+ [この二行を見せる # evidence: 2 pair]
{
- shown ? "okite1" && shown ? "handover":
    責任があるのは、引き渡す「まで」。原画は、もう引き渡されていました。公演の時、ウタさんの仕事は、終わっていたんです。 # by: sumi serious # sfx: thread # en: She is responsible until it is handed over. And it had already been handed over. By the time of the show, Uta's job was done.
    ……私、なくしていなかったんだ。 # by: uta surprised # en: ...I didn't lose it.
    -> q3
- shown ? "okite1":
    決まりは、それで合っています。でも、本当に渡したかどうかは……。 # by: uta neutral # en: That is the right rule. But whether it was really handed over...
- shown ? "handover":
    渡したことは、わかります。では、渡したら、私の責任はどうなりますか。 # by: uta neutral # en: That shows it was handed over. So what happens to my responsibility once it has been?
- else:
    ……その二行では、私の責任が終わったとは言えません。 # by: uta serious # en: ...Those two lines don't show that my responsibility had ended.
}
-> q2_ask

= q3
失礼ですが、アヤさんのものは、写しではありませんか。トキさんは、額を二つ注文しています。 # by: jin serious # en: Forgive me, but couldn't Aya's be a copy? Toki did order two frames.
え、うちのが偽物ってこと？ # by: aya surprised # en: What, you're saying mine's a fake?
-> q3_ask
= q3_ask
写しには、ないはずのもの。それがアヤさんの原画にはある、とわかる二行を見せよう。 # by: narrator # en: There is something a copy never has. Show two lines that tell us Aya's picture has it.
+ [この二行を見せる # evidence: 3 pair]
{
- shown ? "okite2" && (shown ? "handover2" || shown ? "ayaslip2"):
    写しには、番号が付きません。アヤさんの紙には、「六番」とあります。番号は一枚に一つ。これが、ただ一枚の原画です。 # by: sumi serious # sfx: thread # en: A copy is never given a number. Aya's paper says "number six". One number, one sheet. This is the one and only original.
    -> q4
- shown ? "okite2" && shown ? "desk1":
    それは、予約した物の番号だね。この人が本当に受け取った物は、どの紙に書いてある？ # by: toki neutral # en: That's the number of what was reserved. Which paper says what this one really received?
- shown ? "okite2":
    決まりはそうだ。じゃあ、この人の紙には、何と書いてある？ # by: toki neutral # en: That's the rule. So what does it say on this one's paper?
- shown ? "gaku":
    額は、額だ。中身のことは、何も書いてないよ。 # by: toki serious # en: A frame is a frame. It says nothing about what goes inside.
- else:
    写しと原画の違いは、一座の決まりに書いてあるよ。 # by: toki neutral # en: The rules of the troupe tell you how a copy and an original differ.
}
-> q3_ask

= q4
では、私の間違いでございます。控えには、お二人とも「お取り置き」と……。お一人は、まだ、お支払い前だったのでは。 # by: fusa serious # en: Then the mistake is mine. In my copy, both are down as "on hold"... Perhaps one of them hadn't paid yet.
-> q4_ask
= q4_ask
取り置きをしただけの人は、いない。そうわかる二行を見せよう。 # by: narrator # en: Neither of them had only put it on hold. Show two lines that tell us so.
+ [この二行を見せる # evidence: 4 pair]
{
- shown ? "jinslip2" && (shown ? "ayaslip2" || shown ? "ayaslip3"):
    「頂戴しました」は、「もらいました」のへりくだった言い方です。同じ原画六番の代金を、二人から、もう受け取っています。 # by: sumi serious # sfx: thread # en: "Chōdai shimashita" is a humble way to say "I have received". The full price of the same original, number six, had already been taken from both of them.
    -> q5
- shown ? "desk":
    その控えは、私が書いたものでございます。お金のことは、受付ではわかりません。 # by: fusa neutral # en: I wrote that copy myself. At the front desk, we don't know about the money.
- shown ? "ayaslip2" || shown ? "ayaslip3" || shown ? "jinslip2":
    お一人は、それでわかります。もうお一人は、いかがでしょう。 # by: fusa neutral # en: That settles it for one of them. And the other?
- else:
    そこからは、お二人がお支払いになったかどうか、わかりかねます。 # by: fusa neutral # en: I'm afraid that doesn't tell me whether both of them had paid.
}
-> q4_ask

= q5
受け取ったのは、「制作」……。原画を作った人、ということですか。 # by: jin serious # en: The person who took it was "seisaku"... Does that mean whoever made the original?
ジンさんは、ついトキさんを見た。トキさんは、黙ってコーヒーを飲んだ。 # by: narrator # on: toki neutral # en: Jin can't help looking at Toki. Toki drinks her coffee and says nothing.
-> q5_ask
= q5_ask
「制作」が誰のことか、わかる一行を見せよう。 # by: narrator # en: Show the line that tells us who "seisaku" is.
+ [この一行を見せる # evidence: 5]
{
- shown == "program3":
    公演の「制作」は、お金や場所を手配して、公演を成り立たせる人のことです。センさん、あなたですね。 # by: sumi serious # sfx: thread # en: In a show, "seisaku" is the person who arranges the money and the venue and makes the show possible. Sen, that's you.
    ……はい。私です。 # by: sen serious # en: ...Yes. It is.
    -> q6
- shown == "program2":
    私の仕事は「切り絵」。切るだけだ。「制作」は、別にいるよ。 # by: toki neutral # en: My job is "kirie". I only cut. "Seisaku" is someone else.
- else:
    仕事と名前が、一緒に書いてある紙があったやろ？ # by: aya neutral # en: Wasn't there a sheet with the jobs and the names together?
}
-> q5_ask

= q6
その時、砂糖つぼが、かたかたと鳴った。 # by: narrator # on: mame neutral # sfx: cup # en: Just then, the sugar bowl begins to rattle.
すみません。売約済みの札を取ったのは、うちのまめです。昨日の昼、言うべきでした。 # by: sumi embarrassed # en: I'm sorry. It was our Mame who took the "sold" tag. I should have said so yesterday.
では……札がなかったので、もう売れたことに気づかず、うっかり二度売ってしまった。そういうことでは？ # by: fusa surprised # en: Then... with no tag, he didn't realise it was already sold, and sold it twice by accident. Couldn't that be it?
センさんは、何も言わない。はい、と言えば、それで終わるのに。 # by: narrator # on: sen serious # en: Sen says nothing. If he only said yes, it would all be over.
-> q6_ask
= q6_ask
原画を渡した時と、もう一度売った時。誰がそこにいたのか、二行を並べて見せよう。 # by: narrator # en: When the original was handed over, and when it was sold again: who was there? Show two lines, side by side.
+ [この二行を見せる # evidence: 6 pair]
{
- shown ? "handover1" && shown ? "jinslip1":
    -> named
- shown ? "handover1":
    十六時に渡した人は、わかった。じゃあ、ジンさんに売ったのは、何時ごろ？ # by: aya neutral # en: So we know who handed it over at four. What time was it sold to Jin, then?
- shown ? "jinslip1":
    僕が払ったのは、十七時半です。その時、原画は、もうなかったんでしょうか。 # by: jin serious # en: I paid at half past five. Was the original already gone by then?
- else:
    時間と、「誰が」が、両方書いてある行を探しな。 # by: toki serious # en: Look for the lines that give you both the time and the "who".
}
-> q6_ask

= named
十六時に、原画をアヤさんに渡した人。十七時半に、ジンさんからその代金を受け取った人。同じ人です。 # by: sumi serious # sfx: thread # music: none # en: The person who handed the original to Aya at four o'clock. The person who took Jin's money for it at half past five. They are the same person.
自分の手で渡したんです。札がなくても、額が空だと、知っていたはずです。 # by: sumi serious # en: You handed it over yourself. Even without the tag, you must have known the frame was empty.
センさんは、立ち上がって、深く頭を下げた。 # by: narrator # on: sen embarrassed # en: Sen gets to his feet and bows deeply.
-> confess

=== confess ===
……おっしゃる通りです。ジン様、アヤ様、申し訳ございませんでした。 # by: sen embarrassed # music: warm # en: ...It is just as you say. Jin, Aya, I am truly sorry.
雨で、席の予約が、次々に取り消されました。三人に渡すお金が、八千円、足りなかったんです。 # by: sen serious # en: Because of the rain, one booking after another was cancelled. I was eight thousand yen short of what I owed these three.
三つの封筒。あれは、昼には、まだ空だったのだ。 # by: narrator # en: The three envelopes. At midday they were still empty.
公演が終わったら、ジン様に全部お話しするつもりでした。でも、額を開けた時、皆がウタを見て……。 # by: sen embarrassed # en: I meant to tell Jin everything once the show was over. But when the frame was opened, everyone looked at Uta...
+ [「どうして、その時、言わなかったんですか」 # en: "Why didn't you say something then?"]
    怖かったんです。一言、「私です」と言えば済んだのに。原画を売ったことより、黙っていたことのほうが、恥ずかしい。 # by: sen embarrassed # en: I was afraid. All I had to say was "It was me". I'm more ashamed of staying silent than of the sale.
+ [「ウタさんに、言うことがあるんじゃないですか」 # en: "Isn't there something you should say to Uta?"]
    ……はい。ウタ。君は、何も間違えていない。渡した時に、君に伝えなかったのは、僕だ。黙っていたのも。 # by: sen serious # en: ...Yes. Uta, you did nothing wrong. I'm the one who didn't tell you when I handed it over. And the one who kept quiet.
- センさん。私、お給料、返します。それをジンさんに。 # by: uta serious # en: Sen, I'll give my pay back. Give it to Jin.
だめだ。それは、君が働いたお金だ。 # by: sen serious # en: No. That is money you worked for.
八千円は、私の制作料からお返しします。……お水には、慣れていますから。 # by: sen embarrassed # sfx: paper # en: The eight thousand yen will come out of my own fee. ...I'm used to water.
笑っていいのかどうか、みんな少し迷って、アヤさんが最初に吹き出した。 # by: narrator # on: aya smile # en: Nobody is quite sure whether it's all right to laugh. Aya is the first to burst out.
ウタさんだけは、笑わなかった。 # on: uta serious # en: Uta is the only one who doesn't laugh.
センさん。次からは、困る前に、言ってください。 # by: uta serious # en: Sen. Next time, please tell us before things go wrong.
……必ず。 # by: sen serious # en: ...I will. I promise.
ジンさんは八千円を受け取り、自分の領収書に線を一本引いて、「返金済み」と書いた。 # by: narrator # on: jin neutral # sfx: paper # en: Jin takes the eight thousand yen, draws a single line through his receipt, and writes "refunded" on it.
これで、紙の上でも、おしまいです。……釘は、もう少し待たせます。 # by: jin neutral # en: Now it's settled on paper too. ...The nail will have to wait a little longer.
その釘、何センチだい。 # by: toki neutral # en: How long is that nail?
え？ # by: jin embarrassed # en: Pardon?
新しいのを切ってやる。本を読むかっぱだ。今度は、出来上がってから払いな。 # by: toki smile # en: I'll cut you a new one. A kappa reading a book. And this time, pay when it's finished.
-> frame

=== frame ===
それから、二つ目の額は、これ。 # by: toki neutral # sfx: paper # en: And here is the second frame.
額の中で、紙の小さな手が、紙の角砂糖をつかんでいた。 # by: narrator # en: Inside the frame, a small paper hand is holding a paper sugar cube.
場所を貸してくれた礼だ。終わるまで、内緒にしておきたくてね。 # by: toki smile # en: It's a thank-you for lending us the place. I wanted to keep it a secret until we were done.
砂糖つぼのふたが開いて、赤い札が、そっとカウンターに置かれた。まめなりの、ごめんなさいだ。 # by: narrator # on: mame neutral # sfx: cup # en: The lid of the sugar bowl opens, and the red tag is placed quietly on the counter. It's Mame's own way of saying sorry.
フサさんが、プログラムを刷り直すと言った。鉛筆の「？」は、もうどこにもない。 # on: fusa smile # en: Fusa says she'll print the programme again. The pencilled question mark is nowhere to be seen.
お名前は、同じ大きさでよろしいですね。 # by: fusa smile # en: Your name should be the same size as everyone else's, yes?
はい。同じ大きさで、お願いします。 # by: uta neutral # en: Yes. The same size, please.
それから、ウタさんは、封筒を持ってカウンターに来た。自分の名前が載った、初めての仕事のお給料だ。 # by: narrator # on: uta neutral # en: Then Uta comes to the counter with her envelope. It's her first pay for a job with her own name on it.
-> uta_order
= uta_order
私はアイスコーヒーを。センさんには、私と違って温かいのを。今日は、「お水で結構です」は、なしです。 # by: uta neutral # order: uta
+ [お出しする # serve: uta]
{
- served == "uta-iced,sen-blend":
    -> done
- served ? "sen-water":
    お水は、なしです。今日は、私が払うんですから。 # by: uta serious # en: No water. I'm the one paying today.
- else:
    あ、私のは冷たいほうです。温かいのは、センさんだけ。 # by: uta neutral # en: Oh, mine's the cold one. The hot one is only for Sen.
}
-> uta_order

= done
……頂戴します。 # by: sen embarrassed # sfx: cup # en: ...Thank you. I'll gladly have it.
センさんは、カップを両手で持って、長いこと、湯気を見ていた。 # by: narrator # on: sen neutral # en: Sen holds the cup in both hands and watches the steam for a long time.
あの、領収書は、要りますか。 # by: sumi smile # en: Um, would you like a receipt?
お願いします。名前は、「ウタ」で。 # by: uta neutral # sfx: paper # en: Yes, please. Make it out to "Uta".
その日の午後、新しいプログラムを刷るために、白い紙を一枚、カウンターに広げた。 # title: 金曜日　午後 # by: narrator # bg: cg_shadow_program # en: That afternoon, we spread a clean white sheet on the counter, ready for the new programme.
切り絵、制作、保管、受付。四つの名前が、同じ大きさで並ぶ。 # en: Paper cutting, production, safekeeping, front desk. Four names in a row, all the same size.
店を閉めてから、私は、赤い札がまた消えていることに気がついた。 # title: 金曜日　夜 # bg: cafe_night # en: After closing, I notice that the red tag has disappeared again.
探すまでもなかった。砂糖つぼの真ん中に、ぺたりと貼ってある。 # on: mame neutral # en: I didn't have to look far. It's stuck right in the middle of the sugar bowl.
「売約済み」。 # en: "Sold."
-> END
