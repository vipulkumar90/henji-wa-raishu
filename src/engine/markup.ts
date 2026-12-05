export type Segment =
  { kind: 'text' | 'clue'; base: string } | { kind: 'ruby'; base: string; reading: string };

export function parseLine(text: string): Segment[] {
  const segments: Segment[] = [];
  let plain = '';
  const flush = () => {
    if (plain) segments.push({ kind: 'text', base: plain });
    plain = '';
  };

  const explicitBase = /｜([^｜《》〖〗\r\n]+)(?=《)/y;
  for (let index = 0; index < text.length;) {
    explicitBase.lastIndex = index;
    const explicit = text[index] === '｜' ? explicitBase.exec(text)?.[1] : undefined;
    const opener = explicit ? index + explicit.length + 1 : index;
    const mark = text[opener];
    if (mark !== '《' && mark !== '〖') {
      plain += text[index++];
      continue;
    }

    const closers = [mark === '《' ? '》' : '〗'];
    let nested = false;
    let end = opener + 1;
    for (; end < text.length && closers.length; end++) {
      const character = text[end];
      if (character === '《' || character === '〖') {
        nested = true;
        closers.push(character === '《' ? '》' : '〗');
      } else if (character === closers.at(-1)) {
        closers.pop();
      }
    }
    if (closers.length) end = text.length;

    const content = text.slice(opener + 1, end - 1);
    const base = explicit ?? plain.match(/\p{Script=Han}+$/u)?.[0];
    if (closers.length || nested || !content.trim() || /[｜《》〖〗\r\n]/.test(content)) {
      plain += text.slice(index, end);
    } else if (mark === '〖') {
      flush();
      segments.push({ kind: 'clue', base: content });
    } else if (base) {
      if (!explicit) plain = plain.slice(0, -base.length);
      flush();
      segments.push({ kind: 'ruby', base, reading: content });
    } else {
      plain += text.slice(index, end);
    }
    index = end;
  }
  flush();
  return segments;
}
