// Rewrites the id lists in src/ui/art.ts from the files in public/art (run after tools/export-art.mjs).
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
const ids = (dir) =>
  readdirSync(dir)
    .filter((f) => f.endsWith('.webp'))
    .map((f) => f.replace(/\.webp$/, ''))
    .sort();
const list = (name, values) =>
  `export const ${name} = [\n${values.map((v) => `  '${v}',`).join('\n')}\n] as const;`;
let src = readFileSync('src/ui/art.ts', 'utf8');
src = src.replace(
  /export const portraitFiles = \[[\s\S]*?\] as const;/,
  list('portraitFiles', ids('public/art/chars')),
);
src = src.replace(
  /export const backgroundIds = \[[\s\S]*?\] as const;/,
  list('backgroundIds', ids('public/art/bg')),
);
writeFileSync('src/ui/art.ts', src);
