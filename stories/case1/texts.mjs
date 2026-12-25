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

/** Every Japanese text shown in Case 1: story lines, choices and documents. */
export function caseTexts() {
  const texts = [];
  for (const raw of read('case1.ink').split(/\r?\n/)) {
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
  for (const doc of Object.values(JSON.parse(read('docs.json'))))
    texts.push(doc.title, ...doc.lines.map(([, text]) => text));
  return [...new Set(texts)];
}
