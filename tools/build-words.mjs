// Builds src/generated/case1/words.json: every case line split into tappable words with readings, meanings and an example.
// Usage: node tools/build-words.mjs <path to jmdict-examples-eng-*.json>
// Data: JMdict (EDRDG, CC BY-SA 4.0) and Tatoeba (CC BY 2.0 FR), via https://github.com/scriptin/jmdict-simplified/releases
import { readFileSync, writeFileSync } from 'node:fs';
import kuromoji from 'kuromoji';
import { caseTexts } from '../stories/case1/texts.mjs';

const dir = new URL('../stories/case1/', import.meta.url);
const overrides = JSON.parse(readFileSync(new URL('words-overrides.json', dir), 'utf8'));
const { words } = JSON.parse(readFileSync(process.argv[2], 'utf8'));
const byId = new Map(words.map((w) => [w.id, w]));
const index = new Map();
for (const w of words)
  for (const f of [...w.kanji, ...w.kana]) index.set(f.text, [...(index.get(f.text) ?? []), w]);

const hira = (s) => s.replace(/[ァ-ヶ]/g, (c) => String.fromCharCode(c.charCodeAt(0) - 0x60));
const hasKanji = (s) => /[\p{Script=Han}々]/u.test(s);
const content = new Set(['名詞', '動詞', '形容詞', '副詞', '連体詞', '接続詞', '感動詞', '接頭詞']);

function lookup(text, reading, pos, stem) {
  if (overrides.skip.includes(text)) return null;
  const forced = overrides.entries[text];
  if (forced) return byId.get(forced) ?? null;
  const score = (w) => {
    const kanji = w.kanji.find((k) => k.text === text);
    const kana = w.kana.find((k) => k.text === text);
    const uk = w.sense[0].misc.includes('uk');
    if (!kanji && w.kanji.length && !uk) return -1;
    if (kanji && reading && !w.kana.some((k) => hira(k.text) === reading)) return -1;
    if (kanji && stem && text !== '来る' && !w.kana.some((k) => hira(k.text).startsWith(stem)))
      return -1;
    const parts = w.sense.flatMap((s) => s.partOfSpeech).join(' ');
    const verb = /\bv/.test(parts);
    return ((kanji ?? kana).common ? 4 : 0) + (pos === '動詞' ? (verb ? 3 : -3) : verb ? -1 : 0);
  };
  return (
    (index.get(text) ?? [])
      .map((w) => [score(w), w])
      .filter(([n]) => n >= 0)
      .sort((a, b) => b[0] - a[0])[0]?.[1] ?? null
  );
}

/** Splits a surface into [base, reading?] parts so furigana sits only over the kanji. */
function furigana(surface, reading) {
  if (!hasKanji(surface) || !reading) return [[surface]];
  const parts = surface.match(/[\p{Script=Han}々ヶ]+|[^\p{Script=Han}々ヶ]+/gu);
  const match = new RegExp(
    `^${parts.map((p) => (hasKanji(p) ? '(.+?)' : `(${hira(p)})`)).join('')}$`,
  ).exec(reading);
  return match
    ? parts.map((p, i) => (hasKanji(p) ? [p, match[i + 1]] : [p]))
    : [[surface, reading]];
}

const tokenizer = await new Promise((resolve, reject) =>
  kuromoji
    .builder({ dicPath: 'node_modules/kuromoji/dict' })
    .build((error, value) => (error ? reject(error) : resolve(value))),
);

const entries = {};
const missing = new Set();
const problems = new Set();
function addEntry(lemma, w) {
  const wanted = overrides.senses[lemma];
  const senseIndex = wanted
    ? w.sense.findIndex((s) => s.gloss.some((g) => g.text.includes(wanted)))
    : 0;
  if (senseIndex < 0) {
    problems.add(
      `No sense "${wanted}" for ${lemma}: ${w.sense.map((s) => s.gloss.map((g) => g.text).join('; ')).join(' / ')}`,
    );
    return null;
  }
  const sense = w.sense[senseIndex];
  const example = [...(sense.examples ?? [])].sort(
    (a, b) => a.sentences[0].text.length - b.sentences[0].text.length,
  )[0];
  const key = `${w.id}${senseIndex ? `-${senseIndex}` : ''}`;
  entries[key] ??= {
    word: hasKanji(lemma)
      ? lemma
      : w.sense[0].misc.includes('uk')
        ? lemma
        : (w.kanji[0]?.text ?? lemma),
    reading: (w.kana.find((k) => k.common) ?? w.kana[0]).text,
    meaning: sense.gloss
      .slice(0, 3)
      .map((g) => g.text)
      .join('; '),
    ...(example && {
      example: [
        example.sentences[0].text,
        example.sentences.find((s) => s.lang === 'eng')?.text ?? '',
        example.source.value,
      ],
    }),
  };
  return key;
}

