import { readFile, writeFile } from "node:fs/promises";

// The adapter adds a SESSION KV binding to the Worker it builds, for a
// namespace this site does not have and never reads (it holds no sessions).
// Deploying it as is would provision one, so strip it from the emitted Build
// Output config before `cf deploy --prebuilt` reads it.
const CONFIG = ".cloudflare/output/v1/workers/default/worker.config.json";

let raw;
try {
  raw = await readFile(CONFIG, "utf8");
} catch {
  throw new Error(`[fix-worker-config] ${CONFIG} not found: did \`astro build\` run?`);
}

const config = JSON.parse(raw);
const removed = config.env?.SESSION ? 1 : 0;
if (removed) {
  delete config.env.SESSION;
}

await writeFile(CONFIG, JSON.stringify(config), "utf8");
console.log(`[fix-worker-config] ${CONFIG}: SESSION KV binding(s) cleared: ${removed} items.`);
