# Volume 2 Chapter 2 — v2_kokura

Audited and completed the existing draft; no engine or UI changes. Lead is inherited (`jin`/`uta`), never selected here.
Mechanic: inspect dispatch/roster/local rule/both removable backs, set `sheets` and `frames` (0–3), close once. Only 1/2 wins; all 15 other drafts clear both counts and cost the passing cart/unstringing beat. Reopen resets both counts without grading.
Intake grants `紙月出荷票`; inspection grants `荷造り記録`. Post-win unordered link is exactly those IDs. Ch6 must grant the existing dispatch locally, without declaring a duplicate catalog entry.
Stitches: opening café lesson → travel/counter/toki_claim → exhibits/slip/record/rule/backs → pack → check_close → crate_fail/retry or accepted/duty/exit_scene/chapter_end. `reopen` and `check_close` are silent.
Reading: unrelated café counts 4/5/6 precede the crate; exact local rule and dispatch carry 枚/点. Controls show 額 before 原画, with bare digits and neutral English. Mask both counters and their teaching equivalents: 1 master + 2 frames and 2 masters + 1 frame remain plausible.
Both backs are compatible company stock; either could already have been at the theatre. No actual original appears, only blank stand-ins; crate CG appears after commitment. Riku only copies/files/reads entries; Fusa voices the board possibility.
Continuity: roster `保管担当：ウタ`, Toki's shop key while the sample travelled, separate signed pending Nagoya job, Aya's Hakata supper invitation/copy. Toki worries about the next evening's wages; opening-night wages were already paid in the bible timeline.
Budget: both leads 125 walked content lines; Jin 3,329 / Uta 3,319 Japanese characters (ruby readings excluded; all draft variants counted). 17 stitches, 2 silent. Expanded the short draft without changing its solution.
English in all live deduction/retry stitches uses only Ch2 H/G/C/R; decisive metadata includes the individual 枚/点 forms. Exact pinned Japanese stays unmodified; specialist vocabulary elsewhere has ruby.
Facts: only verified Tanga Market location, generic Orio/Kokura travel and Kokura Misuzu white-fox kabuki motif. No train numbers/fares/platforms, dialect-frequency claims or TTS guarantees; no untested shadow-illusion claims.
Deviation: the café lesson remains a separate opening scene in Ch2's standalone replay rather than editing Ch1, per worker file scope. Wages refer to the next evening to preserve the fixed chronology.

## CASEBOOK

Append `shadow_fox_bell` to `yokaiIds`; no new `noteIds`. Maintainer must merge this object into `cards` (UI editing prohibited by override):

```ts
shadow_fox_bell: { kind: 'yokai', titleJa: '包み紙の白いきつね', titleEn: 'A white fox in wrapping paper', ja: '小倉三鈴の土鈴の一つは、地元の歌舞伎「小笠原騒動」の白い狐をかたどっている。トキが残りの包み紙で切った狐は、紙月の創作。', en: 'One of the Kokura Misuzu clay bells depicts the white fox from the local kabuki play Ogasawara Sōdō. Toki’s fox cut from leftover wrapping paper is fictional, made for Paper Moon.' },
```

Source: `docs/story/vol2-factcheck.md`, L84/L150 row (Kitakyushu Central Library / NDL reference 1000282197). Fiction explicitly distinguished in Japanese and English.
Registration handoff: speakers fusa/toki/jin/uta/aya/riku/narrator; expressions neutral/smile/serious/embarrassed/surprised; backgrounds cafe_day/kokura_market/kokura_counter/cg_shadow_crate. Maintainer owns art/cast/casebook registration.
Verification: own Vitest suite 16/16; `npm run ink` and `npm run lint` pass. Final `npx tsc -b` reports only concurrent `src/engine/v2ch03.test.ts:63` (unknown → VariableStateValue); earlier run passed. Chapter 2 generated JSON restored to baseline after compilation to honor source-only worker scope; maintainer must regenerate. No other chapter tests run.

## Japanese/design review · 2026-12-18

Replaced borrowed-packing-work wording with borrowed boxes/cloth. The pickup shop is explicitly fictional; removed the undocumented market-roof placement. Smoothed Fusa's courteous copying permission, added first-use/catalog readings and retained all exact counter/rule strings.

The full review is in `docs/story/review-v2-ch01 ch02 ch03 ch04.md`. Both leads retain the same whole-draft retries and protected evidence. Live deduction/retry English intentionally follows bible H/G/C/R, rather than translating decisive Japanese.