const lines = {};
for (const text of caseTexts()) {
  const tokens = tokenizer.tokenize(text).map((t) => ({
    surface: t.surface_form,
    base: t.basic_form === '*' ? t.surface_form : t.basic_form,
    reading: overrides.readings[t.surface_form] ?? hira(t.reading ?? t.surface_form),
    pos: t.pos,
    detail: t.pos_detail_1,
    form: t.conjugated_form ?? '',
  }));
  const out = [];
  for (let i = 0; i < tokens.length;) {
    let used = 1;
    let entry = null;
    let lemma = '';
    if (content.has(tokens[i].pos))
      for (let n = Math.min(5, tokens.length - i); n > 0 && !entry; n--) {
        const run = tokens.slice(i, i + n);
        const last = run[n - 1];
        const surface = run.map((t) => t.surface).join('');
        if (overrides.custom[surface]) {
          const [reading, meaning] = overrides.custom[surface];
          entries[surface] = { word: surface, reading, meaning };
          entry = surface;
          used = n;
          break;
        }
        if (n > 1 && ['助詞', '記号'].includes(last.pos)) continue;
        lemma =
          run
            .slice(0, -1)
            .map((t) => t.surface)
            .join('') + last.base;
        // Compounds change their reading (人 as にん), so only single words are checked against it.
        const reading = n === 1 && last.base === last.surface ? last.reading : null;
        const stem = n === 1 && !reading ? furigana(last.surface, last.reading)[0][1] : null;
        entry = lookup(lemma, reading, last.pos, stem);
        used = n;
      }
    if (!entry) used = 1;
    // Keep endings (ました, ている, ない...) with their verb or adjective so a tap covers the whole form.
    let end = i + used;
    if (entry && typeof entry !== 'string' && ['動詞', '形容詞'].includes(tokens[end - 1].pos))
      while (
        end < tokens.length &&
        (tokens[end].pos === '助動詞' ||
          (tokens[end].pos === '動詞' && ['接尾', '非自立'].includes(tokens[end].detail)) ||
          (['て', 'で', 'たり', 'ば'].includes(tokens[end].surface) &&
            tokens[end].detail === '接続助詞'))
      )
        end++;
    const run = tokens.slice(i, end);
    const key = typeof entry === 'string' ? entry : entry ? addEntry(lemma, entry) : null;
    if (typeof entry === 'string' && hasKanji(entry)) {
      out.push([furigana(entry, entries[entry].reading), key]);
      i = end;
      continue;
    }
    if (!entry && content.has(tokens[i].pos) && hasKanji(tokens[i].surface))
      missing.add(tokens[i].surface);
    // Uninflected compounds take the dictionary's reading (一杯 is いっぱい, not いち + はい).
    const surface = run.map((t) => t.surface).join('');
    const kana = entry?.kana?.map((k) => hira(k.text));
    const spoken = run.map((t) => t.reading).join('');
    const fixed = entry?.kanji?.some((k) => k.text === surface) && !kana.includes(spoken);
    out.push([
      fixed ? furigana(surface, kana[0]) : run.flatMap((t) => furigana(t.surface, t.reading)),
      ...(key ? [key] : []),
    ]);
    i = end;
  }
  if (out.map(([parts]) => parts.map((p) => p[0]).join('')).join('') !== text)
    throw new Error(`Token mismatch: ${text}`);
  lines[text] = out;
}

if (problems.size) throw new Error([...problems].join('\n'));
writeFileSync(
  new URL('../src/generated/case1/words.json', import.meta.url),
  JSON.stringify({ entries, lines }),
);
console.log(
  `${Object.keys(lines).length} lines, ${Object.keys(entries).length} words, no example: ${Object.values(entries).filter((e) => !e.example).length}`,
);
console.log('Kanji words without an entry:', [...missing].join(' ') || 'none');
