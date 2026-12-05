import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { Compiler } from 'inkjs/compiler/Compiler';
import { format, resolveConfig } from 'prettier';

const source = new URL('./sample.ink', import.meta.url);
const output = new URL('../src/generated/', import.meta.url);
const compiler = new Compiler(readFileSync(source, 'utf8'));
let story;
try {
  story = compiler.Compile();
} catch (error) {
  if (compiler.errors.length) throw new Error(compiler.errors.join('\n'), { cause: error });
  throw error;
}
if (compiler.errors.length || compiler.warnings.length) {
  throw new Error([...compiler.errors, ...compiler.warnings].join('\n'));
}
mkdirSync(output, { recursive: true });
const filepath = fileURLToPath(new URL('sample.json', output));
const config = await resolveConfig(filepath);
writeFileSync(filepath, await format(story.ToJson(), { ...config, filepath }));
