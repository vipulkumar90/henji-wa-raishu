// Contact sheet of docs/art/vol1 art (bg, cg, portraits) -> docs/shots/vol1-contact.jpg. Optional arg: regex on file name.
import sharp from 'sharp';
import { readdirSync } from 'node:fs';
const dir = 'docs/art/vol1/';
const only = process.argv[2] ? new RegExp(process.argv[2]) : null;
const files = readdirSync(dir).filter(
  (f) => /^(bg_|cg_|portrait_[a-z]+_[a-z]+\.png)/.test(f) && (!only || only.test(f)),
);
const W = 320;
const H = 200;
const cols = 5;
const tiles = await Promise.all(
  files.map(async (f, i) => ({
    input: await sharp(dir + f)
      .resize(W, H, { fit: 'contain', background: '#333' })
      .jpeg()
      .toBuffer(),
    left: (i % cols) * W,
    top: Math.floor(i / cols) * H,
  })),
);
await sharp({
  create: {
    width: cols * W,
    height: Math.ceil(files.length / cols) * H,
    channels: 3,
    background: '#222',
  },
})
  .composite(tiles)
  .jpeg({ quality: 70 })
  .toFile('docs/shots/vol1-contact.jpg');
console.log(files.join(' '));
