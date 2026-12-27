import { readFileSync } from 'node:fs';

const read = (name) => readFileSync(new URL(name, import.meta.url), 'utf8');

/** Expands `{condition: a|b}` into each text the player can see. */
function variants(text) {
  const inline = /\{[^{}:|]*:([^{}|]*)\|([^{}]*)\}/.exec(text);
  if (!inline) return [text];
  return [inline[1], inline[2]].flatMap((part) =>
    variants(
      text.slice(0, inline.index) + part.trim() + text.slice(inline.index + inline[0].length),
    ),
  );
}

export const cases = ['case1', 'case2'];

/** Every Japanese text shown in the cases: story lines, choices and documents. */
export function caseTexts(only = cases) {
  const texts = [];
  for (const raw of only.flatMap((id) => read(`${id}/${id}.ink`).split(/\r?\n/))) {
    const line = raw.trim();
    if (!line || /^(\/\/|VAR|~|->|=|\}|\{$|- else:|- (served|shown)\b)/.test(line)) continue;
    const text = line
      .replace(/^[+*-]\s*/, '')
      .replace(/^\[/, '')
      .split(' # ')[0]
      .replace(/\]$/, '')
      .trim();
    texts.push(...variants(text));
  }
  for (const doc of only.flatMap((id) => Object.values(JSON.parse(read(`${id}/docs.json`)))))
    texts.push(doc.title, ...doc.lines.map(([, text]) => text));
  return [...new Set(texts)];
}
