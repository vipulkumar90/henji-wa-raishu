LIST clues = 十八号のレシート, 料金表
EXTERNAL present(clue_id)
EXTERNAL check_link(a, b)
VAR submitted_clue = ""
VAR lead = ""
VAR tender = -1
VAR change = -1
VAR retained = -1
VAR settlement = ""
VAR won = false

-> v2_hakata

=== v2_hakata ===
｜博多《はかた》の夜。小さな｜屋台《やたい》の台に、ふたをしたおわんが並ぶ。この店も、今夜の｜一座《いちざ》のお話の中の店だ。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Night in Hakata. Covered bowls stand on a small supper counter. This stall, like the company, belongs to our story.
アヤは｜傘《かさ》の曲がった持ち手を、ひじにかけている。いすの下に水が落ちるので、足を少し横にずらした。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Aya hooks her umbrella over her elbow and shifts her feet away from the drops beneath her stool.
足りんと？ # speaker: aya # expr: neutral # bg: hakata_supper_counter # en: Is it short?
古い｜封筒《ふうとう》が、アヤの手から出てくる。口を開くと、内側に、｜お札《おさつ》の｜角《かど》のあとが四つ見えた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: She takes out a worn envelope. Inside, the corners of bills have left four marks in the lining.
まだ払う分があると思って、持ってきたと。ごはんの前に、ちゃんとしときたい。 # speaker: aya # expr: neutral # bg: hakata_supper_counter # en: I thought there might still be something to pay, so I brought this. I'd like to sort it out before supper.
センが置いた水のコップに、細かい水の玉がつく。アヤの紙には、まだだれも手をのばさない。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Beads form on the glass Sen sets down. Nobody reaches for Aya's paper yet.
いすをもう一つ、こちらへ。紙を読む人も、同じ台に座ってほしいと。 # speaker: aya # expr: neutral # bg: hakata_supper_counter # en: Bring another stool here. I'd like whoever reads the papers to sit at the same counter.
フサは｜通路《つうろ》のいすを持ち上げる。ウタが足元のかばんを動かし、ジンが受け取った。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Fusa lifts a stool from the passage. Uta moves the bag at her feet and Jin takes the stool.
台の下で、傘の先が三人のくつの間に入る。アヤは持ち手を引いて、ひざにのせた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: The umbrella tip slips between three pairs of shoes. Aya draws it back onto her knees.
お待たせしました。紙を｜拝見《はいけん》しても、よろしいですか。 # speaker: sen # expr: neutral # bg: hakata_supper_counter # en: Thank you for waiting. May I look at your paper?
私、置く所ができるまで待ってほしいって、言ったとよ。あの時の気持ちは、よく覚えとう。 # speaker: aya # expr: neutral # bg: hakata_supper_counter # en: I asked you to wait until I had somewhere to put it. I remember wanting that very clearly.
その話も、紙とは別に残しましょう。思い出したことを、消す必要はありません。 # speaker: uta # expr: neutral # bg: hakata_supper_counter # en: We'll keep that account alongside the paper. You don't need to erase what you remember.
ジンはコートのすそをひざに引く。アヤの傘の持ち手が、そのすそに軽く当たった。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Jin draws his coat hem onto his knees. Aya's umbrella crook touches it lightly.
{lead == "jin":
    僕も、もう少し待ってほしいって言った。店のかべには、もうフックまでつけてたのに。 # speaker: jin # expr: embarrassed # bg: hakata_supper_counter # en: I asked for more time too. I'd already put the hook in my shop wall.
    待ってもらう話なら、聞けると思う。自分のことになると、声が小さくなるけど。 # speaker: jin # expr: neutral # bg: hakata_supper_counter # en: I think I can ask about waiting. My voice gets quieter when it's about me.
- else:
    紙の下に、｜布《ぬの》をしいてもいいですか。ここは、湯気が近いですから。 # speaker: uta # expr: neutral # bg: hakata_supper_counter # en: May I put a cloth under the paper? The steam is close here.
    ｜小倉《こくら》の箱も、角から開けました。今日は、アヤさんに持っていてもらいます。 # speaker: uta # expr: neutral # bg: hakata_supper_counter # en: We opened the Kokura crate from its corners too. Today I'll ask you to hold this, Aya.
}
布なら、私が持っとる。けど、ここで広げたら、ごはんの場所がなくなるね。 # speaker: aya # expr: neutral # bg: hakata_supper_counter # en: I've got a cloth. But if we spread it here, there won't be room for supper.
先に、となりの部屋を借りましょう。おわんは、ふたをしたまま置いていただきます。 # speaker: fusa # expr: neutral # bg: hakata_supper_counter # en: Let's borrow the other room first. We'll ask them to leave the lids on our bowls.
陸は｜帳面《ちょうめん》を閉じる。台で洗った｜背《せ》の布は、まだ少しかたい。紙をはさむ場所だけ、空けてある。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Riku closes the claim book. Its washed cloth spine is still stiff. He has left room for the papers.
写す時は、持ち主の方に、もう一度お願いします。今は、お荷物を持ちますね。 # speaker: riku # expr: neutral # bg: hakata_supper_counter # en: I'll ask the owner again when it's time to copy. For now, let me carry your things.
アヤは封筒を閉じる。お札は出さず、スプーンの横に置いた紙だけを持ち上げた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Aya closes her envelope. She leaves the bills inside and lifts the paper beside her spoon.
-> tea

