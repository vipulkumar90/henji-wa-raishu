import { mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { format, resolveConfig } from 'prettier';
import { compileInk } from './compile-ink.mjs';

const volumes = readdirSync(new URL('./', import.meta.url), { withFileTypes: true })
  .filter((entry) => entry.isDirectory() && /^vol\d+$/.test(entry.name))
  .map((entry) => entry.name)
  .sort();
const chapters = volumes.flatMap((volume) =>
  readdirSync(new URL(`./${volume}/`, import.meta.url), { withFileTypes: true })
    .filter((entry) => entry.isFile() && entry.name.endsWith('.ink'))
    .map((entry) => `${volume}/${entry.name}`)
    .sort(),
);

for (const name of ['sample.ink', 'case1/case1.ink', 'case2/case2.ink', ...chapters]) {
  const source = new URL(name, import.meta.url);
  const json = compileInk(readFileSync(source, 'utf8'), name);
  const filepath = fileURLToPath(
    new URL(`../src/generated/${name.slice(0, -4)}.json`, import.meta.url),
  );
  mkdirSync(dirname(filepath), { recursive: true });
  const config = await resolveConfig(filepath);
  writeFileSync(filepath, await format(json, { ...config, filepath }));
}
