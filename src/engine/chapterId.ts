// Chapter ids from file paths: Vol.1 keeps its original `ch01`..`ch07`; later volumes are `v2ch01`, `v3ch01`...
export function chapterId(path: string) {
  const match = /vol(\d+)\/(ch\d+)/.exec(path);
  if (!match) return path;
  return match[1] === '1' ? match[2] : `v${match[1]}${match[2]}`;
}

export function volumeOf(id: string) {
  return /^v(\d+)ch/.exec(id)?.[1] ?? '1';
}
