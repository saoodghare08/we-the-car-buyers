import fs from "node:fs";
import path from "node:path";
import { execSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const ROOT_DIR = path.resolve(__dirname, "..");
const OUT_DIR = path.join(ROOT_DIR, "deploy-cpanel");

const FILES_AND_DIRS_TO_COPY = [
  ".next",
  "public",
  "src",
  "server",
  "database",
  "scripts",
  "server.js",
  "next.config.mjs",
  "jsconfig.json",
  "package.json",
  "package-lock.json",
  ".env.example",
  "CPANEL_DEPLOYMENT.md",
];

function shouldSkipPath(srcPath) {
  const normalized = srcPath.replaceAll("\\", "/");
  // Exclude local Next.js build/dev caches to save cPanel inode quota and never leak local cache
  if (
    normalized.includes("/.next/cache") ||
    normalized.includes("/.next/dev") ||
    normalized.includes("/database/wp-imports") ||
    normalized.endsWith("/extractWordpressSqlFiles.js")
  ) {
    return true;
  }
  return false;
}

function copyRecursive(src, dest) {
  if (shouldSkipPath(src)) return;
  if (!fs.existsSync(src)) return;

  const stat = fs.statSync(src);
  if (stat.isDirectory()) {
    fs.mkdirSync(dest, { recursive: true });
    for (const entry of fs.readdirSync(src)) {
      copyRecursive(path.join(src, entry), path.join(dest, entry));
    }
  } else {
    fs.mkdirSync(path.dirname(dest), { recursive: true });
    fs.copyFileSync(src, dest);
  }
}

function countFilesAndBytes(dir) {
  let files = 0;
  let bytes = 0;
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      const sub = countFilesAndBytes(full);
      files += sub.files;
      bytes += sub.bytes;
    } else {
      files += 1;
      bytes += fs.statSync(full).size;
    }
  }
  return { files, bytes };
}

function main() {
  const skipBuild = process.argv.includes("--skip-build");

  if (!skipBuild) {
    console.log("1/3 Running production `next build` locally...");
    execSync("npx next build", {
      cwd: ROOT_DIR,
      stdio: "inherit",
    });
  }

  console.log("2/3 Assembling clean `deploy-cpanel/` directory...");
  if (fs.existsSync(OUT_DIR)) {
    fs.rmSync(OUT_DIR, { recursive: true, force: true });
  }
  fs.mkdirSync(OUT_DIR, { recursive: true });

  for (const rel of FILES_AND_DIRS_TO_COPY) {
    copyRecursive(path.join(ROOT_DIR, rel), path.join(OUT_DIR, rel));
  }

  const { files, bytes } = countFilesAndBytes(OUT_DIR);
  const sizeMb = (bytes / (1024 * 1024)).toFixed(2);

  console.log("3/3 cPanel deployment bundle ready!");
  console.log(`    Output folder : ${OUT_DIR}`);
  console.log(`    Total files   : ${files} (zero node_modules, zero .next/cache)`);
  console.log(`    Bundle size   : ${sizeMb} MB`);
  console.log(
    "    Next step     : Zip the contents of `deploy-cpanel/` (including `.next`) and extract into `/home/<cpanel_user>/we-the-car-buyers` on cPanel. See CPANEL_DEPLOYMENT.md."
  );
}

main();

