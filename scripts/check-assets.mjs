import { readFileSync, existsSync } from "node:fs";
import { resolve } from "node:path";

const manifestPath = resolve(process.cwd(), "assets/lottie/manifest.json");
const manifest = JSON.parse(readFileSync(manifestPath, "utf8"));

const missing = [];

for (const orb of manifest.orbs) {
  for (const [state, path] of Object.entries(orb.states)) {
    const absolute = resolve(process.cwd(), "assets/lottie", path);
    if (!existsSync(absolute)) {
      missing.push(`${orb.id} :: ${state} -> ${path}`);
    }
  }
}

if (missing.length > 0) {
  console.error("Missing asset files:\n");
  for (const line of missing) {
    console.error(`- ${line}`);
  }
  process.exit(1);
}

console.log("Asset manifest validation passed.");
