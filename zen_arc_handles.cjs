const fs = require("fs");
const path = require("path");
const MARK = "/* zen-arc-handles */";

function walk(d, out = []) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    if (e.name === "node_modules" || e.name.startsWith(".")) continue;
    const p = path.join(d, e.name);
    e.isDirectory() ? walk(p, out) : out.push(p);
  }
  return out;
}
const all = walk(path.join(__dirname, "src"));
function find(name, sig) {
  const c = all.filter(
    (f) => path.basename(f) === name && fs.readFileSync(f, "utf8").includes(sig),
  );
  if (c.length !== 1) { console.error(name + ": " + c.length + " candidates"); process.exit(1); }
  return c[0];
}

// whitespace-tolerant literal anchor
function loose(s) {
  let r = s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  r = r.replace(/\s+/g, "\\s*");
  r = r.replace(/\\\(/g, "\\(\\s*").replace(/\\\)/g, "\\s*\\)");
  r = r.replace(/\\\{/g, "\\{\\s*").replace(/\\\}/g, "\\s*\\}");
  r = r.replace(/,/g, ",\\s*").replace(/;/g, ";\\s*");
  return new RegExp(r);
}
const L = (...a) => a.join("\n");

const files = {};
for (const [k, name, sig] of [
  ["helper", "helper.js", "class IRBuilder"],
  ["func", "function.js", "class HandleFunction"],
  ["variable", "variable.js", "class Variable"],
  ["struct", "struct.js", "class Struct"],
  ["expr", "expression.js", "class Expression"],
]) {
  const p = find(name, sig);
  const s = fs.readFileSync(p, "utf8");
  const skip = s.includes(MARK);
  files[k] = { p, s, skip };
}

// zen_retain / zen_release must tolerate NULL (null handle slots get released)
try {
  const arcPath = all.find((f) => path.basename(f) === "zenArc.c");
  const arc = fs.readFileSync(arcPath, "utf8");
  for (const fn of ["zen_retain", "zen_release"]) {
    const m = arc.match(new RegExp("void\\s+" + fn + "\\s*\\([^)]*\\)\\s*\\{([\\s\\S]{0,160})"));
    if (!m || !/(!\s*\w+|==\s*NULL|NULL\s*==)/.test(m[1]))
      console.warn("WARNING: " + fn + " in zenArc.c has no NULL guard; add `if (!p) return;`");
  }
} catch (e) { console.warn("could not check zenArc.c"); }

