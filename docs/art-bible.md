# Art Bible: Kissaten Detective (working title)

Anime-style mystery VN. Art made with an image model (Codex imagegen). Goal: looks drawn by a person with a plan, not "AI slop". All Japanese text is added in code, never in images.

## 1. Visual directions (test each as a style frame)
Frame test: same scene (kissaten interior, evening) + same protagonist, three ways. Pick one, lock it.

**A. Kōhaku Watercolour (soft painted BG + clean cel characters)**
- Backgrounds: gouache/watercolour look, visible paper grain, soft edges, rich greens and warm wood.
- Characters: thin dark-brown line (not black), 2-step cel shading, flat colour fills.
- Palette: warm, mid-saturation, cream highlights. Mood: cozy, nostalgic, Showa-era coffee shop.
- Best for: cozy chapters; risks looking too soft for noir chapters.

**B. Poster Flat (graphic, limited palette)**
- Bold shapes, 4-6 colours per scene plus one accent, almost no gradients, light grain overlay.
- Characters: medium-thick uniform line, 1-step shadow shapes, strong silhouettes.
- Backgrounds simplified but architecturally correct. Mood: stylish, modern, comedic-friendly.
- Best for: buildable consistency and fast generation; risks feeling cold if palette is too tight.

**C. Noir Cel (moody, high contrast)**
- Deep blue-black shadows, one warm practical light per scene (lamp, neon, train window).
- Characters: variable-but-controlled line (thicker on shadow side), 3-step cel shading, rim light.
- Palette: desaturated base, one saturated accent per scene. Mood: eerie, rainy, tense.
- Best for: yokai and night scenes; risks being too dark for UI readability and daytime cozy scenes.

Decision rule: choose by (1) character consistency across 5 generations, (2) readable at 1280x720 with dialogue box, (3) works for both cozy and eerie tone shifts with only lighting changes.

## 2. Shared rules (all directions)
**Proportions and faces**
- Grounded 6.5-7 head tall adults; students 6-6.5. Eyes medium size, set naturally, with visible lids and brow movement. No giant glossy doll eyes, no identical faces.
- Each character: unique face shape (round, long, square-jaw, heart, narrow), unique silhouette (hair mass, coat, bag), one signature colour and one signature prop.
- Hands drawn simple but correct: 5 fingers, natural pose; prefer hands in pockets, holding a cup, or partly hidden over awkward spreads.

**Line and shading**
- One line weight family per direction: character outline ~2.5px at 1080 height, interior lines ~1.5px, props thinner. Backgrounds lighter line than characters.
- Cel shading: base + 1 shadow (+ 1 deep shadow only in Noir). Hard-edged shadow shapes. No airbrush gradients on skin, no plastic specular highlights.

**Lighting by time of day**
- Morning: cool pale light, long soft shadows. Day: neutral, crisp. Evening: orange low light, long shadows. Night: blue ambient + warm practical lights. Rain: low contrast, wet reflections kept subtle.
- Glow only from real light sources, small and controlled; no global bloom.

**Colour script per city**
- Hibikino/Wakamatsu (home): harbour industrial blue-orange; teal water, rust cranes, Wakato Bridge red-orange, university greens, warm kissaten wood.
- Kokura: castle stone grey and green, river reflections, covered arcades, soft daylight; muted browns and slate.
- Hakata: festival and street-food warmth; yatai lantern amber, deep indigo evenings, river reflections.
- Osaka: dense neon magenta/cyan/yellow at night (shapes only, no readable signs), bright daytime shopfronts, canal water.
- Nagoya: gold and ochre accents, castle roof green, steel-and-glass station, calm bureaucratic beige; one gold accent per scene.
- Tokyo: cool grey-blue concrete, glass, rail-line geometry, late-night white LED; accent red from rail/traffic.
- Colour continuity: each city keeps its dominant 3 colours across all assets; yokai add one off-palette accent.

**Backgrounds**
- Detail budget: focal third (where dialogue sits) detailed; edges simpler. Props lived-in (cups, notices as blank paper shapes, wear). No clutter piles without purpose.
- Architecture: simple correct perspective, consistent vanishing points; landmarks from general description only (a red steel arch bridge, a white tiered castle keep, a station concourse).

**Camera and framing vocabulary**
- Establishing wide, medium two-shot, over-the-shoulder, close-up (eyes), insert (hands/object), low angle (yokai/menace), high angle (map or crime-scene overview). Use 35mm-like perspective; no extreme fisheye.
- Rule of thirds, leave a bottom 25% calm for dialogue box and 10% side margin for UI.

