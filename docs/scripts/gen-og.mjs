// Generates the Open Graph / Twitter social card at public/og.png (1200×630).
// The background is a CPU port of the ember cloudscape fragment shader
// (assets/shaders/hero_background_dark.frag; the docs hero draws cumulus decks
// over the same ember sky instead), rendered at the frozen frame
// (u_time = 0) — the same single frame the app shows under reduced-motion. The
// dark scene reads as a brand moment on a social card where the light one washes
// out. The brand lockup, the landing hero's headline and its paraglider are
// composited over it via sharp.
// Re-run after changing the headline/palette/scene, from docs/:
//   node scripts/gen-og.mjs
// then rename public/og.png to og.<first 8 hex of its sha256>.png, point
// cdn.ogImage (src/data/cdn.ts) at it and publish the file to the files origin.
// (sceneColorLight is kept for reference / a future light variant.)
import { mkdtempSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { fileURLToPath } from "node:url";

// The card is set in the app's own Manrope, which is not a system font: point
// fontconfig at the repo copy before sharp loads, so a machine without it
// cannot silently render the card in a fallback face.
const fontDir = fileURLToPath(new URL("../../packages/cc_ui/fonts/", import.meta.url));
const fontConfig = join(mkdtempSync(join(tmpdir(), "gen-og-")), "fonts.conf");
writeFileSync(
  fontConfig,
  `<?xml version="1.0"?><fontconfig><dir>${fontDir}</dir><cachedir>${join(fontConfig, "..", "cache")}</cachedir></fontconfig>`,
);
process.env.FONTCONFIG_FILE = fontConfig;
const { default: sharpFn } = await import("sharp");

const W = 1200;
const H = 630;

/* ── Shader maths (ported verbatim from the .frag) ────────────────────── */
const fract = (x) => x - Math.floor(x);
const clamp = (x, a, b) => Math.min(b, Math.max(a, x));
const mix = (a, b, t) => a + (b - a) * t;
const mix3 = (a, b, t) => [
  mix(a[0], b[0], t),
  mix(a[1], b[1], t),
  mix(a[2], b[2], t),
];
function smoothstep(e0, e1, x) {
  const t = clamp((x - e0) / (e1 - e0), 0, 1);
  return t * t * (3 - 2 * t);
}
function hash(x, y) {
  let px = fract(x * 123.34);
  let py = fract(y * 456.21);
  const d = px * (px + 45.32) + py * (py + 45.32);
  px += d;
  py += d;
  return fract(px * py);
}
function noise(x, y) {
  const ix = Math.floor(x),
    iy = Math.floor(y);
  const fx = x - ix,
    fy = y - iy;
  const ux = fx * fx * (3 - 2 * fx);
  const uy = fy * fy * (3 - 2 * fy);
  const a = hash(ix, iy);
  const b = hash(ix + 1, iy);
  const c = hash(ix, iy + 1);
  const d = hash(ix + 1, iy + 1);
  return mix(mix(a, b, ux), mix(c, d, ux), uy);
}
function fbm(x, y) {
  let v = 0,
    a = 0.5,
    px = x,
    py = y;
  for (let i = 0; i < 4; i++) {
    v += a * noise(px, py);
    px = 1.6 * px + 1.7; // 0.8 * p * 2.0 + (1.7, 9.2)
    py = 1.6 * py + 9.2;
    a *= 0.5;
  }
  return v;
}
function warpedFbm(x, y) {
  // t = 0 → the time terms drop out.
  const qx = fbm(x, y);
  const qy = fbm(x + 5.2, y + 1.3);
  const rx = fbm(x + 4 * qx + 1.7, y + 4 * qy + 9.2);
  const ry = fbm(x + 4 * qx + 8.3, y + 4 * qy + 2.8);
  return fbm(x + 4 * rx, y + 4 * ry);
}
function sceneColorLight(ux, uy) {
  const aspect = W / H;
  const px = (ux - 0.5) * aspect;
  const py = uy - 0.5;
  const n = warpedFbm(px * 1.6, py * 1.6);

  const canvasWhite = [0.988, 0.984, 0.976];
  const hazeIvory = [0.963, 0.941, 0.902];
  const warmSand = [0.929, 0.882, 0.812];
  const horizonTaupe = [0.855, 0.769, 0.671];
  const emberCore = [0.98, 0.314, 0.059];
  const sunlitWisp = [1.0, 0.976, 0.918];
  const cloudShade = [0.792, 0.616, 0.537];

  let color = mix3(canvasWhite, hazeIvory, smoothstep(0.05, 0.6, uy));
  color = mix3(color, warmSand, smoothstep(0.45, 0.92, uy));
  color = mix3(color, horizonTaupe, smoothstep(0.68, 1.02, uy) * 0.75);
  color = mix3(color, emberCore, smoothstep(0.9, 1.14, uy) * 0.22);

  const cloud = smoothstep(0.35, 0.75, n);
  const band = smoothstep(0.15, 0.55, uy) * smoothstep(0.95, 0.45, uy);
  const glow = cloud * band;

  color = mix3(color, sunlitWisp, glow * 0.5);
  color = mix3(color, sunlitWisp, Math.pow(glow, 3) * 0.4);

  const wisp = smoothstep(0.45, 0.15, n) * smoothstep(0.85, 0.05, uy);
  color = mix3(color, cloudShade, wisp * 0.45);
  return color;
}
function sceneColorDark(ux, uy) {
  const aspect = W / H;
  const px = (ux - 0.5) * aspect;
  const py = uy - 0.5;
  const n = warpedFbm(px * 1.6, py * 1.6);

  const nearBlack = [0.09, 0.082, 0.072];
  const warmBrown = [0.2, 0.17, 0.14];
  const dustyRose = [0.55, 0.38, 0.36];
  const ember = [0.92, 0.55, 0.32];
  const hot = [1.0, 0.78, 0.55];

  let color = mix3(nearBlack, warmBrown, smoothstep(0.0, 0.55, uy));
  color = mix3(color, dustyRose, smoothstep(0.35, 0.85, uy) * 0.55);

  const cloud = smoothstep(0.35, 0.75, n);
  const band = smoothstep(0.15, 0.55, uy) * smoothstep(0.95, 0.45, uy);
  const glow = cloud * band;

  color = mix3(color, ember, glow * 0.85);
  color = mix3(color, hot, Math.pow(glow, 3) * 0.65);

  const wisp = smoothstep(0.45, 0.15, n) * smoothstep(0.55, 0.0, uy);
  color = mix3(
    color,
    [nearBlack[0] * 0.7, nearBlack[1] * 0.7, nearBlack[2] * 0.7],
    wisp * 0.35,
  );
  return color;
}

/* ── Render the cloudscape to a raw RGB buffer ────────────────────────── */
const buf = Buffer.alloc(W * H * 3);
for (let py = 0; py < H; py++) {
  for (let px = 0; px < W; px++) {
    const ux = (px + 0.5) / W;
    const uy = (py + 0.5) / H; // top-origin; matches the shader's flipped uv
    let color = sceneColorDark(ux, uy);

    // Vignette (same as the .frag — dark scene darkens edges more).
    const vx = (ux - 0.5) * (W / H);
    const vy = uy - 0.5;
    const vignette = smoothstep(1.0, 0.35, Math.hypot(vx, vy));
    const v = mix(0.82, 1.0, vignette);
    // Grain (dark scene, ±0.02), deterministic at t = 0.
    const grain = (hash(px + 0.5, H - py - 0.5) - 0.5) * 0.02;

    const i = (py * W + px) * 3;
    buf[i] = clamp(color[0] * v + grain, 0, 1) * 255;
    buf[i + 1] = clamp(color[1] * v + grain, 0, 1) * 255;
    buf[i + 2] = clamp(color[2] * v + grain, 0, 1) * 255;
  }
}

/* ── Foreground: veil + brand lockup + headline (transparent overlay) ─── */
// The brand lockup uses the real app logo (public/favicon.<hash>.svg): the
// orange gradient tile with the white paraglider.
const LOGO = 64; // displayed size in px
const LOGO_X = 72;
const LOGO_Y = 68;
const LOGO_R = 12; // corner radius (matches BrandMark's rounded tile)
const publicDir = new URL("../public/", import.meta.url);
const faviconName = readdirSync(publicDir).find((name) => /^favicon(?:\.[0-9a-f]+)?\.svg$/.test(name));
if (!faviconName) throw new Error("missing public/favicon.svg");
const faviconRaw = readFileSync(new URL(faviconName, publicDir), "utf8");
const faviconInner = faviconRaw
  .replace(/^[\s\S]*?<svg[^>]*>/, "") // drop the outer <svg ...> open tag
  .replace(/<\/svg>\s*$/, ""); // drop the outer </svg> close tag
const logo = `<defs><clipPath id="logoClip"><rect x="${LOGO_X}" y="${LOGO_Y}" width="${LOGO}" height="${LOGO}" rx="${LOGO_R}"/></clipPath></defs>
  <g clip-path="url(#logoClip)"><svg x="${LOGO_X}" y="${LOGO_Y}" width="${LOGO}" height="${LOGO}" viewBox="0 0 1024 1024">${faviconInner}</svg></g>`;
const sans = "Manrope";
// Dark-theme text tokens (src/styles/brand.css).
const FG = "#fcfbf9";
const MUTED = "#b8b2a4";
const IDLE = "#9c9890";
// Copy is the English landing hero (src/data/landing-en.ts); the headline
// follows .hero-copy h1: semibold, -0.04em, second line in the idle tone.
const HEAD = 68;
const headline = `font-family="${sans}" font-size="${HEAD}" font-weight="600" letter-spacing="${-0.04 * HEAD}"`;
const lede = `font-family="${sans}" font-size="25" font-weight="400" fill="${MUTED}"`;

const overlay = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}">
  <defs>
    <!-- Dark scrim, strongest top-left (behind the lockup + headline), fading to
         clear lower-right so the ember cloudscape glows through. -->
    <linearGradient id="scrim" x1="0" y1="0" x2="1" y2="0.62">
      <stop offset="0" stop-color="#100f0e" stop-opacity="0.82"/>
      <stop offset="0.5" stop-color="#100f0e" stop-opacity="0.5"/>
      <stop offset="1" stop-color="#100f0e" stop-opacity="0"/>
    </linearGradient>
  </defs>
  <rect width="${W}" height="${H}" fill="url(#scrim)"/>

  ${logo}
  <text x="152" y="116" font-family="${sans}" font-size="34" font-weight="600" letter-spacing="-0.3" fill="${FG}">Control Center</text>

  <text x="70" y="318" ${headline} fill="${FG}">Many moving parts.</text>
  <text x="70" y="392" ${headline} fill="${IDLE}">One Control Center.</text>

  <text x="72" y="452" ${lede}>A home for your code, agents, reviews and everything</text>
  <text x="72" y="487" ${lede}>else that makes a developer day.</text>

  <text x="72" y="566" font-family="${sans}" font-size="20" font-weight="400" fill="${IDLE}">macOS, Windows, Linux. Also on web and phone.</text>
