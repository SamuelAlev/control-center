// Generates the bitmap icons the site serves from its own origin:
// public/favicon.ico (16, 32 and 48 px) and public/apple-touch-icon.png (180 px),
// both drawn from the app logo (public/favicon.svg).
// Browsers use the SVG; these two exist for everything
// that asks the site for a well-known path instead of reading the page's
// <link rel="icon">: favicon services (the icon an analytics dashboard or a
// search result shows), feed readers, and iOS home screen bookmarks. Their
// names are fixed by those clients, so they are not content-hashed.
// Re-run after changing the logo, from docs/:  node scripts/gen-favicon.mjs
import sharp from "sharp";
import { writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const publicDir = new URL("../public/", import.meta.url);
const logo = fileURLToPath(new URL("favicon.svg", publicDir));

const render = (size) => sharp(logo).resize(size, size, { kernel: "lanczos3" });

/** One ICO image: a 32-bit BMP without its file header, which every reader of
 *  the format understands (a PNG entry is newer and some icon fetchers skip it). */
async function bitmap(size) {
  const rgba = await render(size).ensureAlpha().raw().toBuffer();
  const maskRow = Math.ceil(size / 32) * 4;
  const out = Buffer.alloc(40 + size * size * 4 + maskRow * size);
  out.writeUInt32LE(40, 0); // BITMAPINFOHEADER
  out.writeInt32LE(size, 4);
  out.writeInt32LE(size * 2, 8); // colour rows plus the 1-bit mask rows
  out.writeUInt16LE(1, 12);
  out.writeUInt16LE(32, 14);
  out.writeUInt32LE(size * size * 4, 20);
  for (let y = 0; y < size; y++) {
    for (let x = 0; x < size; x++) {
      const from = (y * size + x) * 4;
      const to = 40 + ((size - 1 - y) * size + x) * 4; // rows run bottom-up, BGRA
      out[to] = rgba[from + 2];
      out[to + 1] = rgba[from + 1];
      out[to + 2] = rgba[from];
      out[to + 3] = rgba[from + 3];
    }
  }
  return out; // the mask stays zero: transparency is the alpha channel's
}

const sizes = [16, 32, 48];
const images = await Promise.all(sizes.map(bitmap));
const header = Buffer.alloc(6 + 16 * sizes.length);
header.writeUInt16LE(1, 2); // type: icon
header.writeUInt16LE(sizes.length, 4);
let offset = header.length;
sizes.forEach((size, i) => {
  const entry = 6 + 16 * i;
  header[entry] = size;
  header[entry + 1] = size;
  header.writeUInt16LE(1, entry + 4);
  header.writeUInt16LE(32, entry + 6);
  header.writeUInt32LE(images[i].length, entry + 8);
  header.writeUInt32LE(offset, entry + 12);
  offset += images[i].length;
});
writeFileSync(new URL("favicon.ico", publicDir), Buffer.concat([header, ...images]));

// iOS draws its own rounded mask and shows black behind any transparency.
await render(180)
  .flatten({ background: "#fa500f" })
  .png({ compressionLevel: 9 })
  .toFile(fileURLToPath(new URL("apple-touch-icon.png", publicDir)));

console.log(`[gen-favicon] wrote public/favicon.ico (${sizes.join(", ")} px) and public/apple-touch-icon.png (180 px)`);
