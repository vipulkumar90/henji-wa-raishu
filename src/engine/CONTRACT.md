# Ink authoring contract

Write dialogue and choices in Japanese. Avoid the ASCII tokens `|`, `[]`, `#`, `//`, and `<>` inside dialogue text because Ink reserves them for syntax.

- Use `｜喫茶店《きっさてん》` for furigana with a full-width bar. You can omit the bar when the contiguous base is entirely kanji, as in `帳簿《ちょうぼ》`. Add the bar for bases that contain kana. Keep spans flat and readings nonempty. Malformed groups display literally.
- Use `〖青色切符〗` for a clickable clue. Its Japanese text is also its clue ID, so use the exact same ID in the story's `LIST clues` and external calls. The span stays Japanese at every difficulty.
- Attach `# en: English line` to the Japanese line. For choice translations, put the tag inside the choice brackets, as in `* [奥へ進む # en: Go to the back room]`.
- Use `# speaker: id`, `# expr: id`, and `# bg: id` as line metadata. The bare reader shows the speaker value directly. Use your chapter knots as top-level knots.
- Attach `# clue: clue_id`, `# yokai: id`, and `# note: id` to grant a clue or unlock a casebook entry when the line is read or the tagged choice is picked. Multiple tags of each kind are allowed.

Declare `LIST clues = 青色切符, 合鍵` and use quoted clue IDs when calling externals. Use valid Ink identifiers. Declare `EXTERNAL present(clue_id)` for a choice whose outcome depends on the clue being in the player's inventory. The reader checks the exact ID when Ink calls it. You can also declare `EXTERNAL grant_clue(clue_id)` to grant an ID at the point of the call. Without inventory callbacks, these return false or do nothing, respectively. Put external calls where Ink evaluates the consequences of a choice, after its choice-only brackets.

Run `npm run ink` to compile `stories/sample.ink` into `src/generated/sample.json`. The browser loads the compiled story.

The reader's save stores a checkpoint string in `inkState` containing the raw Ink state and the clue inventory before the displayed beat. On Continue, the reader replays that beat and restores any clues collected since. This keeps the displayed outcome stable across reloads.

Difficulty is a global preference stored in `kd-settings`. Version 1 saves can still be opened if they contain a legacy difficulty field, which is ignored and omitted the next time the slot is saved.