</svg>`;

// The landing hero's paraglider (public/alpine/hero-pilot.<hash>.webp), trimmed
// to its silhouette and set over the scrim so the veil does not dim it.
const PILOT_W = 500;
const PILOT_X = 676;
const PILOT_Y = 96;
const alpineDir = new URL("alpine/", publicDir);
const pilotName = readdirSync(alpineDir).find((name) => /^hero-pilot\.[0-9a-f]+\.webp$/.test(name));
if (!pilotName) throw new Error("missing public/alpine/hero-pilot.<hash>.webp");
const pilot = await sharpFn(fileURLToPath(new URL(pilotName, alpineDir)))
  .trim()
  .resize({ width: PILOT_W })
  .png()
  .toBuffer();

await sharpFn(buf, { raw: { width: W, height: H, channels: 3 } })
  .composite([
    { input: Buffer.from(overlay) },
    { input: pilot, left: PILOT_X, top: PILOT_Y },
  ])
  // Indexed-palette PNG with dithering. The card is a smooth ember gradient
  // plus crisp high-contrast text — it quantizes to 256 colors cleanly and
  // drops from ~800 KB to ~200 KB. Social cards don't need 24-bit color and
  // a lighter card means faster unfurls. compression/effort maxed for size.
  .png({
    palette: true,
    quality: 90,
    colours: 256,
    dither: 1,
    effort: 10,
    compressionLevel: 9,
  })
  .toFile("public/og.png");

console.log(
  "[gen-og] wrote public/og.png (1200x630) — shader cloudscape background",
);
