import fs from "fs";
import os from "os";
import path from "path";
import crypto from "crypto";
import { spawnSync } from "child_process";

const FETCH_SCRIPT = `
fetch(process.argv[1]).then(async (r) => {
  if (!r.ok) { console.error("HTTP " + r.status); process.exit(2); }
  process.stdout.write(Buffer.from(await r.arrayBuffer()));
}).catch((e) => { console.error(e.message); process.exit(1); });
`;

let root = null;
const fetched = new Map();

export function isURL(s) {
  return /^https?:\/\//i.test(s || "");
}

function norm(url) {
  const u = new URL(url);
  u.hash = "";
  return u.href;
}

function urlId(url) {
  return crypto.createHash("sha1").update(norm(url)).digest("hex").slice(0, 8);
}

function baseName(url) {
  const b = path.basename(new URL(url).pathname, ".zen");
  return b.replace(/[^A-Za-z0-9_]/g, "_") || "remote";
}

export function remoteModuleName(url) {
  return `${baseName(url)}_${urlId(url)}`;
}

function remoteRoot() {
  if (!root) {
    root = fs.mkdtempSync(path.join(os.tmpdir(), "zen-remote-"));
    process.on("exit", () => {
      try {
        fs.rmSync(root, { recursive: true, force: true });
      } catch {}
    });
    process.on("SIGINT", () => process.exit(130));
  }
  return root;
}

// downloads url, returns local .zen path (<tmp>/<id>/<base>.zen)
export function fetchRemoteSync(url) {
  url = norm(url);
  if (fetched.has(url)) return fetched.get(url);

  const res = spawnSync(process.execPath, ["-e", FETCH_SCRIPT, url], {
    encoding: "utf8",
    maxBuffer: 32 * 1024 * 1024,
    timeout: 30000,
  });
  if (res.error) throw res.error;
  if (res.status !== 0) {
    throw new Error((res.stderr || "").trim() || "fetch failed");
  }

  const dir = path.join(remoteRoot(), urlId(url));
  fs.mkdirSync(dir, { recursive: true });
  const out = path.join(dir, `${baseName(url)}.zen`);
  fs.writeFileSync(out, res.stdout);

  fetched.set(url, out);
  return out;
}