## 3. Asset specs
| Asset | Output size | Background | Notes |
|---|---|---|---|
| Model sheet | 3072x2048 | flat light grey | front, 3/4 or side, back, plus 6 expression heads; colour swatch row |
| Dialogue portrait | 1024x1536 (2:3), knee-up or bust | transparent PNG (or flat #00FF00 for keying) | 4-6 expressions: neutral, smile, surprised, serious, embarrassed/annoyed, plus one tone-specific (sad, smug, scared) |
| Background | 2560x1440 (16:9) | full scene | day and night variants of each key location; no characters |
| Yokai card | 1024x1536 (2:3) | illustrated, soft vignette | full figure, folkloric look, frame/border added in code, leave top and bottom 12% clear for UI text |
| Key-event CG | 2560x1440 (16:9) | full scene | max ~12 total; composed with characters on model |
| Clue item | 1024x1024 | flat neutral #D8D4CC | object only, front or top-down, soft contact shadow; paper items left blank, writing added in code |

Production exports: see section 7. Keep a 20% safe margin on portraits for crop.

## 4. HARD RULES
1. No text, kana, kanji, letters, numbers or signage lettering in any image. Signs, labels, tickets, receipts, screens, book spines and shop curtains are rendered blank or as abstract shapes. All Japanese is added in code.
2. No real brands or logos (drinks, convenience stores, rail operators, cars, phones, clothes).
3. No real people, celebrities or look-alikes.
4. Never copy existing anime characters, studios or artists, and never name them in prompts (no "in the style of ...").
5. Real landmarks only via general architectural description (arch bridge, castle keep, harbour cranes). No exact signage or proprietary details; fictional businesses and institutions only.
6. No watermarks, signatures or UI frames in output.

## 5. Prompt templates
Shared style line (paste from the chosen direction): `STYLE: <direction name>, <line weight>, <shading steps>, <palette>, <mood>.`

**Character model sheet**
```
Character model sheet, full body, front / side / back views plus six head expressions (neutral, smile, surprised, serious, embarrassed, angry), flat light grey background.
CHARACTER: <name role>, age <n>, <height/build>, <face shape>, <hair>, <eye colour/shape>, <outfit with layers and colours>, <signature prop>.
STYLE: <style line>. Grounded proportions, consistent line weight, clean cel shading.
Avoid: any text or lettering, logos, glossy plastic skin, doll eyes, extra fingers, bloom, watermark, fantasy armor.
```

**Dialogue portrait**
```
Attach: model sheet of <name>. Same character, same costume, same face. Portrait <knee-up/bust>, expression: <expression>, facing <angle>, transparent/flat background.
STYLE: <style line>. Light: <time of day>.
Avoid: face drift, changed outfit, text, logos, airbrush sheen, symmetrical blank stare, melted hands, watermark.
```

**Background**
```
16:9 background, no characters. LOCATION: <general description, fictional business>, <city>. TIME: <time/weather>. FOCAL AREA: <where>. Calm lower quarter. PALETTE: <city colour script>.
STYLE: <style line>. Correct perspective, lived-in details, signs and papers blank.
Avoid: readable text or kana, logos, real storefronts, clutter, over-bloom, tilted verticals, fantasy-poster look, watermark.
```

**Yokai card**
```
Portrait card illustration, full figure of <yokai name in English / description>, folkloric <form details>, setting hint: <place>. Muted palette plus one accent colour <colour>. Leave top and bottom 12% empty.
STYLE: <style line>. Not cute-mascot, not horror-gore.
Avoid: text, borders with lettering, generic fantasy dragon look, glowing aura overuse, logos, watermark.
```

**Key-event CG**
```
16:9 key scene: <what happens>. Characters (attach model sheets): <names> in costume <A>. Camera: <framing>. Light: <source>. Emotion: <tone>.
STYLE: <style line>.
Avoid: face drift, extra limbs, text, logos, symmetrical staging, bloom, cinematic fantasy poster look, watermark.
```

**Clue item**
```
Single object, flat neutral #D8D4CC background: <item description, blank paper surfaces>. Front/top-down view, soft contact shadow.
STYLE: <style line>, simple.
Avoid: ANY writing, kana, numbers, stamps with characters, brand marks, hands, clutter, watermark.
```

## 6. REJECT CHECKLIST (answer yes/no; any "yes" on 1-14 = reject and regenerate)
1. Hands or fingers wrong (count, fused, bent)?
2. Face drifts from the model sheet (eyes, jaw, hair parting, age)?
3. Plastic or airbrushed sheen on skin/hair?
4. Glow or bloom overused?
5. Melted or gibberish text-like marks anywhere (signs, paper, screens)?
6. Symmetric, dead-eyed or doll-like face?
7. Anatomy wrong (neck, shoulders, limbs, proportions)?
8. Line weight inconsistent with the locked direction?
9. Palette muddy or off the city colour script?
10. Over-rendered clutter, no focal point?
11. Generic fantasy-poster / stock "AI art" look?
12. Watermark, signature or logo visible?
13. Costume details wrong (colours, layers, props) vs model sheet?
14. Perspective errors (bent verticals, wrong vanishing points, floating furniture)?
15. (Warning, fix if cheap) Dialogue area too busy, or edge crops cut important parts?

Also reject any image that triggers a HARD RULE.

## 7. Consistency workflow
- Always attach the character model sheet (and the approved style frame) as reference in every portrait/CG prompt. Re-attach latest approved portrait when extending expressions.
- Generate in batches of 4, pick best, regenerate only the failing parts rather than starting over. Do not "fix" with vague prompts; use the checklist item.
- Lock seed/direction text: store the exact STYLE line in `docs/art-log.md` top section.
- Prompt log: every asset gets one row in `docs/art-log.md`:

```
| file path | asset type | prompt (exact) | ref images | verdict (accepted/rejected + checklist # failed) | date |
```

**File naming**: `lowercase-hyphen`, no spaces.
- Characters: `char-<id>-sheet.png`, `char-<id>-<expression>.png` (e.g. `char-mika-smile`)
- Backgrounds: `bg-<city>-<place>-<day|night>.png`
- Yokai: `yokai-<id>.png`; CGs: `cg-<ch##>-<slug>.png`; Clues: `clue-<ch##>-<slug>.png`
- Raw masters in `art/source/`, approved exports in `public/art/`.

**WebP export** (quality 82-88, `cwebp -q 85`; alpha for portraits)
- Backgrounds: 1920x1080 (plus 960x540 mobile)
- CG: 1920x1080 (plus 960x540)
- Portraits: 800x1200 with alpha (keep master PNG)
- Yokai cards: 800x1200
- Clues: 512x512
- Target under 250 KB for backgrounds and under 150 KB for portraits; keep masters as PNG outside the deployed bundle.
