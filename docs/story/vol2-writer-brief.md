# Vol.2 chapter writer brief (Ch1 to Ch7)

You write ONE chapter of Volume 2 (影だけ売約済み / The Shadow Is Sold) as Ink, a clue catalog, a meta file and a solution test. The design is fixed by `docs/story/vol2-bible-v3.md` (panel-approved: sol 19/20, skeptic vote in `docs/story/votes-v3/`). Read it whole: premise, lead handling, timeline table, plant table, reading and staging (H/G/C/R English copy sheet per chapter and mode, blind reading), YOUR chapter section, cast table, casebook table, handover table, engine map, clue-id table, pinned-strings table, changes. Do not reopen the mystery, culprit (Sen sold K-06 twice), plants or solutions.

## Read first
1. `docs/story/vol2-bible-v3.md`, then `docs/story/vol2-factcheck.md` (only verified facts may be stated; UNVERIFIED items stay out or use the stated fallback), `docs/story/votes-v3/*.md` (live concerns to handle while scripting).
2. `src/engine/CONTRACT.md` (tags, externals, retry pattern, difficulty).
3. Style templates from Volume 1, which is shipped and tested: `stories/vol1/ch01.ink`, `ch02.ink`, `ch07.ink` and their `.clues.json`, `.meta.json`, `src/engine/ch0N.test.ts`, `docs/story/ch0N-notes.md`, `docs/story/vol1-writer-brief.md` (conventions: knot name, `-> chapter_end`/`-> END`, LIST clues, EXTERNAL present/check_link, VAR submitted_clue, furigana `｜漢字《かんじ》`, clue spans `〖text〗`, tags `# speaker: # expr: # bg: # en:`, retry stitch that resets the whole move, silent stitches in meta).
4. `src/engine/chapters.test.ts` + `src/engine/walk.ts` (generic checks already applied to every `stories/vol*/ch*.ink`).

## Volume 2 specifics
- Files: `stories/vol2/chNN.ink`, `chNN.clues.json`, `chNN.meta.json`; tests `src/engine/v2chNN.test.ts`; notes `docs/story/v2chNN-notes.md`. First knot `v2_<place>` (hibikino, kokura, hakata, osaka, nagoya, tokyo, finale). Compile with `npm run ink` (compiles every `stories/vol*/`). App ids become `v2ch01`..`v2ch07`.
- Lead: `VAR lead = ""`. Chapter 1 ENDS the opening argument with the choice of who catches the backing board: Jin (`~ lead = "jin"`) or Uta (`~ lead = "uta"`), exactly the bible's two lines. Chapters 2 to 7 receive `lead` from the app (never ask again); branch `{lead == "jin": ... - else: ...}` only for the bible's lead-specific lines. The Vol.1 variable value (`ito`/`sumi`) is NOT carried into Volume 2.
- Cast speakers (ids): `sen toki fusa aya jin uta maker riku narrator`. Portraits exist (or are being generated) for sen, toki, fusa, aya, jin, uta, maker: expressions neutral plus two each (sen serious/embarrassed; toki serious/smile; fusa smile/serious; aya smile/surprised; jin serious/embarrassed; uta serious/surprised; maker smile/serious); riku per `src/ui/art.ts`. Other expressions fall back to neutral. Riku only files exhibits and copies; he never deduces.
- Backgrounds (`# bg:` ids): `cafe_night cafe_day wakato_dusk cafe_counter_guest kokura_market kokura_counter hakata_dessert hakata_shrine osaka_table osaka_stage_door osaka_dotonbori_night nagoya_arcade tokyo_kappabashi tokyo_workbench` plus new Vol.2 art `cafe_shadow_screen hakata_supper_counter nagoya_frame_bench` and CGs `cg_shadow_bow cg_shadow_crate cg_shadow_supper cg_shadow_knock cg_shadow_aperture cg_shadow_payroll cg_shadow_program`. Use only these; the maintainer registers the new ones when the art lands (the bg-id test fails until then: expected, do not edit `art.ts`, `cast.ts`).
- Clue ids: exactly the table in bible v3. They are literal Japanese strings, unique across ALL `stories/vol*/*.clues.json` (the app loads one shared catalog: `grep` before you finish). Reuse of Vol.1 ids is forbidden. If you need an id the table lacks, add it and list it in your notes.
- Casebook: grant `# yokai:`/`# note:` ids from the bible card table (snake_case). Append the id to `yokaiIds`/`noteIds` in `src/ui/casebook.ts` and add a card object to `cards` there (titleJa/titleEn/ja/en; facts only from the factcheck, fiction clearly marked). Card 1 of Vol.1 gets Toki's paper kappa insert via a new id `paper_kappa` (note).
- English inside each deduction is EXACTLY the chapter's H/G/C/R row from the bible and nothing else; put decisive forms (bible "Decisive forms" per chapter) into `meta.json` `decisive`; the generic test forbids them in `# en:`. Pinned strings in the bible's table must appear verbatim.
- Mask test discipline: no English, narration, art or choice label before the submission may reveal which of the two remaining answers is right. Wrong move = whole move resets + one small story beat (per bible).
- Fairness test (yours): exactly the intended winning submission(s) set the win variable; all others route to retry; both leads reach `chapter_end`; check_link pairs are false before commitment and true after.

## Rules
- Japanese N3, short sentences, furigana on kanji above N4 (clue spans cannot carry ruby: choose clue strings accordingly). Dialect per bible cast table (Aya 博多弁, maker 名古屋弁 light, others standard; Sen seller keigo).
- Original content; fictional shops, theatres and people; real places generic; nothing UNVERIFIED stated as fact.
- Word budget: shared script about the bible's number for your chapter (English-equivalent words in `# en:` plus Japanese lines of similar density to Vol.1 chapters: ~120-135 tagged lines, 3,300 to 4,500 Japanese characters).
- Shell: `</dev/null` on git/npm/npx; never a bare `cat`. Do not commit or push. Do not edit the engine, UI, other chapters, or `art.ts`/`cast.ts` (the maintainer does); you may append to `casebook.ts`.
- Verify: `npm run ink`, `npx vitest run src/engine`, `npm run lint`, `npx tsc -b`, `npx prettier --write stories src`. All green except the expected art-id/speaker registration failures; list them.
- Report (<=15 lines): lines/chars, stitches, clue ids, the verb mechanic and its unique solution, deviations from the bible and why, UNVERIFIED items refused.

## Panel notes to apply while scripting (round-2 votes: READY, 19/20 each)
- Ch5: do not print the order line as 「…額　二点」: Ch2 teaches that this maker counts paper in 枚, so 二点 rules out the paper-copy rows before 開口部 is read. Use 「見本と同じ大きさの開口部がある額／数量 2」 (or blank 二点 together with the noun phrase) and grade rows 1+3 exactly.
- Ch1 stock key must not say K-06 is a single sheet (Ch2 owns that discovery). Add ruby to 再生. Ch6 has four surviving combinations under the mask, not two: make the text consistent with that.
- Vol.1 clue ids are taken (grep `stories/vol1/*.clues.json`); use the bible's `紙月出荷票` for the Paper Moon dispatch slip.
