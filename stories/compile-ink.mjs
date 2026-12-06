import { Compiler, InkParser } from 'inkjs/compiler/Compiler';
import { CharacterRange } from 'inkjs/compiler/Parser/CharacterRange';

// inkjs includes kanji in identifiers, but omits kana. Enable literal clue IDs
// for this synchronous compile without altering the reader or subsequent compiles.
export function compileInk(text, filename) {
  const ranges = InkParser.ListAllCharacterRanges;
  InkParser.ListAllCharacterRanges = () => [
    ...ranges(),
    CharacterRange.Define('ぁ', 'ゖ'),
    CharacterRange.Define('ァ', 'ヺ'),
    CharacterRange.Define('ー', 'ー'),
  ];
  const compiler = new Compiler(text);
  try {
    const json = compiler.Compile().ToJson();
    if (compiler.warnings.length) throw new Error(compiler.warnings.join('\n'));
    return json;
  } catch (cause) {
    throw new Error(`${filename}: ${compiler.errors.join('\n') || cause}`, { cause });
  } finally {
    InkParser.ListAllCharacterRanges = ranges;
  }
}