= tea
デザートの部屋には、小さな丸いテーブルがある。フサは、紙を置く前に、ぬれたコップのあとをふく。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: A small round table stands in the dessert room. Fusa wipes away a glass ring before any papers go down.
まず、お茶を一杯だけ。四百三十円のお茶です。こちらは、今の｜注文《ちゅうもん》です。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: First, a cup of tea. This one costs 430 yen and belongs to today's order.
アヤが五百円玉を置く。センは小さいお金を数え、アヤが出した手のひらにのせた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya puts down a 500-yen coin. Sen counts smaller coins into her open palm.
五百円、｜お預《おあず》かりします。こちらを、お受け取りください。 # speaker: sen # expr: neutral # bg: hakata_dessert # en: Thank you. Please take these.
お茶の紙には「｜お預り《おあずかり》五百円／｜お釣《おつり》七十円」。センは、二つの短い名前を声に出した。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
練習の紙は二つに分けましょう。同じ場所にあるから、と覚えないように。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
フサは白い紙に「お釣」と書き、別の紙に「お預り」と書く。さっきの一行は、｜裏《うら》に返した。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
アヤは受け取った小さいお金を数える。それから、コインのあった所を、指の先で軽くたたいた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
センは白い紙を重ねずにしまう。お茶の紙も、アヤの古い紙とは、別の｜袋《ふくろ》に入れた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Sen puts the practice slips away separately. Today's tea paper goes into its own sleeve.
お茶はここでいただきます。先に大きい紙を広げてよか？ # speaker: aya # expr: neutral # bg: hakata_dessert # en: I'll drink the tea here. May I spread out the larger paper first?
-> cloth

= cloth
白い｜布《ぬの》を広げる。ウタの｜手首《てくび》の｜輪《わ》が、｜傘《かさ》の持ち手にふれた。二人とも、紙を持つ手は動かさない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: They spread the white cloth. Uta's wrist loop touches Aya's umbrella crook. Both keep their paper hands still.
｜封筒《ふうとう》の｜角《かど》は、もうやわらかい。中に何枚あったかは、布のあとからは分からない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The envelope corners have softened. The marks cannot tell them how many bills were inside.
あの日は、部屋にまだ箱があったと。だから、絵はあとにしてって頼んだ。それは、本当よ。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: My room still had boxes in it that day. That's why I asked for the figure later. That part is true.
今日、確かめるのは、十八号の｜会計《かいけい》です。気持ちの話は、横に残しておきましょう。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Today we're checking account eighteen. We'll keep your account of what you wanted beside it.
アヤが出したのは、〖十八号のレシート〗。名前のある下の部分は、内側に折ってある。 # clue: 十八号のレシート # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
フサは、あの晩の〖料金表〗を布の上に置く。紙は、手の届く同じ所に並ぶ。 # clue: 料金表 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
千円の｜練習用《れんしゅうよう》の紙を、十分に用意する。十枚ずつの束にせず、同じ白い台にばらして置いた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
出す、返す、残す、何の分か。四つとも、自分で決めてから、会計を閉じます。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
先に選んだ所も、あとで変えられます。一つずつの答えは、まだつけません。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
アヤは名前の折り目に手を置く。上の行は、だれの席からでも読める。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
センのいすを少し引く。お金を返す動きにも、出す動きにも、同じ広さがある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
テーブルのふちは丸い。向かいの人に紙を見せる時は、布ごと少し回せる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
アヤが白い端を持つ。レシートの二つの数字は、同じ黒い字で書いてある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
フサは自分の席から表を読めるか確かめる。それから、｜鉛筆《えんぴつ》を布の真ん中に戻した。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
ウタが鉛筆を置く。ジンが、転がらないように布のしわをのばした。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
-> exhibits

