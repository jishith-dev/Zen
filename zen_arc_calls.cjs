const fs = require("fs");
const path = require("path");
function walk(d, out = []) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    if (e.name === "node_modules" || e.name.startsWith(".")) continue;
    const p = path.join(d, e.name);
    e.isDirectory() ? walk(p, out) : out.push(p);
  }
  return out;
}
const c = walk(path.join(__dirname, "src")).filter(
  (f) => path.basename(f) === "call.js" && fs.readFileSync(f, "utf8").includes("export class Call"),
);
if (c.length !== 1) { console.error("call.js candidates: " + c.length); process.exit(1); }
let s = fs.readFileSync(c[0], "utf8");
const a = "return this.handleBuiltInCall(node, globalScope);";
if (s.split(a).length !== 2) { console.error("anchor matches: " + (s.split(a).length - 1)); process.exit(1); }
if (s.includes("zen-arc-builtin-calls")) { console.error("already applied"); process.exit(1); }
s = s.replace(a, () =>
  [
    "/* zen-arc-builtin-calls */",
    "const bres = this.handleBuiltInCall(node, globalScope);",
    "      if (bres && bres.isStruct && this.IRB.isArcHandle(bres.type)) bres.isTemp = true;",
    "      return bres;",
  ].join("\n"),
);
fs.writeFileSync(c[0], s);
console.log("ok " + c[0]);