const edits = [
// ---------- helper.js ----------
{ f: "helper", label: "helpers",
  re: loose("freeTempStringArgs(argExprs, local) {"),
  rep: L(
'isArcHandle(type) {',
'    if (!type || type === "Ptr" || !this.hasStruct(type)) return false;',
'    const s = this.getStruct(type);',
'    return !!(s && s.isBuiltin && s.isOpaque);',
'  }',
'',
'  retainPtr(v) {',
'    this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");',
'    this.emit(`call void @zen_retain(ptr ${v})`);',
'  }',
'',
'  releasePtr(v) {',
'    this.declareOneTime("zen_release", "declare void @zen_release(ptr)");',
'    this.emit(`call void @zen_release(ptr ${v})`);',
'  }',
'',
'  emitHandleReturnReleases(expr, value) {',
'    const depth = this.fnDepthStack[this.fnDepthStack.length - 1] ?? 0;',
'    let skipSlot = null;',
'    if (expr && this.isArcHandle(expr.type) && !expr.isTemp) {',
'      if (expr.isVarRef && !expr.fromParam && this.isOwnedString(expr.addr)) {',
'        skipSlot = expr.addr; // returning an owned local: its reference moves out',
'      } else {',
'        this.retainPtr(value); // param/global/field/element: caller gets its own',
'      }',
'    }',
'    this.releaseOwned(depth, skipSlot);',
'  }',
'',
'  freeTempStringArgs(argExprs, local) {') },

{ f: "helper", label: "builtin method handle result is +1",
  re: loose("isVarRef: false, isStruct }"),
  rep: L('isVarRef: false,','      isStruct,','      isTemp: isStruct && this.isArcHandle(method.returnType)','    }') },

{ f: "helper", label: "storeResult releases old",
  re: loose("local.push(`store ptr ${temp}, ptr ${obj.ptr}`);"),
  rep: L(
'if (obj && obj.type === structName && this.isArcHandle(structName)) {',
'        const oldH = this.newTemp();',
'        local.push(`${oldH} = load ptr, ptr ${obj.ptr}`);',
'        local.push(`store ptr ${temp}, ptr ${obj.ptr}`);',
'        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");',
'        local.push(`call void @zen_release(ptr ${oldH})`);',
'      } else {',
'        local.push(`store ptr ${temp}, ptr ${obj.ptr}`);',
'      }') },

{ f: "helper", label: "push: flush arg",
  re: loose("let p = arg.ptr;"),
  rep: L('this.emitExpr(arg);','            let p = arg.ptr;') },

{ f: "helper", label: "push: retain handle",
  re: loose("this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`);"),
  rep: L(
'if (this.isArcHandle(arg.type) && !arg.isTemp) {',
'              const hv = this.newTemp();',
'              this.emit(`${hv} = load ptr, ptr ${p}`);',
'              this.retainPtr(hv);',
'            }',
'            this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`);') },

{ f: "helper", label: "struct literal handle field",
  re: loose('if (!isListField && field.type !== "Ptr" && this.hasStruct(field.type)) {'),
  rep: L(
'if (!isListField && field.type !== "Ptr" && this.hasStruct(field.type)) {',
'        if (this.isArcHandle(field.type)) {',
'          let hv = expr.ptr;',
'          if (expr.needsLoad) {',
'            hv = this.newTemp();',
'            this.emit(`${hv} = load ptr, ptr ${expr.ptr}`);',
'          }',
'          if (!expr.isTemp) this.retainPtr(hv);',
'          this.emit(`store ptr ${hv}, ptr ${fieldPtr}`);',
'          continue;',
'        }') },

// ---------- function.js ----------
{ f: "func", label: "handle param retain + own",
  re: loose("local.push(`store ptr ${p.ptr}, ptr ${localPtr}`);"),
  rep: L(
'local.push(`store ptr ${p.ptr}, ptr ${localPtr}`);',
'          if (this.IRB.isArcHandle(p.type)) {',
'            this.IRB.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");',
'            local.push(`call void @zen_retain(ptr ${p.ptr})`);',
'            this.IRB.ownString(localPtr);',
'          }') },

{ f: "func", label: "return struct literal handle",
  re: loose("value = t; } this.IRB.emit(`ret ptr ${value}`); return; } let listGeneric"),
  rep: L('value = t;','      }','','      this.IRB.emitReturnReleases(null);','      this.IRB.emit(`ret ptr ${value}`);','      return;','    }','','    let listGeneric') },

{ f: "func", label: "return handle value",
  re: loose("this.IRB.emit(`ret ptr ${value}`); return; } this.IRB.emitReturnReleases(expr);"),
  rep: L('this.IRB.emitHandleReturnReleases(expr, value);','      this.IRB.emit(`ret ptr ${value}`);','      return;','    }','','    this.IRB.emitReturnReleases(expr);') },

// ---------- variable.js ----------
{ f: "variable", label: "srcNeedsLoad decl",
  re: loose("let srcIsTemp = false;"),
  rep: L('let srcIsTemp = false;','      let srcNeedsLoad = true;') },
{ f: "variable", label: "srcNeedsLoad set",
  re: loose("srcIsTemp = !!rhs.isTemp;"),
  rep: L('srcIsTemp = !!rhs.isTemp;','        srcNeedsLoad = !!rhs.needsLoad;') },
{ f: "variable", label: "srcNeedsLoad use",
  re: loose("if (orgData.needsLoad) {"),
  rep: "if (srcNeedsLoad) {" },
{ f: "variable", label: "handle assign",
  re: loose("this.IRB.emit(`store ptr ${t}, ptr ${orgData.ptr}`);"),
  rep: L(
'if (this.IRB.isArcHandle(orgData.type)) {',
'          if (!srcIsTemp) this.IRB.retainPtr(t);',
'          const oldH = this.IRB.newTemp();',
'          this.IRB.emit(`${oldH} = load ptr, ptr ${orgData.ptr}`);',
'          this.IRB.emit(`store ptr ${t}, ptr ${orgData.ptr}`);',
'          this.IRB.releasePtr(oldH);',
'        } else {',
'          this.IRB.emit(`store ptr ${t}, ptr ${orgData.ptr}`);',
'        }') },
{ f: "variable", label: "list element assign",
  re: loose("this.IRB.emit(`store ptr ${valExpr.ptr}, ptr ${expr.raw}`);"),
  rep: L(
'{',
'            let hv = valExpr.ptr;',
'            if (valExpr.needsLoad) {',
'              hv = this.IRB.newTemp();',
'              this.IRB.emit(`${hv} = load ptr, ptr ${valExpr.ptr}`);',
'            }',
'            if (this.IRB.isArcHandle(valExpr.type) && !valExpr.isTemp) this.IRB.retainPtr(hv);',
'            this.IRB.emit(`store ptr ${hv}, ptr ${expr.raw}`);',
'          }') },
{ f: "variable", label: "callVariable method handle",
  re: loose("if (structInfo.isBuiltin && structInfo.isOpaque) { this.IRB.emit(`store ptr ${valExpr.ptr}, ptr ${ptr}`); } else {"),
  rep: L(
'if (structInfo.isBuiltin && structInfo.isOpaque) {',
'          let hv = valExpr.ptr;',
'          if (valExpr.needsLoad) {',
'            hv = this.IRB.newTemp();',
'            this.IRB.emit(`${hv} = load ptr, ptr ${valExpr.ptr}`);',
'          }',
'          const arcV = this.IRB.isArcHandle(valExpr.type);',
'          if (arcV && !valExpr.isTemp) this.IRB.retainPtr(hv);',
'          let oldV = null;',
'          if (arcV && !isVarDecl) {',
'            oldV = this.IRB.newTemp();',
'            this.IRB.emit(`${oldV} = load ptr, ptr ${ptr}`);',
'          }',
'          this.IRB.emit(`store ptr ${hv}, ptr ${ptr}`);',
'          if (oldV) this.IRB.releasePtr(oldV);',
'          else if (arcV && isVarDecl && !globalScope) this.IRB.ownString(ptr);',
'        } else {') },
{ f: "variable", label: "callVariable decl handle own",
  re: loose("this.IRB.emit(`store ptr ${val.ptr}, ptr ${tmp}`);"),
  rep: L(
'this.IRB.emit(`store ptr ${val.ptr}, ptr ${tmp}`);',
'            if (this.IRB.isArcHandle(val.type) && !globalScope) this.IRB.ownString(tmp);') },
{ f: "variable", label: "callVariable assign handle",
  re: loose("// Assignment reuse existing storage this.IRB.emit(`store ptr ${val.ptr}, ptr ${ptr}`);"),
  rep: L(
'// Assignment reuse existing storage',
'            if (this.IRB.isArcHandle(val.type)) {',
'              const oldH = this.IRB.newTemp();',
'              this.IRB.emit(`${oldH} = load ptr, ptr ${ptr}`);',
'              this.IRB.emit(`store ptr ${val.ptr}, ptr ${ptr}`);',
'              this.IRB.releasePtr(oldH);',
'            } else {',
'              this.IRB.emit(`store ptr ${val.ptr}, ptr ${ptr}`);',
'            }') },

// ---------- struct.js ----------
{ f: "struct", label: "Map literal own",
  re: loose("ptr = result.ptr;"),
  rep: L('ptr = result.ptr;','        if (!globalScope) this.IRB.ownString(ptr);') },
{ f: "struct", label: "null handle own",
  re: loose("} else if (value === null) { ptr = this.IRB.allocStructStorage(structInfo, structName, globalScope); this.IRB.applyFieldInitializers(ptr, structName, structInfo);"),
  rep: L(
'} else if (value === null) {',
'      ptr = this.IRB.allocStructStorage(structInfo, structName, globalScope);',
'      this.IRB.applyFieldInitializers(ptr, structName, structInfo);',
'      if (isOpaque && structName !== "Ptr" && !globalScope) this.IRB.ownString(ptr);') },
{ f: "struct", label: "field assign retain",
  re: loose("this.IRB.emit(`store ptr ${ptrValue}, ptr ${finalPtr}`); } else {"),
  rep: L(
'if (this.IRB.isArcHandle(structInfo.layout[fieldIndex].type) && !value.isTemp) {',
'        this.IRB.retainPtr(ptrValue);',
'      }',
'      this.IRB.emit(`store ptr ${ptrValue}, ptr ${finalPtr}`);',
'    } else {') },

// ---------- expression.js ----------
{ f: "expr", label: "list literal handle retain",
  re: loose("this.IRB.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`"),
  rep: L(
'if (this.IRB.isArcHandle(expr.type) && !expr.isTemp) {',
'                const hv = this.IRB.newTemp();',
'                this.IRB.emit(`${hv} = load ptr, ptr ${p}`);',
'                this.IRB.retainPtr(hv);',
'              }',
'              this.IRB.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`') },
{ f: "expr", label: "user method handle result is +1",
  re: loose('llvmType: "ptr", isStruct: true, isVarRef: false, local, global: [],'),
  rep: L('llvmType: "ptr",','                isStruct: true,','                isVarRef: false,','                isTemp: true,','                local,','                global: [],') },
];

let fail = false;
for (const e of edits) {
  const f = files[e.f]; if (f.skip) continue;
  const n = (f.s.match(new RegExp(e.re.source, "g")) || []).length;
  if (n !== 1) { console.error("FAIL " + e.f + ": " + e.label + " (" + n + " matches)"); fail = true; continue; }
  f.s = f.s.replace(e.re, () => e.rep);
}
if (fail) { console.error("nothing written"); process.exit(1); }
for (const k of Object.keys(files)) {
  if (!files[k].skip) fs.writeFileSync(files[k].p, MARK + "\n" + files[k].s);
  console.log("ok " + files[k].p);
}