= exhibits
十八号の紙を使って、あの日の｜会計《かいけい》を作る。紙の置き場所も、｜お札《おさつ》の束も、答えにはしない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
+ [レシートを読む # en: Inspect]
    -> receipt
+ [料金表を読む # en: Inspect]
    -> prices
+ [封筒の言葉を聞く # en: Inspect]
    -> gloss
+ [アヤとして、お札を出す # en: Count]
    -> count_tender
+ [センとして、お札を返す # en: Return]
    -> count_change
+ [レジに残す額を書く # en: Count]
    -> count_retained
+ [何の分かを書く # en: Count]
    -> choose_settlement
+ [四つの欄を見る # en: Inspect]
    -> review
+ [この会計を閉じる # en: Settle]
    -> check_settlement

= receipt
〖十八号のレシート〗。二つの｜記入《きにゅう》は同じ大きさで、一行に並んでいる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
｜お預り《おあずかり》。｜お釣《おつり》。アヤは、書かれた短い形を、そのまま読む。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
「お預り一万円／お釣二千円」 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
一方だけを丸で囲む｜印《しるし》はない。下の折り目を開かなくても、この一行は読める。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
｜お札《おさつ》を置く場所に、数字は書いていない。紙の一行と、自分の｜下書き《したがき》を見くらべる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
+ [布に戻す # en: Inspect]
    -> exhibits

= prices
〖料金表〗は、ペーパームーンのきまりだ。別の日の店のきまりとは、合わせない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
｜代金《だいきん》。｜税込《ぜいこみ》。｜予約金《よやくきん》。フサは、表の言葉を順に読んだ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
「代金（税込） 八千円／予約金 二千円（代金の一部）」 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
読みは、｜取り置き《とりおき》、｜入金《にゅうきん》、｜別途《べっと》。同じ人の紙でも、一枚ずつ見る。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
「取り置きのみ。ご入金は別途記録します。」こちらは、お金の記入のない、別の紙につくきまりだ。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
この表は、フサがあの晩に出したもの。今日の夕食の表とは、別に置いてある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
+ [布に戻す # en: Inspect]
    -> exhibits

= gloss
｜封筒《ふうとう》。アヤが、古い紙の口をそっと閉じる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: 封筒 = envelope
+ [布に戻す # en: Inspect]
    -> exhibits

= count_tender
アヤの席から出す｜お札《おさつ》を数える。｜単位《たんい》は円。千円の紙は、どの数にも足りる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Count
一枚ずつ、白い台から取る。まだ｜会計《かいけい》は閉じない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Count
+ [0 # en: Count]
    ~ tender = 0
    -> exhibits
+ [2000 # en: Count]
    ~ tender = 2000
    -> exhibits
+ [8000 # en: Count]
    ~ tender = 8000
    -> exhibits
+ [10000 # en: Count]
    ~ tender = 10000
    -> exhibits

= count_change
センの席からアヤへ返す｜お札《おさつ》を数える。選んだ数だけ、同じ｜布《ぬの》に置く。｜単位《たんい》は円。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Return
前に選んだ数も、この場で変えていい。アヤは両手を台から離して待つ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Return
+ [0 # en: Return]
    ~ change = 0
    -> exhibits
+ [2000 # en: Return]
    ~ change = 2000
    -> exhibits
+ [8000 # en: Return]
    ~ change = 8000
    -> exhibits
+ [10000 # en: Return]
    ~ change = 10000
    -> exhibits

= count_retained
やりとりのあと、レジに残す｜額《がく》を書く。ほかの｜欄《らん》から｜自動《じどう》では入れない。｜単位《たんい》は円。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Count
+ [0 # en: Count]
    ~ retained = 0
    -> exhibits
+ [2000 # en: Count]
    ~ retained = 2000
    -> exhibits
+ [8000 # en: Count]
    ~ retained = 8000
    -> exhibits
+ [10000 # en: Count]
    ~ retained = 10000
    -> exhibits

= choose_settlement
今のやりとりを、何の｜支払い《しはらい》として書く？ # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Count
+ [代金 # en: Count]
    ~ settlement = "代金"
    -> exhibits
+ [予約金 # en: Count]
    ~ settlement = "予約金"
    -> exhibits

= review
出す：{tender == -1:｜未記入《みきにゅう》|{tender}}／返す：{change == -1:｜未記入《みきにゅう》|{change}}／残す：{retained == -1:未記入|{retained}}／何の分：{settlement == "":未記入|{settlement}} # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
どの｜欄《らん》も、まだ｜下書き《したがき》。直す時は、同じ選び方で、数も言葉も変えられる。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
折った名前の部分は、まだ閉じたままだ。四つの欄を一緒に出すまで、先へ進めない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Use the slip Aya brought to supper.
+ [布に戻す # en: Inspect]
    -> exhibits

= check_settlement
{tender == 10000 && change == 2000 && retained == 8000 && settlement == "代金":
    ~ won = true
    -> accepted
- else:
    ~ tender = -1
    ~ change = -1
    ~ retained = -1
    ~ settlement = ""
    -> retry
}

= retry
アヤは夕食の分を、｜封筒《ふうとう》の中でもう一度数える。ふたの下で、おわんの湯気が少なくなった。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya lays out a fresh cloth.
新しい｜布《ぬの》を出す。四つの｜欄《らん》を全部あけ、｜お札《おさつ》も元に戻す。レシートと表は、そのまま残る。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya lays out a fresh cloth.
+ [もう一度、布に向かう # en: Inspect]
    -> exhibits

= accepted
アヤの席から一万円。センの席から二千円。レジに残す八千円の横に、「｜代金《だいきん》」と書く。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Ten thousand from Aya, two thousand back from Sen. Beside the eight thousand left in the till, the draft records the full price.
お釣の二千円と、表の｜予約金《よやくきん》は、数字が同じ。でも、同じ役目の数字ではありません。 # speaker: uta # expr: neutral # bg: hakata_dessert # en: The change and the posted deposit have the same number. They do different jobs on the papers.
予約金は代金の一部。足して一万円にする表じゃない。今日は、八千円の代金が残った。 # speaker: jin # expr: neutral # bg: hakata_dessert # en: The deposit counts toward the price. The two posted amounts aren't added together. This exchange left the full eight thousand.
ああ。待ってって頼んだけん、まだ少しだけ払った気でおったと。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: Ah. Because I asked you to wait, I remembered it as only paying a little.
待ってほしかったのは本当。紙に書いたお金も、ここにある。どっちも、私の話なんやね。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: I really did want you to wait. And the money on the paper is here too. Both belong to my account.
アヤが下の折り目を開く。十八号、K-06、アヤの名前。センの｜署名《しょめい》が、同じ紙にある。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya opens the lower fold. Account eighteen, K-06, her name, and Sen's signature are on the same paper.
絵を受け取った時も、残りのお金は聞かれんかった。今なら、そこも思い出せる。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: Nobody asked for a balance when I received the figure either. I can remember that now.
センは｜封筒《ふうとう》の｜角《かど》を、まっすぐにする。アヤは紙を戻さず、｜布《ぬの》の上に置いておいた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Sen straightens an envelope corner. Aya leaves the slip open on the cloth.
{lead == "jin":
    僕も、待ってもらったことだけを先に話してた。自分の紙も、開かないといけないね。 # speaker: jin # expr: serious # bg: hakata_dessert # en: I kept starting with the part about asking you to wait too. I'll have to open my own papers.
    ここにない紙の答えは、まだ書かないでおこう。アヤさんの分は、アヤさんの紙で読めた。 # speaker: jin # expr: neutral # bg: hakata_dessert # en: Let's leave the answer about absent papers unwritten. We could read your account from your paper, Aya.
- else:
    私が包んだ時のことも、気持ちだけで書き直したくないです。紙と、した仕事と、｜両方《りょうほう》残したい。 # speaker: uta # expr: serious # bg: hakata_dessert # en: I don't want to rewrite my packing work from feelings alone either. I'd like to keep both the paper and what I did.
    アヤさん、名前の所まで写してもいいですか。読んだ人が、同じ紙だと分かるように。 # speaker: uta # expr: neutral # bg: hakata_dessert # en: Aya, may we copy the part with your name too? So someone reading it can identify the same paper.
}
陸さん、写してよかよ。名前も、その下も。元の紙は、私が持って帰るけん。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: Riku, you may copy it, including my name and the part below. I'll take the original home.
ありがとうございます。十八号、表と｜裏《うら》。元の紙をお返しした所も、書いておきます。 # speaker: riku # expr: neutral # bg: hakata_dessert # en: Thank you. Eighteen, front and back. I'll also record returning the original to you.
陸は書き終えても紙を重ねない。インクがかわくまで、白い端を指で持って待った。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Riku keeps the sheets apart, holding a blank margin while the ink dries.
アヤは自分の名前を、もう一度声にする。陸の字の横で、ゆっくりうなずいた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya reads her name aloud once more and nods slowly beside Riku's copy.
写した紙には、あの日と、今日の日を分けて書く。新しく書いた字を、古い字には重ねない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The copy records the original day and today separately. The new writing stays clear of the old.
布をたたむのは、紙がかわいてから。ウタは空いた手で、お茶の｜皿《さら》だけを先に下げた。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The cloth waits until the paper is dry. Uta uses her free hand to clear the tea saucer first.
布の上に、｜お札《おさつ》の角のあとが残る。アヤはそのくぼみを、手のひらでゆっくりならした。 # speaker: narrator # expr: neutral # bg: cg_shadow_supper # en: A bill corner has pressed a mark into the cloth. Aya smooths it slowly with her palm.
-> carbon

= carbon
アヤが、もう一つの｜封筒《ふうとう》を出す。電話の帳面から取った、青い｜控え《ひかえ》が入っている。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Aya takes out another envelope. It contains a blue carbon from the call book.
受け渡しの話をした時の紙。あの晩、フサさんにも、一晩あずけたと。かわかしてもらった。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: This is from the handover arrangements. Fusa kept it overnight that evening to dry it for me.
ええ。元の｜帳面《ちょうめん》は｜劇場《げきじょう》です。これは、電話を受けた側の｜控え《ひかえ》。日付をここで確かめてください。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Yes. The original book is at the theatre. This carbon belongs to the receiving side of the call. You can check its date here.
中の｜返事《へんじ》は、次の部屋で、二人に読んでもらおう。電話で話したのは、アヤさんとセンさん。 # speaker: uta # expr: neutral # bg: hakata_dessert # en: Let's have both parts read in the next room. The call was between Aya and Sen.
部屋の番号もある。一〇一と、一〇二。ひびきのの、仕事の部屋とアヤの｜客室《きゃくしつ》だ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: There are room identifiers too: 101 and 102, the Hibikino office and Aya's guest room.
｜鍵《かぎ》は、それぞれの人が持っていた。短い｜通路《つうろ》なら、どちらからでも歩ける。まだ、歩かせない。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Each had their own key. Either could have crossed the short passage. The walk has yet to be staged.
劇場にも、受け渡しの｜署名《しょめい》がある紙を残しています。けいこの紙と一緒です。 # speaker: sen # expr: neutral # bg: hakata_dessert # en: The theatre also kept a signed handover record with its rehearsal papers.
陸は｜封筒《ふうとう》の表に番号を写す。中の返事は開かず、｜会計《かいけい》の紙とは別のページにはさんだ。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: Riku copies the envelope number and files it separately from the account, leaving the reply inside.
フサさん、あの晩は、ほかの人の分も先に出してたね。ごはんの時、聞こうと思っとった。 # speaker: aya # expr: neutral # bg: hakata_dessert # en: Fusa, you had paid something ahead for the others too. I meant to ask you over supper.
次の晩のスタッフのお金です。私が｜立て替《たてか》えました。センさんの会計とは、別に書いてあります。 # speaker: fusa # expr: serious # bg: hakata_dessert # en: The crew's money for the following evening. I advanced it. My entry is separate from Sen's accounts.
｜売り上げ《うりあげ》の｜目標《もくひょう》までいけば、次の予約は消えません。台の｜予定表《よていひょう》にも、そのまま出しています。 # speaker: fusa # expr: serious # bg: hakata_dessert # en: If we meet the sales target, the next booking stays. It's still on the schedule at the counter.
もう一つ売れたら、先に出した分も戻せる。そう思う夜は、私にもありました。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: I did have evenings when I thought another sale could cover what I'd put forward.
取り置きだけの分も、その目標に入れましたか。僕は、そこを聞いておきたいです。 # speaker: jin # expr: serious # bg: hakata_dessert # en: Did you count unpaid holds toward that target? I want to ask that plainly.
予定と、入ったお金は、別の｜欄《らん》です。私の紙も、あとで一緒に開きましょう。 # speaker: fusa # expr: neutral # bg: hakata_dessert # en: Plans and money received have separate columns. Let's open my papers alongside the others later.
答えの横に、まだ開いていない紙の名前を書く。陸は｜鉛筆《えんぴつ》を置き、書き足す場所を残した。 # speaker: narrator # expr: neutral # bg: hakata_dessert # en: The unopened papers are listed beside the finding. Riku sets down the pencil and leaves room to add to it.
-> supper

= supper
台に戻ると、ふたのおわんが待っている。アヤは｜封筒《ふうとう》をしまってから、両手でふたを持ち上げた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: The covered bowls are waiting at the counter. Aya puts away her envelope before lifting her lid with both hands.
冷める前に間に合ったね。先に、いただきます。 # speaker: aya # expr: smile # bg: hakata_supper_counter # en: We made it before it went cold. I'll start now.
ジンは、さっき紙を置いた所に、はしを置きかける。水の玉を見て、少し横へずらした。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Jin nearly sets his chopsticks where the paper was. Seeing the water beads, he shifts them aside.
ウタが空いたいすを引く。｜手首《てくび》の｜輪《わ》から｜布《ぬの》を外し、かわいた方をアヤに向けた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Uta pulls out the empty stool, unloops the cloth from her wrist, and turns its dry side toward Aya.
この布、持って帰ってよか？　紙と一緒にして、忘れんように。 # speaker: aya # expr: smile # bg: hakata_supper_counter # en: May I take this cloth home? I'll keep it with the paper so I remember.
どうぞ。次に広げる時も、先にお声をかけます。 # speaker: uta # expr: neutral # bg: hakata_supper_counter # en: Of course. We'll ask first next time we need to spread it out too.
アヤは小さな絵はがきを出した。色のついた人形の絵。布の端に立てかける。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Aya takes out a postcard of a painted doll and props it against the cloth edge.
｜博多人形《はかたにんぎょう》は、｜素焼《すや》きのあとで色をつける。白い｜下地《したじ》をぬってから、色をつけることもある。 # note: shadow_hakata_clay # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Hakata dolls are painted after unglazed firing. A white ground may be applied before the colour.
アヤの絵はがきと、この晩の布の絵は、お話のためのもの。人形の作り方と、｜会計《かいけい》の答えは、別々に残す。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Aya's postcard and tonight's cloth illustration are fictional. The craft note and the account finding are filed separately.
陸はカードのすみに、布の｜四角《しかく》を小さく写す。絵はがきの持ち主の名前も、アヤに見せた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Riku copies a small cloth square into the card margin and shows Aya the owner credit.
センは、アヤの前に水を足す。封筒の口を直していた指を、今はコップから離している。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Sen tops up Aya's water. The fingers that straightened the envelope are clear of the glass now.
お食事の間、こちらに置いておきます。紙のお忘れ物がないか、あとでご一緒に。 # speaker: sen # expr: neutral # bg: hakata_supper_counter # en: I'll leave this here during supper. Afterwards, we'll check together that no papers are left behind.
アヤはうなずき、おわんを手前に引く。ふたの内側に残った水が、台に一つ落ちた。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Aya nods and draws her bowl closer. One drop falls from the inside of its lid onto the counter.
-> chapter_end

= chapter_end
次は大阪、ランタン｜劇場《げきじょう》のけいこの部屋へ。電話の｜控え《ひかえ》は、折ったまま持っていく。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: Next is the rehearsal room at Lantern Theatre in Osaka. The call carbon travels folded.
十八号の写しはかわいた。元の紙はアヤの｜封筒《ふうとう》へ。｜帳面《ちょうめん》には、次に開くための白いページが残っている。 # speaker: narrator # expr: neutral # bg: hakata_supper_counter # en: The copy of eighteen is dry. The original goes into Aya's envelope. A blank page waits in the claim book.
-> END

=== function check_link(a, b) ===
~ return won && ((a == "十八号のレシート" && b == "料金表") || (a == "料金表" && b == "十八号のレシート"))
