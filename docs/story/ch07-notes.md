# Ch7 notes (v1_finale, files ch07.*)

**Clue chain.** 祖母の券 + 奈保の券 (both undated chits, "今回" on neither; decoys, separate promises) -> 六枚目の注文票 (face 「注文主　奈保」, inside 「母にも一杯。」, first opened here) + 奈保より (Naho's book, flyleaf 「母へ　奈保より」) + 糸と澄より (daughters' book, flyleaf 「母へ　糸と澄より」) + 娘たちが自分で書いた注文 (Naho's note, 「…を一字ずつ写しました。」). Both books say the same line in the same place and ink as the leaf; the scene states this twice.

**Verb: link and offer.** Hub `exhibits` > `leaf / naho_book / sumi_book / note` (all four read) > `link` (clause to 「母へ　奈保より」 or 「母へ　糸と澄より」) > `offer` (持ち手を 奈保 / 奈保の母) > `proof` (grandmother's 「どっちの母でも…」 is the contradiction; present choice 注ぐ) > `check_offer`. Unique win: 糸と澄より | 奈保 | present 娘たちが自分で書いた注文. Any other move (including a consistent 奈保より + 奈保の母, or the right link with a wrong clue): `retry` (eight minutes pass, kettle cools, grandmother tells you to reread, all three variables reset, English = R). No per-piece feedback.

**What it teaches.** The relative clause fixes who wrote the order Naho copied (the daughters), so 母 is read from their side (= Naho); にも adds a recipient to the person who ordered, and the grandmother's chit stays a separate promise (Thursday).

**Last service (after the win).** `accepted` > `service` (lead says お席へどうぞ / 母さん、今日はここに座って; the other sister pours; Riku 「お届けします」; Naho's shoulder cloth falls; she takes the handle and waits for Riku to let go; Mame drops the sixth spoon; 「まだ熱いね。」; chipped rim) > `thursday` (grandmother tucks her chit behind her glasses; Riku sets six seats: Ritsu is invited too) > `harbour` (card 10, note `harbour`, "Six Saucers" label peeled) > `epilogue` (Fusa's pencil 「ペーパームーンの晩、ここで。」 on the wall calendar; Riku will lend the claim book on) > `chapter_end` (Vol.1 end beat, then -> END).

**check_link.** After `served`: (娘たちが自分で書いた注文, 糸と澄より), (六枚目の注文票, 糸と澄より).

**For later writers.**
- Variables: saw_leaf, saw_naho_book, saw_sumi_book, saw_note, w_link, w_offer, served. New ids: 六枚目の注文票, 奈保より, 糸と澄より, 娘たちが自分で書いた注文, 祖母の券, 奈保の券. Casebook note: harbour (card 10, appended to noteIds).
- Backgrounds cafe_counter_guest, harbour_wakamatsu, cg_finale_cup are used and must be registered in src/ui/art.ts (chapters.test fails on them until then). Speaker `grandmother` is used with expr neutral/smile only. Fusa is mentioned in narration only (no speaker id).
- Vol.2 hook: Riku lends the claim book to the next trip; Fusa's Paper Moon evening is pencilled at the cleaned counter. Vol.3 resupply (bean docket, sealed envelope) is not touched here. Naho's own book and the daughters' book remain at the café.
- Unverified and not stated: 席っちゃ, local frequency of よる. Card 10 wording uses only the verified coal-shipping and waterfront-buildings facts.
