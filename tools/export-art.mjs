// PNG art -> WebP in public/art. Portraits: flood-fill the flat grey backdrop from the border to alpha.
import sharp from 'sharp';
import { readdirSync } from 'node:fs';
// Sources: docs/art/ch1 and docs/art/vol1. bg_<id>.png -> bg/<id>.webp, cg_<id>.png -> bg/cg_<id>.webp,
// portrait_<character>_<expression>.png -> chars/<character>_<expression>.webp (grey backdrop cut out).
const DIRS = ['docs/art/ch1/', 'docs/art/vol1/', 'docs/art/vol2/'];
const chars = {};
for (const dir of DIRS)
  for (const f of readdirSync(dir)) {
    const bg = /^(?:bg_(\w+)|(cg_\w+))\.png$/.exec(f);
    if (bg)
      await sharp(dir + f)
        .resize({ width: 1920 })
        .webp({ quality: 82 })
        .toFile(`public/art/bg/${bg[1] ?? bg[2]}.webp`);
    const portrait = /^portrait_([a-z]+_[a-z]+)\.png$/.exec(f);
    if (portrait) chars[portrait[1]] = dir + f;
  }
for (const [id, file] of Object.entries(chars)) {
  const { data, info } = await sharp(file)
    .ensureAlpha()
    .raw()
    .toBuffer({ resolveWithObject: true });
  const { width: w, height: h } = info;
  const px = (x, y) => (y * w + x) * 4;
  const corners = [px(4, 4), px(w - 5, 4), px(4, h - 5), px(w - 5, h - 5)];
  const bg = [0, 1, 2].map((c) => corners.reduce((s, i) => s + data[i + c], 0) / 4);
  const dist = (i) => Math.hypot(data[i] - bg[0], data[i + 1] - bg[1], data[i + 2] - bg[2]);
  const TOL = 26,
    seen = new Uint8Array(w * h),
    q = [];
  const push = (x, y) => {
    if (x < 0 || y < 0 || x >= w || y >= h) return;
    const k = y * w + x;
    if (seen[k] || dist(k * 4) > TOL) return;
    seen[k] = 1;
    q.push(k);
  };
  for (let x = 0; x < w; x++) {
    push(x, 0);
    push(x, h - 1);
  }
  for (let y = 0; y < h; y++) {
    push(0, y);
    push(w - 1, y);
  }
  while (q.length) {
    const k = q.pop(),
      x = k % w,
      y = (k / w) | 0;
    push(x + 1, y);
    push(x - 1, y);
    push(x, y + 1);
    push(x, y - 1);
  }
  // Backdrop enclosed by the figure (between arm and body): only large, near-flat patches of the backdrop colour.
  for (let start = 0; start < w * h; start++) {
    if (seen[start] || dist(start * 4) > 9) continue;
    const patch = [start];
    seen[start] = 2;
    for (let n = 0; n < patch.length; n++) {
      const k = patch[n];
      const x = k % w;
      for (const next of [x + 1 < w ? k + 1 : -1, x ? k - 1 : -1, k + w, k - w])
        if (next >= 0 && next < w * h && !seen[next] && dist(next * 4) <= 14) {
          seen[next] = 2;
          patch.push(next);
        }
    }
    if (patch.length > (w * h) / 6000) for (const k of patch) seen[k] = 1;
  }
  for (let k = 0; k < w * h; k++) if (seen[k] === 1) data[k * 4 + 3] = 0;
  // 1px feather on the cut edge
  const a = Uint8Array.from({ length: w * h }, (_, k) => data[k * 4 + 3]);
  for (let y = 1; y < h - 1; y++)
    for (let x = 1; x < w - 1; x++) {
      const k = y * w + x;
      if (a[k] && (!a[k - 1] || !a[k + 1] || !a[k - w] || !a[k + w])) data[k * 4 + 3] = 140;
    }
  await sharp(data, { raw: info })
    .resize({ height: 1100 })
    .webp({ quality: 85, alphaQuality: 90 })
    .toFile(`public/art/chars/${id}.webp`);
}
console.log('ok');
