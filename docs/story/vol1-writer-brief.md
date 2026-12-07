# Vol.1 chapter writer brief (Ch2 to Ch7)

You write ONE chapter as Ink, a clue catalog, a meta file and a solution test. The chapter's design is fixed by `docs/story/vol1-bible-v3.md` (read the cast table, the chapter's section, the copy sheet row, the casebook table, the handover table and "Travel and continuity") and by the fixes below. Do not reopen the mystery, culprit, clue plants or solutions.

## Read first
1. `docs/story/vol1-bible-v3.md` (your chapter + Ch1 + the "What the player can prove" table).
2. `src/engine/CONTRACT.md` (tags, externals, retry pattern, difficulty).
3. `stories/vol1/ch01.ink` and `stories/vol1/ch01.clues.json`: the style template. Copy its conventions exactly: knot name = `v1_<place>`, `= chapter_end` stitch ends the chapter and `-> END`, `LIST clues = ...`, `EXTERNAL present`, `EXTERNAL check_link`, `VAR submitted_clue`, `VAR lead`, furigana `｜漢字《かんじ》`, clue spans `〖text〗`, per-line tags `# speaker: # expr: # bg: # en:`. Every spoken/narrated line carries `# en:` (natural English for the whole line; decisive Japanese forms must NOT appear in `# en:`).
4. `src/engine/ch01.test.ts` and `src/engine/chapters.test.ts` (generic checks; may land while you work) for what will be tested.
5. `docs/story/vol1-factcheck.md` for the only verified real-world facts you may state. Do not invent facts about real places, trains or institutions. No dated timetables.
6. `docs/story/vol1-playtest-v3.md` section 6 (fixes), restated below.

## Fixes to apply while scripting (from the v3 playtest)
- Ch1 is done. In Ch2+ keep Ritsu a live suspect through Ch5 (shift motive, till evasion, the sleeve he handled). Keep Riku's rota to the Ch1/Ch3/Ch6 plants only.
- Ch3: do NOT put Riku's rota under the stub. Put one item only Ritsu could have left on the same desk as the stub (his Thursday staffing request). Riku's four usual breakfasts appear on his own rota later, not as a pointing finger.
- Ch4: label the two handover points 「正面の受付／楽屋口」 (not 店内). 店 is the named café inside the theatre (fictional "Lantern Theatre" café); Yae's refusal 「店には行かへん」 refers to that café, she accepts the coffee at either point. Give both points equal weight, walking time, staffing.
- Ch7: hint English is exactly 「Read the note and both books.」 State in the scene that both books match the leaf equally in page position and ink colour.
- Failure must cost something small (a story beat that changes, e.g. a character reacts, a few minutes pass) so guessing is not free; reset the whole move together; no per-piece feedback.
- Every chapter needs one different deduction verb (see the bible per-chapter "Goal"); build it from Ink choices plus the board `check_link` rule (as Ch1 does), not new engine code.

## Dialect and register
Hibikino/Wakamatsu 北九州弁 (〜けね, 〜ちゃ, 〜とる), Ritsu/Kokura standard-leaning, Kayo 博多弁 (〜と？, 〜ばい), Yae 関西弁 (〜へん, 〜やん), Towa 名古屋弁 (〜だがね, 〜みゃあ, 〜きゃあ in moderation), Tokyo standard. Level N3: common vocabulary, no rare kanji; every kanji above ~N4 gets ruby on its first lines in each stitch. Keep sentences short.

## Deliverables (write all of them)
- `stories/vol1/chNN.ink`: 3,300 to 4,500 Japanese-play words (about what Ch1 has). Both leads (ito/sumi) as in Ch1: `VAR lead` is pre-seeded by the app from the previous chapter; never ask again, branch `{lead == "ito": ... - else: ...}` for the few lead-specific lines. First knot is `-> v1_<place>` at top.
- `stories/vol1/chNN.clues.json`: same schema as ch01 (id, kind, titleJa, lines). Clue ids are the literal Japanese clue spans; they must also be members of `LIST clues` and be unique across ALL chapters (use `grep` on existing `*.clues.json`).
- `stories/vol1/chNN.meta.json`: `{"decisive": ["..."]}` the Japanese forms that must never appear in `# en:` lines.
- `src/engine/chNN.test.ts`: solution test using `src/engine/walk.ts` if present: exactly one winning submission path, wrong moves reachable and each leads to a retry scene, English-leak check on deduction stitches against the bible's H/G/C/R copy row, both leads reach `chapter_end`.
- `docs/story/chNN-notes.md` (<=25 lines): clue chain, the verb mechanic, what each stitch teaches, and anything the next chapter writer must know (new variables, ids).

## Art ids you may use (files being produced; use only these)
`# bg:` ids: cafe_day, cafe_night, wakato_dusk, cg_wet_hand, plus new ones by chapter:
Ch2 kokura_market, kokura_counter, cg_kokura_bags · Ch3 hakata_dessert, hakata_shrine, cg_hakata_spoons · Ch4 osaka_table, osaka_stage_door, osaka_dotonbori_night, cg_osaka_latch · Ch5 nagoya_arcade, nagoya_greengrocer, cg_nagoya_basket · Ch6 tokyo_kappabashi, tokyo_workbench, cg_tokyo_tray · Ch7 cafe_counter_guest, harbour_wakamatsu, cafe_day, cafe_night, cg_finale_cup.
`# speaker:` ids: ito sumi naho riku mame ritsu kayo yae towa grandmother narrator. `# expr:` ids: neutral smile surprised serious embarrassed angry (portraits exist for: ritsu neutral/serious/embarrassed · kayo neutral/smile/serious · yae neutral/serious/smile · towa neutral/smile/surprised · grandmother neutral/smile · others per `src/ui/art.ts`). Other expressions fall back to neutral. New bg ids are registered by the maintainer when the art lands; list them in your notes if you need any more.
Casebook: grant `# yokai:` / `# note:` ids named like the bible's card table (snake_case, e.g. `kokura_bells`); append them to `src/ui/casebook.ts` arrays.

## Rules
- Original content only. No real person is accused of anything; shops, theatres, couriers are fictional.
- Japanese lines are the game; English is hint-level. Follow the chapter's H/G/C/R copy row for English inside the deduction stitches: nothing else in English there.
- Use Bash with `</dev/null` on git/npm/npx; never a bare `cat`. Do not commit or push. Do not touch ch01 files, the engine, or the UI (except appending ids in `src/ui/casebook.ts`).
- Verify: `npm run ink`, `npm test`, `npm run lint`, `npx tsc -b`, `npx prettier --write stories src`. All green. Compile warnings are failures.
- Report (<=15 lines): words, stitches, clue list, how the deduction works and its unique solution, any bible deviation and why, any `UNVERIFIED` facts you refused to state.
