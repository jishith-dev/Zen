import {
  LLVM_TYPES_MAP,
  ZEN_TYPES_MAP,
  STD_FUNCTIONS_SCHEMA,
  GLOBAL_EXTERNAL,
  COMPOUND_OPERATORS,
  BUILTIN_STRUCT_METHODS,
  BUILTIN_STRUCT_PROPS,
  TYPE_MAP,
  BUILTIN_STRUCT_ABI,
  hints,
  NAMESPACE_REG,
  HOST_ARCH_BITS,
} from "../../config/config.js";

import { InferType } from "../infer/infer.js";
import fs from "fs";
import path from "path";
import os from "os";
import { execSync } from "child_process";

const AST_KINDS = new Set([
  "variable",
  "CALL",
  "ARRAY",
  "ARRAY_ACCESS",
  "MEMBER_ACCESS",
  "BINARY_EXPRESSION",
  "UNARY_EXPRESSION",
  "TERNARY",
  "STRUCT_LITERAL",
]);

export class IRBuilder {

  static tmpDir = null;

  getTmpDir() {
    if (!IRBuilder.tmpDir) {
      IRBuilder.tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), "zen-"));
      process.on("exit", () =>
        fs.rmSync(IRBuilder.tmpDir, { recursive: true, force: true }),
      );
    }
    return IRBuilder.tmpDir;
  }

  constructor(moduleName) {
    this.globals = [];
    this.locals = [];
    this.functionBuff = [];
    this.meta = [];
    this.allocaBuff = [];

    this.isPkg = false; // flag for module analyser to do diagnostic module name only pkg name not with .zen suffix

    this.currentFunction = null;
    this.functions = new Map();
    this.anonymFunctions = new Map();
    this.currentThreadFunction = null;
    this.anonymCurrentFunction = null;

    this.moduleName = moduleName;

    this.returnCount = 0;
    this.returnTypes = [];

    this.reactiveMap = new Map();
    this.dependents = new Map();

    this.errors = [];
    this.hadError = false;

    this.sourceName = path
      .basename(this.moduleName, ".zen")
      .replace(/[^A-Za-z0-9_]/g, "_");

    this.threadTrampolines = new Set();
    this.threadCtxCounter = 0;

    this.runtimeStack = [];

    this.JsonParseMap = new Map();

    this.cachedStrings = new Map();

    this.currentStruct = null;
    this.usedStdFunctions = new Set();
    this.usedNameSpaces = new Set();
    this.structInitializers = new Map();
    this.exportNames = new Set();
    this.source = "";

    const hostBits = HOST_ARCH_BITS[process.arch];

    if (!hostBits) {
      this.emitError(
        "platform error",
        `Unsupported host architecture: ${process.arch}`,
      );
    }

    this.target = {
      arch: process.arch,
      platform: process.platform,
      bits: hostBits,
      ptrSize: hostBits / 8,
    };

    this.loopStack = [];
    this.loopBlockTerminated = false;
    this.loopIterationSkipped = false;

    this.ownedStack = []; // per scope: stack slots of string locals it owns
    this.fnDepthStack = []; // scope depth where each function's body starts

    this.diagnosticMode = false;
    this.DEBUG_IR = false; // debug mode
    this.exported = false; // exported module flag
    this.haveExport = false;
    this.stdlibMode = false; // stdlib mode toggler

    this.formatMap = this.formatMap || new Map(); // format for screen()

    this.tempCount = 0; // main counter
    this.funcTempCounter = 0;
    this.globalTempCount = 0; // global counter
    this.labelCount = 0;
    this.strCount = 0;
    this.anonymFunctionCounter = 0;

    this.builtins = new Map();
    this.symbolTable = [new Map()];
    this.structTable = new Map();
    this.usedStdlib = new Map();
    this.enums = new Map();
    this.functionParamTable = new Map();
  }

  reset(moduleName) {
    this.formatMap = new Map();
    this.tempCount = 0;
    this.funcTempCounter = 0;
    this.globalTempCount = 0;
    this.labelCount = 0;
    this.strCount = 0;
    this.moduleName = moduleName;
    this.returnCount = 0;
    this.returnTypes = [];
    this.haveExport = false;
    this.allocaBuff = [];
  }

  displayFnName(name) {
    if (!name) return name;

    if (name.startsWith("_")) {
      const rest = name.slice(1);
      const i = rest.indexOf("_");
      return i === -1 ? rest : `${rest.slice(0, i)}.${rest.slice(i + 1)}`;
    }

    return name;
  }

  hasPath(from, target, visited = new Set()) {
    if (from === target) {
      return true;
    }

    if (visited.has(from)) {
      return false;
    }

    visited.add(from);

    const deps = this.dependents.get(from) || [];

    for (const dep of deps) {
      if (this.hasPath(dep, target, visited)) {
        return true;
      }
    }

    return false;
  }

  updateReactive(name, visited = new Set()) {
    if (visited.has(name)) return;

    visited.add(name);

    const dependents = this.dependents.get(name) || [];

    for (const d of dependents) {
      const reactive = this.reactiveMap.get(d);
      const ptr = this.getVar(d).ptr;

      const expr = this.expr.handleExpression(reactive.expr);

      this.emitExpr(expr);

      this.emit(`store ${expr.llvmType} ${expr.ptr}, ptr ${ptr}`);

      this.updateReactive(d, visited);
    }
  }

  collectVarRefs(node, refs = new Set()) {
    if (!node || typeof node !== "object") {
      return [...refs];
    }

    if (node.type === "variable") {
      refs.add(node.name);
    }

    for (const value of Object.values(node)) {
      if (Array.isArray(value)) {
        for (const item of value) {
          this.collectVarRefs(item, refs);
        }
      } else if (value && typeof value === "object") {
        this.collectVarRefs(value, refs);
      }
    }

    return [...refs];
  }

  emitExpr(expr) {
    if (!expr || expr.__flushed) return;

    if (expr.local?.length) {
      this.emit(expr.local.join("\n").trim());
      expr.local = [];
    }

    if (expr.global?.length) {
      this.globals.push(expr.global.join("\n").trim());
      expr.global = [];
    }

    expr.__flushed = true;
  }

  enterFunction(name) {
    this.runtimeStack.push(name);
  }

  leaveFunction() {
    this.runtimeStack.pop();
  }

  setCall(expr) {
    this.expr = expr;
    this.infer = new InferType(this, this.expr);
  }

  setFunction(name, data, node) {
    const old = this.functions.get(name);

    if (!old) {
      this.functions.set(name, data);
      return;
    }

    if (old.isExtern) {
      this.emitError(
        "DeclarationError",
        `Cannot redefine extern function '${name}'`,
        node,
      );
    }

    if (old.isDeclaration && !data.isDeclaration) {
      this.functions.set(name, data);
      return;
    }

    const isMethod = data?.isMethod;
    const sep = name.indexOf("_");

    const structName = isMethod ? name.slice(0, sep) : null;
    const displayName = isMethod ? name.slice(sep + 1) : name;

    this.emitError(
      "DeclarationError",
      isMethod
        ? `Method '${displayName}' is already defined in struct '${structName}'`
        : `Function '${displayName}' is already defined`,
      node,
    );
  }

  guardGlobal(name, node) {
    const globalConstantsSet = new Set(Object.keys(GLOBAL_EXTERNAL));

    if (globalConstantsSet.has(name)) {
      this.emitError(
        "DeclarationError",
        `'${name}' is a reserved super global and cannot be redeclared`,
        node,
      );
    }
  }

  registerBuiltins(BUILTIN_MAP, node) {
    for (const [name, info] of Object.entries(BUILTIN_MAP)) {
      // only register used builtins
      if (!this.usedStdFunctions?.has(name)) continue;

      const finalName = info.llvmName || name;

      // guard against duplicate definition
      if (this.functions.has(finalName)) continue;

      this.setFunction(
        finalName,
        {
          name: finalName,
          returnType: info.returnType,
          isBuiltin: true,
        },
        node,
      );
    }
  }

  alignOf(type) {
    if (type === "int") return 4;
    if (type === "double") return 8;
    if (type === "long") return 8;
    if (type === "bool") return 1;
    if (type === "byte") return 1;

    // pointer backed
    if (
      type === "string" ||
      type === "Ptr" ||
      type === "List" ||
      type === "Map"
    ) {
      return this.target.ptrSize;
    }

    const structInfo = this.getStruct(type);

    if (structInfo) {
      if (structInfo.isBuiltin) {
        if (structInfo.align != null) return structInfo.align;
        if (structInfo.isOpaque) return this.target.ptrSize;
      }

      let maxAlign = 1;

      for (const field of structInfo.layout) {
        const a = field.isList ? this.target.ptrSize : this.alignOf(field.type);
        maxAlign = Math.max(maxAlign, a);
      }

      return maxAlign;
    }

    return this.target.ptrSize;
  }

  sizeOf(type) {
    if (type === "int") return 4;
    if (type === "long") return 8;
    if (type === "double") return 8;
    if (type === "bool") return 1;
    if (type === "byte") return 1;

    // pointer backed
    if (
      type === "string" ||
      type === "Ptr" ||
      type === "List" ||
      type === "Map"
    ) {
      return this.target.ptrSize;
    }

    const structInfo = this.getStruct(type);

    if (structInfo) {
      if (structInfo.isBuiltin) {
        if (structInfo?.byteSize != null) return structInfo.byteSize;
        if (structInfo.isOpaque) return this.target.ptrSize;
      }

      let offset = 0;
      let maxAlign = 1;

      for (const field of structInfo.layout) {
        const align = field.isList
          ? this.target.ptrSize
          : this.alignOf(field.type);

        const size = field.isList
          ? this.target.ptrSize
          : this.sizeOf(field.type);

        offset = Math.ceil(offset / align) * align;
        offset += size;

        maxAlign = Math.max(maxAlign, align);
      }

      offset = Math.ceil(offset / maxAlign) * maxAlign;

      return offset;
    }

    return this.target.ptrSize;
  }

  bindLineColumn(node) {
    const targets = [node?.value, node?.expression];

    for (const target of targets) {
      if (target) {
        target.line = node.line;
        target.column = node.column;
      }
    }
  }

  setStruct(name, data, node) {
    if (this.structTable.has(name)) {
      this.emitError(
        "DeclarationError",
        `Struct '${name}' is already defined`,
        node,
      );
    }
    this.structTable.set(name, data);
  }

  resolveMemberChain(node) {
    const chain = [];

    let current = node;

    while (current.type === "MEMBER_ACCESS") {
      chain.unshift(current.field);
      current = current.object;
    }

    return {
      base: current,
      fields: chain,
    };
  }

  getArrayChain(node) {
    const indices = [];

    let current = node;

    while (current.type === "ARRAY_ACCESS") {
      indices.push(current.index);
      current = current.array;
    }

    return {
      b: current,
      indices: indices.reverse(),
    };
  }

  getBaseArray(node) {
    if (node.type === "variable") {
      return node;
    }

    if (node.type === "ARRAY_ACCESS") {
      return this.getBaseArray(node.array);
    }

    return null;
  }

  resolveMemberChainAssign(node) {
    const chain = [];
    let current = node;

    while (current.type === "MEMBER_ACCESS") {
      chain.unshift(current.field);
      current = current.object;
    }

    let base;

    if (current.type === "variable") {
      base = current.name;
    } else if (current.type === "THIS") {
      base = "this";
    } else if (current.type === "ARRAY_ACCESS") {
      base = current;
    } else {
      this.emitError(
        "TypeError",
        `Cannot access member on non-struct type '${current.type}'`,
        node,
      );
    }

    return {
      base,
      fields: chain,
    };
  }

  getFunction(name, node) {
    if (this.functions.has(name)) {
      const fn = this.functions.get(name);

      if (fn.aliasName) {
        return {
          ...fn,
          name: fn.name,
        };
      }

      return fn;
    }

    this.emitError("ReferenceError", `Function '${name}' is not defined`, node);
  }

  getParamFunction(name, node) {
    if (this.functionParamTable.has(name)) {
      return this.functionParamTable.get(name);
    }

    this.emitError(
      "ReferenceError",
      `callback function '${name}' not defined`,
      node,
    );
  }

  typeMatches(expr, expectedType, expectedIsList = false) {
    return expr.type === expectedType && expr.isList === expectedIsList;
  }

  getStruct(name, node) {
    if (this.structTable.has(name)) {
      return this.structTable.get(name);
    }

    this.emitError("ReferenceError", `Struct '${name}' is not defined`, node);
  }

  utf8LenWithNull(str) {
    let bytes = 0;

    for (const ch of str) {
      const code = ch.codePointAt(0);

      if (code <= 0x7f) {
        bytes += 1;
      } else if (code <= 0x7ff) {
        bytes += 2;
      } else if (code <= 0xffff) {
        bytes += 3;
      } else {
        bytes += 4;
      }
    }

    return bytes + 1;
  }

  logSymbolTable() {
    console.log(this.symbolTable);
  }

  getSymbolTable() {
    return this.symbolTable;
  }

  declareOneTime(name, fn) {
    if (this.builtins.has(name)) {
      return;
    }

    this.builtins.set(name, fn);

    this.globals.unshift(fn);
  }

  getListElementLLVM(generic) {
    if (!generic) {
      return "ptr";
    }

    const inner = generic.generic;

    // nested list
    if (inner.type === "List") {
      return "ptr";
    }

    // struct
    if (this.hasStruct(inner.type)) {
      //return `%${inner.type}`;
      return "ptr";
    }

    // primitive
    return this.getLLVMType(inner.type);
  }

  guardStackOp(opName, node) {
    if (this.exported && !this.currentFunction) {
      this.emitError(
        "ExportError",
        `Stack operation '${opName}' is not allowed in exported module`,
        node,
      );
    }
  }

  emit(line) {
    const target = this.getActiveFunction()
      ? this.getActiveFunction().body
      : this.exported
        ? null
        : this.locals;

    // if its exported module should not emit
    if (!target) return;

    // debug flag
    if (this.DEBUG_IR) {
      if (target[target.length - 1] === line) {
        this.emitError("InternalError", `Duplicate IR detected: ${line}`);
      }
    }

    target.push(line);
  }

  getLLVMType(type) {
    // struct ref
    if (this.structTable.has(type)) {
      const s = this.getStruct(type);

      if (s.isBuiltin && s.isOpaque) {
        return "ptr";
      }

      return `%${type}`;
    }

    if (type === "struct") return "ptr";

    if (
      type === "Map" ||
      type === "List" ||
      type === "ptr" ||
      type?.startsWith("List<")
    ) {
      return "ptr";
    }

    if (type === "void") return "void";
    return LLVM_TYPES_MAP[type];
  }

  revertType(type) {
    return ZEN_TYPES_MAP[type];
  }

  getIR() {
    return [
      ...this.meta,
      ...this.globals,
      ...this.functionBuff,
      ...this.locals,
    ].join("\n");
  }

  emitAlloca(reg, type) {
    this.allocaBuff.push(`${reg} = alloca ${type}`);
  }

  newTemp() {
    return `%t${this.getActiveFunction() ? this.funcTempCounter++ : this.tempCount++
      }`;
  }

  newGlobalTemp() {
    return `@t${this.exported ? ".e" : ""}_${this.sourceName}_${this.globalTempCount++}`;
  }

  strTemp() {
    return `@.str${this.exported ? ".e" : ""}${this.stdlibMode ? "_stdlib" : ""}_${this.sourceName}_${this.strCount++}`;
  }

  newLabel(name = "label") {
    return `${name}${this.labelCount++}`;
  }

  formatDouble(value) {
    const num = Number(value);

    // ensure decimal format
    let str = Number.isInteger(num) ? num.toFixed(1) : num.toString();

    // Number.toString()/toFixed() can produce scientific notation
    // (e.g. "1e-9", "1e+21") for very small/large magnitudes.

    if (/e/i.test(str) && !str.includes(".")) {
      str = str.replace(/e/i, ".0e");
    }

    return str;
  }

  createData({
    ptr,
    llvmType,
    type,
    isVarArg,
    isMethod,
    generic,
    isList,
    isStruct,
    length,
    isConstant,
    isGlobal,
    isValue,
    kind,
    postOrPrefix,
    isArray,
    dimensionsData,
    dimensions,
    fromParam,
    needsLoad,
    name,
    fromLoopOf,
    rawStr,
    isReactive,
    isListAccess,
    isRet,
    isCompileConstant,
    value,
  }) {
    return {
      ptr,
      llvmType,
      type,
      generic,
      isList,
      isMethod,
      isStruct,
      length,
      isConstant,
      isGlobal,
      isValue,
      kind,
      postOrPrefix,
      isArray,
      isVarArg,
      dimensionsData,
      dimensions,
      fromParam,
      needsLoad,
      name,
      fromLoopOf,
      rawStr,
      isReactive,
      isListAccess,
      isRet,
      isCompileConstant,
      value,
    };
  }

  initialValue(type) {
    return type === "int" ||
      type === "bool" ||
      type === "long" ||
      type === "byte"
      ? "0"
      : type === "double"
        ? "0.0"
        : type === "string"
          ? "null"
          : "";
  }

  setVar(name, data) {
    const current = this.symbolTable[this.symbolTable.length - 1];

    if (current.has(name)) {
      this.emitError(
        "DeclarationError",
        `Variable '${name}' is already defined`,
      );
    }

    const activeFunction = this.getActiveFunction();

    data.ownerFunction = activeFunction?.name ?? "main";

    current.set(name, data);
  }

  getVar(name, node) {
    for (let i = this.symbolTable.length - 1; i >= 0; i--) {
      if (this.symbolTable[i].has(name)) {
        const sym = this.symbolTable[i].get(name);

        // Inline functions cannot capture variables
        // from an enclosing function.

        // avoid global namespace
        if (sym?.type !== "namespace") {
          if (
            this.anonymCurrentFunction?.name &&
            sym?.ownerFunction &&
            sym.ownerFunction !== this.anonymCurrentFunction.name
          ) {
            this.emitError(
              "SemanticError",
              `inline function '${this.anonymCurrentFunction.name}' cannot capture outer variable '${name}'`,
              node,
            );
          }

          // Thread functions cannot capture outer variables.
          if (
            this.currentThreadFunction?.name &&
            sym?.ownerFunction &&
            sym.ownerFunction !== this.currentThreadFunction.name
          ) {
            this.emitError(
              "SemanticError",
              `thread function '${this.currentThreadFunction.name}' cannot capture outer variable '${name}'`,
              node,
            );
          }
        }
        return sym;
      }
    }

    // Function parameter?
    const paramFn = this.functionParamTable.get(name);
    if (paramFn) {
      return {
        ...paramFn,
        isFunction: true,
        needsLoad: false,
      };
    }

    // Anonymous Function?
    const afn = this.anonymFunctions.get(name);

    if (afn) {
      const ptr = afn.isInline
        ? `@_zen_${this.sourceName}_anonym_${name}`
        : this.stdlibMode
          ? `@${name}`
          : `@zen_${this.sourceName}_${name}`;

      return {
        ...afn,
        ptr,
        llvmType: "ptr",
        type: "Function",
        isFunction: true,
        needsLoad: false,
      };
    }

    // Global function?
    const fn = this.functions.get(name);
    if (fn) {
      return {
        ...fn,
        ptr: this.stdlibMode ? `@${name}` : `@zen_${this.sourceName}_${name}`,
        llvmType: "ptr",
        type: "Function",
        isFunction: true,
        needsLoad: false,
      };
    }

    this.emitError("ReferenceError", `variable ${name} is not defined`, node);
  }

  enterScope() {
    this.symbolTable.push(new Map());
    this.ownedStack.push([]);
  }

  exitScope() {
    this.symbolTable.pop();
    this.ownedStack.pop();
  }

  ownString(slot) {
    const top = this.ownedStack[this.ownedStack.length - 1];
    if (top) top.push(slot);
  }

  isOwnedString(slot) {
    return this.ownedStack.some((list) => list.includes(slot));
  }

  releaseOwned(fromDepth, skipSlot = null) {
    for (let i = this.ownedStack.length - 1; i >= fromDepth; i--) {
      const list = this.ownedStack[i];
      for (let j = list.length - 1; j >= 0; j--) {
        const entry = list[j];
        if (entry === skipSlot) continue;
        if (typeof entry === "object") {
          this.releaseStructFields(entry.slot, entry.struct);
          continue;
        }
        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        const t = this.newTemp();
        this.emit(`${t} = load ptr, ptr ${entry}`);
        this.emit(`call void @zen_release(ptr ${t})`);
      }
    }
  }

  ownStruct(slot, structName) {
    const top = this.ownedStack[this.ownedStack.length - 1];
    if (top) top.push({ slot, struct: structName });
  }

  isArcHandle(type) {
    if (!type || type === "Ptr" || !this.hasStruct(type)) return false;
    const s = this.getStruct(type);
    return !!(s && s.isBuiltin && s.isOpaque);
  }

  retainPtr(v) {
    this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
    this.emit(`call void @zen_retain(ptr ${v})`);
  }

  releasePtr(v) {
    this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
    this.emit(`call void @zen_release(ptr ${v})`);
  }

  emitHandleReturnReleases(expr, value) {
    const depth = this.fnDepthStack[this.fnDepthStack.length - 1] ?? 0;
    let skipSlot = null;
    if (expr && this.isArcHandle(expr.type) && !expr.isTemp) {
      if (expr.isVarRef && !expr.fromParam && this.isOwnedString(expr.addr)) {
        skipSlot = expr.addr; // returning an owned local: its reference moves out
      } else {
        this.retainPtr(value); // param/global/field/element: caller gets its own
      }
    }
    this.releaseOwned(depth, skipSlot);
  }

  freeTempStringArgs(argExprs, local) {
    for (const a of argExprs) {
      if (
        a?.type === "string" &&
        !a.isList &&
        (a.isTemp || a.kind === "literal")
      ) {
        this.declareOneTime(
          "_zen_string_free",
          "declare void @_zen_string_free(ptr)",
        );
        local.push(`call void @_zen_string_free(ptr ${a.ptr})`);
      }
    }
    this.freeTempStructArgs(argExprs, local);
  }

  forEachStringField(
    ptr,
    structName,
    fn,
    put = (l) => this.emit(l),
    includeLists = false,
    includeHandles = false,
  ) {
    const info = this.getStruct(structName);
    for (const f of info.layout) {
      if (f.dimensions?.length) continue;
      if (f.isList && !includeLists) continue;
      const isHandle = includeHandles && !f.isList && this.isArcHandle(f.type);
      const isLeaf = f.isList || f.type === "string" || isHandle;
      const isUserStruct =
        !isLeaf && this.hasStruct(f.type) && !this.getStruct(f.type).isBuiltin;
      if (!isLeaf && !isUserStruct) continue;
      const fp = this.newTemp();
      put(
        `${fp} = getelementptr %${structName}, ptr ${ptr}, i32 0, i32 ${f.index}`,
      );
      if (isLeaf) fn(fp);
      else
        this.forEachStringField(
          fp,
          f.type,
          fn,
          put,
          includeLists,
          includeHandles,
        );
    }
  }

  releaseStructFields(ptr, structName, out = null) {
    const put = out ? (l) => out.push(l) : (l) => this.emit(l);
    this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
    this.forEachStringField(
      ptr,
      structName,
      (fp) => {
        const v = this.newTemp();
        put(`${v} = load ptr, ptr ${fp}`);
        put(`call void @zen_release(ptr ${v})`);
      },
      put,
      true,
      true,
    );
  }

  freeTempStructArgs(argExprs, local) {
    for (const a of argExprs) {
      if (!a?.isStruct || !a.isTemp || a.isList) continue;
      if (!this.hasStruct(a.type) || this.getStruct(a.type).isBuiltin) continue;
      this.releaseStructFields(a.ptr, a.type, local);
    }
  }

  releaseTempBase(object, basePtr, structName, fields, local) {
    if (!object?.isTemp || !object?.isStruct || fields.length !== 1) return;
    if (!this.hasStruct(structName) || this.getStruct(structName).isBuiltin)
      return;
    this.releaseStructFields(basePtr, structName, local);
  }

  releaseTempStructArgs(args, local) {
    for (const a of args) {
      if (!a?.isStruct || !a.isTemp || a.fromParam) continue;
      const s = this.getStruct(a.type);
      if (s?.isBuiltin && s?.isOpaque) continue; // opaque handles have their own lifecycle
      this.releaseStructFields(a.ptr, a.type, local);
    }
  }

  retainStructFields(ptr, structName) {
    this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
    this.forEachStringField(
      ptr,
      structName,
      (fp) => {
        const v = this.newTemp();
        this.emit(`${v} = load ptr, ptr ${fp}`);
        this.emit(`call void @zen_retain(ptr ${v})`);
      },
      undefined,
      true,
      true,
    );
  }

  structDestroyFn(type) {
    if (!this.hasStruct(type) || this.getStruct(type).isBuiltin) return null;
    if (!this._destroyFns) this._destroyFns = new Map();
    if (this._destroyFns.has(type)) return this._destroyFns.get(type);
    this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
    const body = [];
    let n = 0;
    this.forEachStringField(
      "%p",
      type,
      (fp) => {
        n++;
        const v = this.newTemp();
        body.push(`${v} = load ptr, ptr ${fp}`);
        body.push(`call void @zen_release(ptr ${v})`);
      },
      (l) => body.push(l),
      true,
      true,
    );
    const fn = n ? `@_zen_destroy_${type}` : null;
    this._destroyFns.set(type, fn);
    if (fn) {
      const key = `destroy_${type}`;
      if (!this.builtins.has(key)) {
        this.builtins.set(key, true);

        this.globals.push(
          `define void ${fn}(ptr %p) {\nentry:\n  ${body.join("\n  ")}\n  ret void\n}`,
        );
      }
    }
    return fn;
  }

  structRetainFn(type) {
    if (!this.hasStruct(type) || this.getStruct(type).isBuiltin) return null;
    if (!this._retainFns) this._retainFns = new Map();
    if (this._retainFns.has(type)) return this._retainFns.get(type);
    this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
    const body = [];
    let n = 0;
    this.forEachStringField(
      "%p",
      type,
      (fp) => {
        n++;
        const v = this.newTemp();
        body.push(`${v} = load ptr, ptr ${fp}`);
        body.push(`call void @zen_retain(ptr ${v})`);
      },
      (l) => body.push(l),
      true,
      true,
    );
    const fn = n ? `@_zen_retain_${type}` : null;
    this._retainFns.set(type, fn);
    if (fn) {
      const key = `retain_${type}`;
      if (!this.builtins.has(key)) {
        this.builtins.set(key, true);
        this.globals.push(
          `define void ${fn}(ptr %p) {\nentry:\n  ${body.join("\n  ")}\n  ret void\n}`,
        );
      }
    }
    return fn;
  }

  emitListMeta(listPtr, depth, deepestType) {
    this.declareOneTime(
      "zen_list_set_meta",
      "declare void @_zen_list_set_meta(ptr, i32, i32)",
    );
    this.emit(
      `call void @_zen_list_set_meta(ptr ${listPtr}, i32 ${depth}, i32 ${this.getListTypeCode(deepestType)})`,
    );
    const d = this.structDestroyFn(deepestType);
    if (d) {
      this.declareOneTime(
        "zen_list_set_elem_destroy",
        "declare void @_zen_list_set_elem_destroy(ptr, ptr)",
      );
      this.emit(
        `call void @_zen_list_set_elem_destroy(ptr ${listPtr}, ptr ${d})`,
      );
    }
    const r = this.structRetainFn(deepestType);
    if (r) {
      this.declareOneTime(
        "zen_list_set_elem_retain",
        "declare void @_zen_list_set_elem_retain(ptr, ptr)",
      );
      this.emit(
        `call void @_zen_list_set_elem_retain(ptr ${listPtr}, ptr ${r})`,
      );
    }
  }

  releaseTopScope() {
    const buf = this.getActiveFunction()?.body ?? this.locals;
    if (!buf) return;
    const last = String(buf[buf.length - 1] ?? "")
      .trim()
      .split("\n")
      .pop()
      .trim();
    if (
      last.startsWith("ret ") ||
      last.startsWith("br ") ||
      last === "unreachable"
    )
      return;
    this.releaseOwned(this.ownedStack.length - 1);
  }

  emitReturnReleases(expr) {
    const depth = this.fnDepthStack[this.fnDepthStack.length - 1] ?? 0;
    let skipSlot = null;
    if (
      expr?.type === "string" &&
      !expr.isList &&
      (expr.isVarRef || expr.isListAccess)
    ) {
      if (this.isOwnedString(expr.addr)) {
        skipSlot = expr.addr; // returning a local: its reference moves out
      } else {
        this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
        this.emit(`call void @zen_retain(ptr ${expr.ptr})`); // param/global: caller gets its own
      }
    }
    this.releaseOwned(depth, skipSlot);
  }

  emitListReturnReleases(expr, retVal) {
    const depth = this.fnDepthStack[this.fnDepthStack.length - 1] ?? 0;
    let skipSlot = null;
    const isOwnedTemp = expr.isListLiteral || expr.isDirectCall || expr.isTemp;
    if (!isOwnedTemp) {
      if (expr.isVarRef && !expr.fromParam && this.isOwnedString(expr.addr)) {
        skipSlot = expr.addr; // returning a local: its reference moves out
      } else {
        this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
        this.emit(`call void @zen_retain(ptr ${retVal})`); // param/global/field/element: caller gets its own
      }
    }
    this.releaseOwned(depth, skipSlot);
  }

  releaseTempListArgs(argExprs, local) {
    for (const a of argExprs) {
      if (!a?.isList || a.needsLoad) continue;
      if (!(a.isListLiteral || a.isDirectCall || a.isTemp)) continue;
      this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
      local.push(`call void @zen_release(ptr ${a.ptr})`);
    }
  }

  hasVar(name) {
    for (let i = this.symbolTable.length - 1; i >= 0; i--) {
      if (this.symbolTable[i].has(name)) {
        return true;
      }
    }
    return false;
  }

  isDeclaredInCurrentScope(name) {
    return this.symbolTable[this.symbolTable.length - 1].has(name);
  }

  loadVar(name) {
    const v = this.getVar(name);
    const tmp = this.newTemp();

    this.emit(`${tmp} = load ${v.llvmType}, ptr ${v.ptr}`);

    return tmp;
  }

  getListDepth(g) {
    if (g.type !== "List") {
      return 0;
    }

    return 1 + this.getListDepth(g.generic);
  }

  toBool(val, type, node) {
    if (type === "bool") {
      return val;
    }

    const t = this.newTemp();

    if (type === "int") {
      this.emit(`${t} = icmp ne i32 ${val}, 0`);
    } else if (type === "long") {
      this.emit(`${t} = icmp ne i64 ${val}, 0`);
    } else if (type === "double") {
      this.emit(`${t} = fcmp une double ${val}, 0.0`);
    } else if (type === "byte") {
      this.emit(`${t} = icmp ne i8 ${val}, 0`);
    } else if (type === "string") {
      const t0 = this.newTemp();
      this.emit(`${t0} = load i8, ptr ${val}`);
      this.emit(`${t} = icmp ne i8 ${t0}, 0`);
    } else {
      this.emitError("InternalError", `Cannot convert ${type} to bool`, node);
    }

    return t;
  }

  toBoolString(ptr) {
    const len = this.newTemp();
    const cmp = this.newTemp();

    this.declareOneTime("strlen", "declare i64 @strlen(ptr)");

    this.emit(`${len} = call i64 @strlen(ptr ${ptr})`);
    this.emit(`${cmp} = icmp ne i64 ${len}, 0`);

    return cmp;
  }

  toI1(ptr, type) {
    if (type === "i1") return ptr;

    const tmp = this.newTemp();

    switch (type) {
      case "i32":
      case "int":
        this.emit(`${tmp} = icmp ne i32 ${ptr}, 0`);
        return tmp;

      case "i64":
      case "long":
        this.emit(`${tmp} = icmp ne i64 ${ptr}, 0`);
        return tmp;

      case "double":
        this.emit(`${tmp} = fcmp une double ${ptr}, 0.0`);
        return tmp;

      case "ptr":
      case "string":
        return this.toBoolString(ptr);

      default:
        this.emit(`${tmp} = icmp ne i32 ${ptr}, 0`);
        return tmp;
    }
  }

  getMemberPath(node) {
    let parts = [];

    while (node.type === "MEMBER_ACCESS") {
      parts.unshift(node.field);
      node = node.object;
    }

    if (node.type === "variable") {
      parts.unshift(node.name);
    }

    return parts.join("_");
  }

  getNodeLocation(node) {
    if (!node) return { line: "?", column: "?" };

    if (node.line !== undefined && node.column !== undefined) {
      return {
        line: node.line,
        column: node.column,
      };
    }

    for (const key of Object.keys(node)) {
      const value = node[key];

      if (value && typeof value === "object") {
        const loc = Array.isArray(value)
          ? this.getNodeLocation(value[0])
          : this.getNodeLocation(value);

        if (loc.line !== "?") return loc;
      }
    }

    return { line: "?", column: "?" };
  }

  emitError(type, message, node = null) {
    const isInternal = type === "InternalError";

    const finalMessage = isInternal
      ? `${message}\n\n[Compiler Bug] This should not happen. Please report this issue.`
      : message;
    const loc = this.getNodeLocation(node);
    const hint = this.genHint(type, message);
    const lineConstruct = this.genLine(loc);

    if (!this.diagnosticMode) {
      this.errors.push({
        type,
        message: finalMessage,
        node,
        hint,
        line: lineConstruct,
      });
      this.hadError = true;
      this.printError(this.errors);
    } else {
      const mName = this.moduleName.includes(".zen")
        ? this.moduleName
        : `${this.moduleName}.zen`;

      const name = this.isPkg ? this.moduleName : mName;

      throw new Error(
        `[Zen Error] ${type}: ${finalMessage} at ${name}:line ${loc.line}:${loc.column}\n \n Hint: ${hint}\n \n ${lineConstruct?.text}\n`,
      );
    }
  }

  genLine(loc) {
    const lines = this.source?.split(/\r?\n/);
    if (!lines) return null;
    const text = lines[loc.line - 1];

    if (!text) return null;

    return {
      text,
      column: loc.column,
      length: Math.max(1, text.length - Math.max(0, loc.column - 1)),
    };
  }

  genHint(type, message) {
    const rules = hints[type];
    if (!rules) return null;

    for (const { match, hint } of rules) {
      const m = message.match(match);
      if (!m) continue;

      const text = typeof hint === "function" ? hint(m) : hint;
      if (text) return text;
    }
    return null;
  }

  printError() {
    const err = this.errors?.[0];
    if (!err) return;

    const RESET = "\x1b[0m";

    const WHITE = "\x1b[97m";
    const RED = "\x1b[91m";
    const MAGENTA = "\x1b[95m";
    const CYAN = "\x1b[96m";

    const loc = this.getNodeLocation(err.node);

    const mName = this.moduleName.includes(".zen")
      ? this.moduleName
      : `${this.moduleName}.zen`;

    const name = this.isPkg ? this.moduleName : mName;

    const location =
      loc.line !== "?" ? `${name}:${loc.line}:${loc.column}` : name;

    const hint = err.hint
      ? `

  ├── ${MAGENTA}Hint: ${err.hint}${RESET}`
      : "";

    // Safely format source-code location
    let line = "";

    if (err.line) {
      const text = err.line.text ?? "";

      const columnValue = Number(err.line.column);
      const lengthValue = Number(err.line.length);

      const column = Number.isFinite(columnValue)
        ? Math.max(0, columnValue - 1)
        : 0;

      const length = Number.isFinite(lengthValue)
        ? Math.max(1, lengthValue)
        : 1;

      line = `

  ├── ${WHITE}${text}${RESET}
  │   ${CYAN}${" ".repeat(column)}${"^".repeat(length)}${RESET}`;
    }

    console.error(
      `${WHITE}[ ${RESET}${RED}Zen ${err.type ?? "Error"}${RESET}${WHITE} ]${RESET}

  ├── ${err.message ?? "Unknown compiler error"}${hint}${line}

  └── ${CYAN}At: ${location}${RESET}`,
    );

    process.exit(1);
  }

  safeReadFile(filePath) {
    try {
      return fs.readFileSync(filePath, "utf8");
    } catch (err) {
      if (err.code === "ENOENT") {
        this.emitError("FileNotFound", `Cannot find file: ${filePath}`);
      }

      throw err; // unexpected errors still crash
    }
  }

  formatValue(value, type) {
    if (type === "double") {
      return value === 0 ? "0.0" : String(value);
    }

    return String(value);
  }

  buildParams(params, isMethod = false, returnType, isExtern = false) {
    const paramStr = [];
    const paramData = [];
    const types = [];

    for (const [i, p] of params.entries()) {
      const temp = this.newTemp();

      // fn param

      if (p.type.type === "Function") {
        const llvmType = `ptr`;

        types.push(llvmType);
        paramStr.push(`${llvmType} ${temp}`);

        paramData.push({
          name: p.name,
          temp,
          ptr: temp,
          llvmType: "ptr",
          type: "Function",
          isFunction: true,
          params: p.type.params,
          returnType: p.type.returnType,
          isStructReturn: this.hasStruct(p.type.returnType.type),
        });

        continue;
      }

      // REST PARAM

      if (p.isRest) {
        if (isExtern) {
          types.push("...");
          paramStr.push(`...`);
        } else {
          types.push("ptr");
          paramStr.push(`ptr ${temp}`);
        }

        paramData.push({
          ptr: temp,
          name: p.name,
          type: p.type.type,
          restGeneric: p.type?.generic,
          llvmType: "ptr",
          isRest: true,
          isConstant: p.isConstant,
        });

        continue;
      }

      if (p.type.type === "List") {
        types.push("ptr");
        paramStr.push(`ptr ${temp}`);

        paramData.push({
          ptr: temp,
          name: p.name,
          type: p.type.generic.type,
          generic: { type: "List", generic: p.type.generic },
          llvmType: "ptr",
          isList: true,
          isConstant: p.isConstant,
        });

        continue;
      }

      if (this.hasStruct(p.type.type)) {
        types.push("ptr");
        paramStr.push(`ptr ${temp}`);

        paramData.push({
          ptr: temp,
          name: p.name,
          type: p.type.type,
          llvmType: "ptr",
          isStruct: true,
          isConstant: p.isConstant,
        });

        continue;
      }

      // ARRAY CHECK

      const isArray = p.type?.dimensions?.length > 0;

      if (isArray) {
        this.emitError(
          "SemanticError",
          `Fixed-size arrays cannot be passed as function parameters`,
        );
      }

      // FLATTEN TYPE to LLVM TYPE

      const llvmType = this.getLLVMType(p.type.type);

      types.push(llvmType);
      paramStr.push(`${llvmType} ${temp}`);

      paramData.push({
        name: p.name,
        temp,
        llvmType,
        type: p.type.type,
        ptr: null,
        isConstant: p.isConstant,
      });
    }

    if (isMethod) {
      types.unshift("ptr");

      paramStr.unshift(`ptr %this`);
      paramData.push({
        name: "this",
        ptr: `%this`,
        type: `${this.currentStruct}`,
        llvmType: `%${this.currentStruct}*`,
        isMethod: true,
        isStruct: true,
      });
    }

    const retStruct = this.hasStruct(returnType)
      ? this.getStruct(returnType)
      : false;

    const isOpaqueReturn = retStruct?.isBuiltin && retStruct?.isOpaque;

    if (this.hasStruct(returnType) && !isOpaqueReturn) {
      paramStr.unshift(`ptr sret(%${returnType}) %sret`);
      types.unshift("ptr");
    }

    return {
      ir: `(${paramStr.join(", ")})`,
      params: paramData,
      types: `(${types.join(", ")})`,
    };
  }

  getGlobalStringPtr(str) {
    const name = this.strTemp();
    const len = this.utf8LenWithNull(str);

    this.globals.push(
      `${name} = private unnamed_addr constant [${len} x i8] c"${str}\\00"`,
    );

    return `getelementptr inbounds ([${len} x i8], [${len} x i8]* ${name}, i32 0, i32 0)`;
  }

  escapeLLVMString(str) {
    return str
      .replace(/\\/g, "\\5C")
      .replace(/\n/g, "\\0A")
      .replace(/\r/g, "\\0D")
      .replace(/\t/g, "\\09")
      .replace(/"/g, "\\22");
  }

  newGlobalString(str) {
    this.declareOneTime("_str_dup", "declare ptr @_str_dup(ptr)");

    let cached = this.cachedStrings.get(str);

    if (!cached) {
      const globalName = this.strTemp();
      const len = this.utf8LenWithNull(str);
      const escaped = this.escapeLLVMString(str);

      this.globals.push(
        `${globalName} = private unnamed_addr constant ` +
        `[${len} x i8] c"${escaped}\\00"`,
      );

      // cache ONLY global data
      cached = { globalName, len };
      this.cachedStrings.set(str, cached);
    }

    const tmp = this.newTemp();
    const value = this.newTemp();

    const ir = `getelementptr inbounds [${cached.len} x i8], ptr ${cached.globalName}, i64 0, i64 0`;

    return {
      name: value,
      ir,
      local: [`${tmp} = ${ir}`, `${value} = call ptr @_str_dup(ptr ${tmp})`],
      global: [],
      rawStr: str,
      symbol: cached.globalName,
    };
  }

  newGlobalStringEmit(str) {
    const data = this.newGlobalString(str);
    this.emit(data.local.join("\n"));
    return data;
  }

  validateCallArgs(fn, args, isRest, restIndex = null, node) {
    const params = fn.params;

    // NORMAL CALL
    let displayName = fn.name;

    if (fn?.isMethod) {
      displayName = fn.name.replace("_", ".");
    }

    if (!isRest) {
      if (params.length !== args.length) {
        this.emitError(
          "ArgumentError",
          `'${displayName}' accepts exactly ${params.length} argument(s), got ${args.length}`,
          node,
        );
      }

      for (let i = 0; i < params.length; i++) {
        const expected = params[i].type;
        const actual = args[i];

        // CALLBACK VALIDATION
        if (expected.type === "Function") {
          if (!actual?.isFunction) {
            this.emitError(
              "TypeError",
              `Argument ${i + 1} of '${displayName}' expects a callback`,
              node,
            );
          }

          if (expected.params.length !== actual.params.length) {
            this.emitError(
              "TypeError",
              `Callback '${actual.name ?? actual.functionName}' does not match parameter '${params[i].name}': expected ${expected.params.length} parameter(s), got ${actual.params.length}`,
              node,
            );
          }

          for (let j = 0; j < expected.params.length; j++) {
            const expectedType = expected.params[j].type.type;
            const actualType =
              typeof actual.params[j].type === "string"
                ? actual.params[j].type
                : actual.params[j].type.type;

            if (expectedType !== actualType) {
              this.emitError(
                "TypeError",
                `Callback '${actual.name ?? actual.functionName}' does not match parameter '${params[i].name}': parameter ${j + 1} expects '${expectedType}', got '${actualType}'`,
                node,
              );
            }
          }

          const expectedReturn = expected.returnType.type;
          const actualReturn = actual.returnType;

          if (expectedReturn !== actualReturn) {
            this.emitError(
              "TypeError",
              `Callback '${actual.name ?? actual.functionName}' does not match parameter '${params[i].name}': expected return type '${expectedReturn}', got '${actualReturn}'`,
              node,
            );
          }

          continue;
        }

        // NORMAL TYPE CHECK
        const expectedType = expected.type === "List" ? "List" : expected.type;

        const actualType = actual?.isList ? "List" : actual?.type;

        if (expectedType !== actualType) {
          this.emitError(
            "TypeError",
            `Argument type mismatch in '${displayName}' — expected (${expectedType}), got (${actualType})`,
            node,
          );
        }
      }

      return;
    }

    // REST CALL (INDEX BASED)

    if (restIndex === null || restIndex < 0) {
      this.emitError("InternalError", "invalid restIndex", node);
    }

    for (let i = 0; i < restIndex; i++) {
      const expected =
        params[i].type.type === "List"
          ? params[i].type.generic.type
          : params[i].type.type;

      const actual = args[i]?.type;

      if (actual && expected !== actual) {
        this.emitError(
          "TypeError",
          `'${displayName}' expects type '${expected}', got '${actual}'`,
          node,
        );
      }
    }

    // REST VALIDATION

    const restType = args[restIndex]?.type;

    for (let i = restIndex; i < args.length; i++) {
      const actual = args[i]?.type;

      if (actual !== restType) {
        this.emitError(
          "TypeError",
          `'${displayName}' rest parameter expects type '${restType}', got '${actual}'`,
          node,
        );
      }
    }
  }

  emitScreenDouble(val, format = "%lf\n") {
    this.formatMapDouble = this.formatMapDouble || new Map();

    let id;

    if (this.formatMapDouble.has(format)) {
      id = this.formatMapDouble.get(format);
    } else {
      id = this.formatMapDouble.size;
      this.formatMapDouble.set(format, id);

      const { llvmStr, length } = this.toLLVMString(format);

      const fmtName = `fmt_double_${this.sourceName}_${id}`;
      const fnName = `_screen_double_${this.sourceName}_${id}`;

      this.declareOneTime(
        fmtName,
        `@.${fmtName} = private constant [${length} x i8] c"${llvmStr}"`,
      );

      this.declareOneTime(
        fnName,
        `define void @${fnName}(double %x) {
entry:
  call i32 (ptr, ...) @printf(ptr getelementptr ([${length} x i8], [${length} x i8]* @.${fmtName}, i32 0, i32 0),
    double %x)
  call i32 @fflush(ptr null)
  ret void
}`,
      );
    }

    const fnName = `_screen_double_${this.sourceName}_${id}`;

    this.emit(`call void @${fnName}(double ${val})`);
  }

  emitScreenInt(val, format = "%d\n") {
    this.formatMapInt = this.formatMapInt || new Map();

    let id;

    if (this.formatMapInt.has(format)) {
      id = this.formatMapInt.get(format);
    } else {
      id = this.formatMapInt.size;
      this.formatMapInt.set(format, id);

      const { llvmStr, length } = this.toLLVMString(format);

      const fmtName = `fmt_int_${this.sourceName}_${id}`;
      const fnName = `_screen_int_${this.sourceName}_${id}`;

      this.declareOneTime(
        fmtName,
        `@.${fmtName} = private constant [${length} x i8] c"${llvmStr}"`,
      );

      this.declareOneTime(
        fnName,
        `define void @${fnName}(i32 %x) {
entry:
  call i32 (ptr, ...) @printf(ptr getelementptr ([${length} x i8], [${length} x i8]* @.${fmtName}, i32 0, i32 0),
    i32 %x)
  call i32 @fflush(ptr null)
  ret void
}`,
      );
    }

    const fnName = `_screen_int_${this.sourceName}_${id}`;

    this.emit(`call void @${fnName}(i32 ${val})`);
  }

  emitScreenByte(val, format = "%d\n") {
    this.formatMapByte = this.formatMapByte || new Map();

    let id;

    if (this.formatMapByte.has(format)) {
      id = this.formatMapByte.get(format);
    } else {
      id = this.formatMapByte.size;
      this.formatMapByte.set(format, id);

      const { llvmStr, length } = this.toLLVMString(format);

      const fmtName = `fmt_byte_${this.sourceName}_${id}`;
      const fnName = `_screen_byte_${this.sourceName}_${id}`;

      this.declareOneTime(
        fmtName,
        `@.${fmtName} = private constant [${length} x i8] c"${llvmStr}"`,
      );

      this.declareOneTime(
        fnName,
        `define void @${fnName}(i8 %x) {
entry:
  %extended = sext i8 %x to i32
  call i32 (ptr, ...) @printf(ptr getelementptr ([${length} x i8], [${length} x i8]* @.${fmtName}, i32 0, i32 0),
    i32 %extended)
  call i32 @fflush(ptr null)
  ret void
}`,
      );
    }

    const fnName = `_screen_byte_${this.sourceName}_${id}`;

    this.emit(`call void @${fnName}(i8 ${val})`);
  }

  emitScreenLong(val, format = "%lld\n") {
    this.formatMapLong = this.formatMapLong || new Map();

    let id;

    if (this.formatMapLong.has(format)) {
      id = this.formatMapLong.get(format);
    } else {
      id = this.formatMapLong.size;
      this.formatMapLong.set(format, id);

      const { llvmStr, length } = this.toLLVMString(format);

      const fmtName = `fmt_long_${this.sourceName}_${id}`;
      const fnName = `_screen_long_${this.sourceName}_${id}`;

      this.declareOneTime(
        fmtName,
        `@.${fmtName} = private constant [${length} x i8] c"${llvmStr}"`,
      );

      this.declareOneTime(
        fnName,
        `define void @${fnName}(i64 %x) {
entry:
  call i32 (ptr, ...) @printf(ptr getelementptr ([${length} x i8], [${length} x i8]* @.${fmtName}, i32 0, i32 0),
    i64 %x)
  call i32 @fflush(ptr null)
  ret void
}`,
      );
    }

    const fnName = `_screen_long_${this.sourceName}_${id}`;

    this.emit(`call void @${fnName}(i64 ${val})`);
  }

  toLLVMString(str) {
    let result = "";
    let len = 0;

    for (let i = 0; i < str.length; i++) {
      const c = str[i];

      switch (c) {
        case "\0":
          result += "\\00";
          break;

        case "\x07":
          result += "\\07";
          break;

        case "\b":
          result += "\\08";
          break;

        case "\t":
          result += "\\09";
          break;

        case "\n":
          result += "\\0A";
          break;

        case "\v":
          result += "\\0B";
          break;

        case "\f":
          result += "\\0C";
          break;

        case "\r":
          result += "\\0D";
          break;

        case '"':
          result += "\\22";
          break;

        case "\\":
          result += "\\5C";
          break;

        case "\x1b":
          result += "\\1B";
          break;

        default:
          result += c;
      }

      len++;
    }

    result += "\\00";
    len++;

    return {
      llvmStr: result,
      length: len,
    };
  }

  emitScreenString(val, format) {
    this.formatMap = this.formatMap || new Map();

    let id;

    if (this.formatMap.has(format)) {
      id = this.formatMap.get(format);
    } else {
      id = this.formatMap.size;
      this.formatMap.set(format, id);

      const { llvmStr, length } = this.toLLVMString(format);

      const fmtName = `fmt_string_${this.sourceName}_${id}`;
      const fnName = `_screen_string_${this.sourceName}_${id}`;

      this.declareOneTime(
        fmtName,
        `@.${fmtName} = private constant [${length} x i8] c"${llvmStr}"`,
      );

      this.declareOneTime(
        fnName,
        `define void @${fnName}(ptr %x) {
entry:
  call i32 (ptr, ...) @printf(ptr getelementptr ([${length} x i8], [${length} x i8]* @.${fmtName}, i32 0, i32 0),
    ptr %x)
  call i32 @fflush(ptr null)
  ret void
}`,
      );
    }

    const fnName = `_screen_string_${this.sourceName}_${id}`;

    this.emit(`call void @${fnName}(ptr ${val})`);
  }

  emitScreenBool(val, sep = "\n") {
    this.declareOneTime(
      "str_bool_t",
      '@.str_bool_t = private constant [5 x i8] c"true\\00"',
    );
    this.declareOneTime(
      "str_bool_f",
      '@.str_bool_f = private constant [6 x i8] c"false\\00"',
    );
    this.declareOneTime(
      "fmt_bool",
      '@.fmt_bool = private constant [5 x i8] c"%s%s\\00"',
    );
    this.declareOneTime(
      "sep_nl",
      '@.sep_nl = private constant [2 x i8] c"\\0A\\00"',
    );
    this.declareOneTime(
      "sep_sp",
      '@.sep_sp = private constant [2 x i8] c" \\00"',
    );

    this.declareOneTime(
      "screen_bool",
      `define void @_screen_bool(i1 %b, ptr %sep) {
entry:
  %s = select i1 %b, ptr @.str_bool_t, ptr @.str_bool_f
  call i32 (ptr, ...) @printf(ptr @.fmt_bool, ptr %s, ptr %sep)
  call i32 @fflush(ptr null)
  ret void
}`,
    );

    const sepPtr = sep === "\n" ? "@.sep_nl" : "@.sep_sp";
    this.emit(`call void @_screen_bool(i1 ${val}, ptr ${sepPtr})`);
  }

  containsUnary(node) {
    if (!node) return false;

    if (
      node.type === "UNARY_EXPRESSION" &&
      (node.operator === "++" || node.operator === "--")
    ) {
      this.emitError(
        "SyntaxError",
        `'++' and '--' are only valid as standalone statements or assignment targets`,
        node,
      );
    }

    return (
      this.containsUnary(node.left) ||
      this.containsUnary(node.right) ||
      this.containsUnary(node.argument)
    );
  }

  normalizeNode(node) {
    if (node.type === "VARIABLE_DECLARATION") return node;

    if (node.type === "VARIABLE_REFERENCE") {
      const expr = node.expression;
      const data = this.getVar(expr.name);

      return {
        type: "VARIABLE_REFERENCE",
        dataType: data.type,
        isList: data?.isList,
        isConstant: data.isConstant,
        name: expr.name,
        value: expr.value,
      };
    }

    return node;
  }

  // array helpers

  validateArrayType(type, node, expectedZenType, name) {
    // leaf
    if (node.type !== "ARRAY") {
      const res = this.expr.handleExpression(node);
      const actualType = res.type;

      if (actualType !== expectedZenType) {
        this.emitError(
          "TypeError",
          `Cannot assign '${actualType}' to variable '${name}' of type '${expectedZenType}'`,
          node,
        );
      }

      return;
    }

    const match = type.match(/^\[(\d+) x (.*)\]$/);
    if (!match)
      this.emitError("SyntaxError", `Invalid array type declaration`, node);

    const size = parseInt(match[1]);
    const innerType = match[2];

    if (node.elements.length !== size) {
      this.emitError(
        "ArrayError",
        `Array '${name}' declared with size ${size} but got ${node.elements.length} element(s)`,
        node,
      );
    }

    node.elements.forEach((el) =>
      this.validateArrayType(innerType, el, expectedZenType, name),
    );
  }

  buildArrayType(baseType, dims) {
    let type = baseType;

    for (let i = dims.length - 1; i >= 0; i--) {
      type = `[${dims[i]} x ${type}]`;
    }

    return {
      full: type,
      base: baseType,
    };
  }

  buildGlobalInit(type, node, baseType, zenType, isTop = false) {
    // leaf
    if (node.type !== "ARRAY") {
      if (node.type !== zenType) {
        this.emitError(
          "DeclarationError",
          `Global array '${node.name}' initializer must be a compile-time constant`,
          node,
        );
      }

      if (zenType === "bool") {
        return `${baseType} ${node.value ? 1 : 0}`;
      }

      if (zenType === "double") {
        return `${baseType} ${this.formatDouble(node.value)}`;
      }

      if (zenType === "string") {
        const gep = this.getGlobalStringPtr(node.value);
        return `ptr ${gep}`;
      }

      return `${baseType} ${node.value}`;
    }

    const match = type.match(/^\[(\d+) x (.*)\]$/);
    const innerType = match[2];

    const elements = node.elements.map((el) =>
      this.buildGlobalInit(innerType, el, baseType, zenType, false),
    );

    const body = `[${elements.join(", ")}]`;

    return isTop ? body : `${type} ${body}`;
  }

  validateArray(dimensions, node, depth = 0) {
    if (depth >= dimensions.length) return;

    if (node.type !== "ARRAY") {
      this.emitError(
        "SyntaxError",
        `Invalid array structure — expected a valid array literal`,
        node,
      );
    }

    const expected = Number(
      dimensions[depth].type === "int"
        ? dimensions[depth].value
        : this.constEval(dimensions[depth], "Array dimension"),
    );

    if (node.elements.length !== expected) {
      this.emitError(
        "ArrayError",
        `Array size mismatch at dimension ${depth} — expected ${expected} element(s), got ${node.elements.length}`,
        node,
      );
    }

    node.elements.forEach((el) =>
      this.validateArray(dimensions, el, depth + 1),
    );
  }

  flattenArray(node, indices = [], out = []) {
    if (node.type !== "ARRAY") {
      out.push({ indices, node });
      return out;
    }

    node.elements.forEach((el, i) => {
      this.flattenArray(el, [...indices, i], out);
    });

    return out;
  }

  arrayInit(
    name,
    dimensions,
    value,
    isGlobal,
    baseType = "i32",
    zenType = "int",
    isConstant,
    node,
  ) {
    // dimensions validation

    const dims = dimensions.map((d) => {
      if (d.type === "int") {
        return d.value;
      }

      if (d.type === "BINARY_EXPRESSION") {
        const val = this.constEval(d, "Array dimension");

        if (typeof val !== "number") {
          this.emitError(
            "ArrayError",
            `Array dimension must be a compile-time constant integer`,
            node,
          );
        }

        return val;
      }

      if (d.type === "variable") {
        const val = this.constEval(d, "Array dimension");

        if (typeof val !== "number") {
          this.emitError(
            "ArrayError",
            `Array dimension must be a compile-time constant integer`,
            node,
          );
        }

        return val;
      }

      this.emitError(
        "ArrayError",
        `Array dimension must be a positive integer greater than 0`,
        node,
      );
    });

    if (dims[0] === 0) {
      this.emitError(
        "ArrayError",
        `Array size must be a positive integer greater than 0`,
        node,
      );
    }

    const { full: arrayType } = this.buildArrayType(baseType, dims);
    const elementSize = this.sizeOf(zenType);
    const length = Number(dims[0]);
    if (value && value.elements.length > 0) {
      this.validateArrayType(arrayType, value, zenType, name);
      this.validateArray(dimensions, value);
    }

    if (isGlobal) {
      const ptr = this.newGlobalTemp();

      if (!value || value.elements.length === 0) {
        return {
          ir: [
            `${ptr} = ${isConstant ? "constant" : "global"} ${arrayType} zeroinitializer`,
          ],
          ptr,
          llvmType: arrayType,
          length,
        };
      }

      const init = this.buildGlobalInit(
        arrayType,
        value,
        baseType,
        zenType,
        true,
      );
      return {
        ir: [
          `${ptr} = ${isConstant ? "constant" : "global"} ${arrayType} ${init}`,
        ],
        ptr,
        llvmType: arrayType,
        length,
      };
    }

    let ir = [];
    const ptr = this.newTemp();

    this.emitAlloca(ptr, arrayType);

    // zero init
    if (!value || value.elements.length === 0) {
      const totalSize = dims.reduce((a, b) => a * b, 1) * elementSize;

      const cast = this.newTemp();

      ir.push(`${cast} = bitcast ${arrayType}* ${ptr} to ptr`);

      ir.push(
        `call void @llvm.memset.p0i8.i64(ptr ${cast}, i8 0, i64 ${totalSize}, i1 false)`,
      );

      return { ir, ptr, llvmType: arrayType, length };
    }

    const flat = this.flattenArray(value);

    flat.forEach((item) => {
      const gep = this.newTemp();

      const indices = ["i32 0", ...item.indices.map((i) => `i32 ${i}`)].join(
        ", ",
      );

      ir.push(
        `${gep} = getelementptr ${arrayType}, ${arrayType}* ${ptr}, ${indices}`,
      );

      const res = this.expr.handleExpression(item.node);

      if (res.local.length) ir.push(...res.local);
      if (res.global.length) ir.push(...res.global);

      ir.push(`store ${res.llvmType} ${res.ptr}, ptr ${gep}`);
    });

    return { ir, ptr, llvmType: arrayType, length };
  }

  getElementType(typeStr) {
    // remove pointer layer
    if (typeStr?.endsWith("*")) {
      return typeStr.slice(0, -1);
    }

    // array layer
    const match = typeStr.match(/^\[(\d+)\s+x\s+(.+)\]$/);
    if (match) {
      return match[2].trim();
    }

    return typeStr;
  }

  hasStruct(name) {
    return this.structTable && this.structTable.has(name);
  }

  getArrayElementType(type) {
    // [2 x [2 x i32]] to [2 x i32]
    const match = type.match(/^\[\d+ x (.+)\]$/);
    return match ? match[1] : type;
  }

  makeSink() {
    const IRB = this;

    return {
      push(...s) {
        for (const x of s) {
          if (x) IRB.emit(x);
        }
        return 0;
      },

      length: 0,

      *[Symbol.iterator]() { },
    };
  }

  castExpression(expr, targetType, fnName, node, fromTemporary = false) {
    if (expr.type === targetType) {
      return expr;
    }
    let local = this.makeSink();

    const t = this.newTemp();

    // INT -> BYTE

    if (expr.type === "int" && targetType === "byte") {
      local.push(`${t} = trunc i32 ${expr.ptr} to i8`);

      return {
        ptr: t,
        llvmType: "i8",
        type: "byte",
        isTemp: fromTemporary,
      };
    }

    // LONG -> BYTE

    if (expr.type === "long" && targetType === "byte") {
      local.push(`${t} = trunc i64 ${expr.ptr} to i8`);

      return {
        ptr: t,
        llvmType: "i8",
        type: "byte",
        isTemp: fromTemporary,
      };
    }

    // BOOL -> BYTE

    if (expr.type === "bool" && targetType === "byte") {
      local.push(`${t} = zext i1 ${expr.ptr} to i8`);

      return {
        ptr: t,
        llvmType: "i8",
        type: "byte",
        isTemp: fromTemporary,
      };
    }

    // DOUBLE -> BYTE

    if (expr.type === "double" && targetType === "byte") {
      const intTemp = this.newTemp();

      local.push(`${intTemp} = fptosi double ${expr.ptr} to i32`);
      local.push(`${t} = trunc i32 ${intTemp} to i8`);

      return {
        ptr: t,
        llvmType: "i8",
        type: "byte",
        isTemp: fromTemporary,
      };
    }

    // STRING -> BYTE

    if (expr.type === "string" && targetType === "byte") {
      this.declareOneTime("string_to_byte", "declare i8 @_string_to_byte(ptr)");

      local.push(`${t} = call i8 @_string_to_byte(ptr ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "i8",
        type: "byte",
        isTemp: fromTemporary,
      };
    }

    // BYTE -> STRING

    if (expr.type === "byte" && targetType === "string") {
      this.declareOneTime("byte_to_string", "declare ptr @_byte_to_string(i8)");

      local.push(`${t} = call ptr @_byte_to_string(i8 ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "ptr",
        type: "string",
        isTemp: fromTemporary,
      };
    }

    if (fnName === "asciiToInt") {
      if (expr.type === "string" && targetType === "int") {
        this.declareOneTime(
          "string_to_int_ascii",
          "declare i32 @_string_to_int_ascii(ptr)",
        );

        local.push(`${t} = call i32 @_string_to_int_ascii(ptr ${expr.ptr})`);

        return {
          ptr: t,
          llvmType: "i32",
          type: "int",
          isTemp: fromTemporary,
        };
      }
    }
    if (fnName === "intToAscii")
      if (expr.type === "int" && targetType === "string") {
        this.declareOneTime(
          "int_to_string_ascii",
          "declare ptr @_int_to_string_ascii(i32)",
        );

        local.push(`${t} = call ptr @_int_to_string_ascii(i32 ${expr.ptr})`);

        return {
          ptr: t,
          llvmType: "ptr",
          type: "string",
          isTemp: fromTemporary,
        };
      }

    // INT  BOOL

    if (expr.type === "int" && targetType === "bool") {
      local.push(`${t} = icmp ne i32 ${expr.ptr}, 0`);

      return {
        ptr: t,
        llvmType: "i1",
        type: "bool",
      };
    }

    // BOOL  INT

    if (expr.type === "bool" && targetType === "int") {
      local.push(`${t} = zext i1 ${expr.ptr} to i32`);

      return {
        ptr: t,
        llvmType: "i32",
        type: "int",
      };
    }

    // BYTE -> INT

    if (expr.type === "byte" && targetType === "int") {
      local.push(`${t} = sext i8 ${expr.ptr} to i32`);

      return {
        ptr: t,
        llvmType: "i32",
        type: "int",
        isTemp: fromTemporary,
      };
    }

    // LONG STRING

    if (expr.type === "long" && targetType === "string") {
      this.declareOneTime(
        "long_to_string",
        "declare ptr @_long_to_string(i64)",
      );

      local.push(`${t} = call ptr @_long_to_string(i64 ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "ptr",
        type: "string",
        isTemp: fromTemporary,
      };
    }

    // LONG -> INT

    if (expr.type === "long" && targetType === "int") {
      local.push(`${t} = trunc i64 ${expr.ptr} to i32`);

      return {
        ptr: t,
        llvmType: "i32",
        type: "int",
      };
    }

    // INT -> LONG

    if (expr.type === "int" && targetType === "long") {
      local.push(`${t} = sext i32 ${expr.ptr} to i64`);

      return {
        ptr: t,
        llvmType: "i64",
        type: "long",
      };
    }

    // LONG -> BOOL

    if (expr.type === "long" && targetType === "bool") {
      local.push(`${t} = icmp ne i64 ${expr.ptr}, 0`);

      return {
        ptr: t,
        llvmType: "i1",
        type: "bool",
      };
    }

    // BOOL -> LONG

    if (expr.type === "bool" && targetType === "long") {
      local.push(`${t} = zext i1 ${expr.ptr} to i64`);

      return {
        ptr: t,
        llvmType: "i64",
        type: "long",
      };
    }

    // LONG -> DOUBLE

    if (expr.type === "long" && targetType === "double") {
      local.push(`${t} = sitofp i64 ${expr.ptr} to double`);

      return {
        ptr: t,
        llvmType: "double",
        type: "double",
      };
    }

    // DOUBLE -> LONG

    if (expr.type === "double" && targetType === "long") {
      local.push(`${t} = fptosi double ${expr.ptr} to i64`);

      return {
        ptr: t,
        llvmType: "i64",
        type: "long",
      };
    }

    // INT  DOUBLE

    if (expr.type === "int" && targetType === "double") {
      local.push(`${t} = sitofp i32 ${expr.ptr} to double`);

      return {
        ptr: t,
        llvmType: "double",
        type: "double",
      };
    }

    // DOUBLE  INT

    if (expr.type === "double" && targetType === "int") {
      local.push(`${t} = fptosi double ${expr.ptr} to i32`);

      return {
        ptr: t,
        llvmType: "i32",
        type: "int",
      };
    }

    // BOOL  DOUBLE

    if (expr.type === "bool" && targetType === "double") {
      const intTemp = this.newTemp();

      local.push(`${intTemp} = zext i1 ${expr.ptr} to i32`);

      local.push(`${t} = sitofp i32 ${intTemp} to double`);

      return {
        ptr: t,
        llvmType: "double",
        type: "double",
      };
    }

    // DOUBLE  BOOL

    if (expr.type === "double" && targetType === "bool") {
      const t = this.newTemp();

      local.push(`${t} = fcmp une double ${expr.ptr}, 0.0`);

      return {
        ptr: t,
        llvmType: "i1",
        type: "bool",
      };
    }

    // INT STRING

    if (expr.type === "int" && targetType === "string") {
      this.declareOneTime("int_to_string", "declare ptr @_int_to_string(i32)");

      local.push(`${t} = call ptr @_int_to_string(i32 ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "ptr",
        type: "string",
        isTemp: fromTemporary,
      };
    }

    // DOUBLE  STRING

    if (expr.type === "double" && targetType === "string") {
      this.declareOneTime(
        "double_to_string",
        "declare ptr @_double_to_string(double)",
      );

      local.push(`${t} = call ptr @_double_to_string(double ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "ptr",
        type: "string",
        isTemp: fromTemporary,
      };
    }

    // BOOL  STRING

    if (expr.type === "bool" && targetType === "string") {
      this.declareOneTime("bool_to_string", "declare ptr @_bool_to_string(i1)");
      local.push(`${t} = call ptr @_bool_to_string(i1 ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "ptr",
        type: "string",
        isTemp: fromTemporary,
      };
    }

    // STRING INT

    if (expr.type === "string" && targetType === "int") {
      this.declareOneTime("string_to_int", "declare i32 @_string_to_int(ptr)");

      local.push(`${t} = call i32 @_string_to_int(ptr ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "i32",
        type: "int",
      };
    }

    // STRING  DOUBLE

    if (expr.type === "string" && targetType === "double") {
      this.declareOneTime(
        "string_to_double",
        "declare double @_string_to_double(ptr)",
      );

      local.push(`${t} = call double @_string_to_double(ptr ${expr.ptr})`);

      return {
        ptr: t,
        llvmType: "double",
        type: "double",
      };
    }

    // STRING  BOOL

    if (expr.type === "string" && targetType === "bool") {
      const len = this.newTemp();
      const res = this.newTemp();
      this.declareOneTime("strlen", "declare i64 @strlen(ptr)");

      local.push(`${len} = call i64 @strlen(ptr ${expr.ptr})`);
      local.push(`${res} = icmp ne i64 ${len}, 0`);

      return {
        ptr: res,
        llvmType: "i1",
        type: "bool",
      };
    }

    this.emitError(
      "TypeError",
      `Cannot cast '${expr.type}' to '${targetType}'`,
      node,
    );
  }

  loadGlobalConstants() {
    const g = this.symbolTable[0]; // global scope

    for (const [name, { type, mutable }] of Object.entries(GLOBAL_EXTERNAL)) {
      g.set(
        name,
        this.createData({
          ptr: "@" + name,
          llvmType: type,
          type: ZEN_TYPES_MAP[type],
          isConstant: !mutable,
          isGlobal: true,
          kind: "external",
          needsLoad: true,
        }),
      );
    }
  }

  setStdlibFunctions(node) {
    for (const name of this.usedStdFunctions) {
      if (this.functions.has(name)) continue;

      const fn = STD_FUNCTIONS_SCHEMA[name];

      if (!fn) {
        this.emitError("InternalError", `Missing stdlib: ${name}`);
        continue;
      }

      const params = fn.params.map((type, i) => ({
        type: { type: this.revertType(type) },
        name: `p${i}`,
      }));

      // list-returning stdlib functions declare their Zen type in the schema (zenRet)
      const listInner = fn.zenRet?.match(/^List<(.+)>$/)?.[1];
      const isListReturn = !!listInner;

      this.setFunction(
        `${name}`,
        {
          name,
          returnType: isListReturn ? "List" : this.revertType(fn.ret),
          params,
          generic: { type: "List", generic: { type: listInner || "string" } },
          retGeneric: isListReturn ? listInner : this.revertType(fn.ret), // temp for minimal check now. coz 'split' is the only list return. can be extend later
        },
        node,
      );
    }
  }

  normalizeGeneric(meta) {
    if (!meta) {
      return null;
    }

    // already normalized
    if (typeof meta === "object" && meta.type) {
      return meta;
    }

    // primitive string
    return {
      type: meta,
      llvmType: this.getLLVMType(meta),
      isList: false,
      elementType: null,
    };
  }

  buildMapRecursive(parentMapPtr, mapLiteral) {
    this.declareOneTime(
      "zen_map_set_int",
      "declare void @zen_map_set_int(ptr, ptr, i32)",
    );
    this.declareOneTime(
      "zen_map_set_bool",
      "declare void @zen_map_set_bool(ptr, ptr, i1)",
    );
    this.declareOneTime(
      "zen_map_set_double",
      "declare void @zen_map_set_double(ptr, ptr, double)",
    );
    this.declareOneTime(
      "zen_map_set_string",
      "declare void @zen_map_set_string(ptr, ptr, ptr)",
    );
    this.declareOneTime(
      "zen_map_set_byte",
      "declare void @zen_map_set_byte(ptr, ptr, i8)",
    );
    this.declareOneTime(
      "zen_map_set_long",
      "declare void @zen_map_set_long(ptr, ptr, i64)",
    );
    this.declareOneTime(
      "zen_map_set_list",
      "declare void @zen_map_set_list(ptr, ptr, ptr, i32, i32)",
    );
    this.declareOneTime(
      "zen_map_set_map",
      "declare void @zen_map_set_map(ptr, ptr, ptr)",
    );
    this.declareOneTime("zen_map_new", "declare ptr @_zen_map_new()");

    for (const prop of mapLiteral.properties) {
      const keyData = this.newGlobalString(prop.key);
      this.emit(keyData.local[0]);
      const keyPtr = { name: keyData.local[0].split(" ")[0] };

      // NESTED MAP
      if (prop.value.type === "STRUCT_LITERAL") {
        const nestedMapPtr = this.newTemp();
        this.emit(`${nestedMapPtr} = call ptr @_zen_map_new()`);
        this.buildMapRecursive(nestedMapPtr, prop.value);

        this.emit(
          `call void @zen_map_set_map(ptr ${parentMapPtr}, ptr ${keyPtr.name}, ptr ${nestedMapPtr})`,
        );

        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        this.emit(`call void @zen_release(ptr ${nestedMapPtr})`);

        continue;
      }

      const value = this.expr.handleExpression(prop.value);
      this.emitExpr(value);

      let raw;
      if (value?.needsLoad) {
        const t = this.newTemp();
        this.emit(`${t} = load ${value.llvmType ?? "ptr"}, ptr ${value.ptr}`);
        raw = t;
      } else {
        raw = value.ptr ?? value.result ?? value.value;
      }

      // LIST
      if (value?.isList) {
        const depth = this.getListDepth(value.generic);
        const deepest = this.getDeepestGeneric(value.generic);
        const deepestType = this.getListTypeCode(deepest);

        this.emit(
          `call void @zen_map_set_list(ptr ${parentMapPtr}, ptr ${keyPtr.name}, ptr ${raw}, i32 ${depth}, i32 ${deepestType})`,
        );

        if (value.isListLiteral || value.isDirectCall || value.isTemp) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${raw})`);
        }
        continue;
      }

      if (value?.isStruct && value.type === "Map") {
        this.emit(
          `call void @zen_map_set_map(ptr ${parentMapPtr}, ptr ${keyPtr.name}, ptr ${raw})`,
        );

        if (value.isTemp) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${raw})`);
        }
        continue;
      }

      // SCALARS
      switch (value.type) {
        case "int":
          this.emit(
            `call void @zen_map_set_int(ptr ${parentMapPtr}, ptr ${keyPtr.name}, i32 ${raw})`,
          );
          break;

        case "bool":
          this.emit(
            `call void @zen_map_set_bool(ptr ${parentMapPtr}, ptr ${keyPtr.name}, i1 ${raw})`,
          );
          break;

        case "double":
          this.emit(
            `call void @zen_map_set_double(ptr ${parentMapPtr}, ptr ${keyPtr.name}, double ${raw})`,
          );
          break;

        case "string":
          this.emit(
            `call void @zen_map_set_string(ptr ${parentMapPtr}, ptr ${keyPtr.name}, ptr ${raw})`,
          );
          if (value.isTemp || value.isLiteral) {
            this.declareOneTime(
              "_zen_string_free",
              "declare void @_zen_string_free(ptr)",
            );
            this.emit(`call void @_zen_string_free(ptr ${raw})`);
          }
          break;

        case "long":
          this.emit(
            `call void @zen_map_set_long(ptr ${parentMapPtr}, ptr ${keyPtr.name}, i64 ${raw})`,
          );
          break;

        case "byte":
          this.emit(
            `call void @zen_map_set_byte(ptr ${parentMapPtr}, ptr ${keyPtr.name}, i8 ${raw})`,
          );
          break;

        default:
          this.emitError(
            "TypeError",
            `Unsupported Map type ${value.type}`,
            prop,
          );
      }
    }
  }

  castToPtr(value, node) {
    const type = value.type;
    const isList = value.isList;
    const isListAccess = value.isListAccess;
    const vptr = value.ptr;

    // already ptr-like
    if (
      type === "ptr" ||
      type === "string" ||
      type === "Map" ||
      type === "List" ||
      isList
    ) {
      return isListAccess ? value.addr : vptr;
    }

    // INT

    if (type === "int") {
      if (isListAccess) return value.addr;

      const box = this.newTemp();

      this.emitAlloca(box, "i32");

      this.emit(`store i32 ${vptr}, ptr ${box}`);

      return box;
    }

    // LONG

    if (type === "long") {
      if (isListAccess) return value.addr;

      const box = this.newTemp();

      this.emitAlloca(box, "i64");
      this.emit(`store i64 ${vptr}, ptr ${box}`);

      return box;
    }

    // BOOL

    if (type === "bool") {
      if (isListAccess) return value.addr;

      const box = this.newTemp();

      this.emitAlloca(box, "i1");

      this.emit(`store i1 ${vptr}, ptr ${box}`);

      return box;
    }

    // DOUBLE

    if (type === "double") {
      if (isListAccess) return value.addr;

      const box = this.newTemp();

      this.emitAlloca(box, "double");

      this.emit(`store double ${vptr}, ptr ${box}`);

      return box;
    }

    this.emitError("TypeError", `Cannot cast '${type}' to ptr`, node);
  }

  handleListProperty(listPtr, object, field, node) {
    const res = this.handleListPropertyImpl(listPtr, object, field, node);
    if (object?.isListLiteral || object?.isDirectCall || object?.isTemp) {
      this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
      this.emit(`call void @zen_release(ptr ${listPtr})`);
    }
    return res;
  }

  handleListPropertyImpl(listPtr, object, field, node) {
    const ARITY = { push: 1, removeAt: 1, contains: 1, indexOf: 1, remove: 1 };
    const need = ARITY[field];
    const got = node?.args?.length ?? 0;

    if (need !== undefined && got !== need) {
      this.emitError(
        "TypeError",
        `'${field}' expects ${need} argument, got ${got}`,
        node,
      );
    }

    switch (field) {
      case "length": {
        if (Array.isArray(node?.args)) {
          this.emitError(
            "TypeError",
            `'length' is a property, not a method — use '.length' without '()'`,
            node,
          );
        }

        const gep = this.newTemp();
        this.emit(
          `${gep} = getelementptr inbounds %ZenList, ptr ${listPtr}, i32 0, i32 1`,
        );

        const val = this.newTemp();
        this.emit(`${val} = load i32, ptr ${gep}`);

        return {
          ptr: val,
          type: "int",
          llvmType: "i32",
          local: [],
          global: [],
        };
      }

      case "capacity": {
        if (Array.isArray(node?.args)) {
          this.emitError(
            "TypeError",
            `'capacity' is a property, not a method — use '.capacity' without '()'`,
            node,
          );
        }
        const gep = this.newTemp();
        this.emit(
          `${gep} = getelementptr inbounds %ZenList, ptr ${listPtr}, i32 0, i32 2`,
        );

        const val = this.newTemp();
        this.emit(`${val} = load i32, ptr ${gep}`);

        return {
          ptr: val,
          type: "int",
          llvmType: "i32",
          local: [],
          global: [],
        };
      }

      case "push": {
        this.declareOneTime(
          "zen_list_push",
          "declare void @_zen_list_push(ptr, ptr)",
        );

        const deepestType = this.getDeepestGeneric(object.generic);
        const isStructElement = this.hasStruct(deepestType);

        // STRUCT LITERAL push({...})
        if (node.args[0]?.type === "STRUCT_LITERAL" && isStructElement) {
          const structPtr = this.emitStructLiteral(deepestType, node.args[0]);

          const elementStruct = this.getStruct(deepestType);
          const isOpaqueElement =
            elementStruct?.isOpaque || BUILTIN_STRUCT_ABI.includes(deepestType);

          if (!isOpaqueElement && structPtr.needsLoad) {
            const t = this.newTemp();
            this.emit(`${t} = load ptr, ptr ${structPtr.ptr}`);
            structPtr.ptr = t;
          }

          this.emit(
            `call void @_zen_list_push(ptr ${listPtr}, ptr ${structPtr.ptr})`,
          );
          return {
            ptr: null,
            type: "void",
            llvmType: "void",
            local: [],
            global: [],
          };
        }

        const arg = this.expr.handleExpression(node.args[0], false);

        if (this.hasStruct(arg.type)) {
          const struct = this.getStruct(arg.type);

          if (struct?.isBuiltin && struct?.isOpaque) {
            this.emitExpr(arg);
            let p = arg.ptr;
            if (!arg.needsLoad) {
              const tmp = this.newTemp();
              this.emitAlloca(tmp, "ptr");
              this.emit(`store ptr ${arg.ptr}, ptr ${tmp}`);
              p = tmp;
            }

            if (this.isArcHandle(arg.type) && !arg.isTemp) {
              const hv = this.newTemp();
              this.emit(`${hv} = load ptr, ptr ${p}`);
              this.retainPtr(hv);
            }
            this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`);
          } else {
            // list gets its own reference to the struct's strings/lists/handles
            if (!arg.isTemp) this.retainStructFields(arg.ptr, arg.type);
            this.emit(
              `call void @_zen_list_push(ptr ${listPtr}, ptr ${arg.ptr})`,
            );
          }

          return {
            ptr: null,
            type: "void",
            llvmType: "void",
            local: [],
            global: [],
          };
        }

        let expType = object?.generic?.generic?.type;

        if (expType === "List") {
          const expArgType = arg?.isList === true ? "List" : arg?.type;
          if (expArgType !== "List") {
            this.emitError(
              "TypeError",
              `'${node.object.name}.push' expects a List element, got '${expArgType}'`,
              node.args[0],
            );
          }
        } else {
          const expArgType = arg?.isList === true ? "List" : arg?.type;
          if (expArgType !== expType) {
            this.emitError(
              "TypeError",
              `'${node.object.name}.push' expects type '${expType}', got '${expArgType}'`,
              node.args[0],
            );
          }
        }

        this.emitExpr(arg);

        const llvmType = this.getListElementLLVM(object.generic);
        const tmp = this.newTemp();
        this.emitAlloca(tmp, llvmType);

        let t;
        if (arg.needsLoad) {
          t = this.newTemp();
          this.emit(`${t} = load ${llvmType}, ptr ${arg.ptr}`);
        } else {
          t = arg.ptr;
        }

        if ((arg.isVarRef || arg.isListAccess) && (arg.isList || arg.type === "string")) {
          this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
          this.emit(`call void @zen_retain(ptr ${t})`);
        }

        this.emit(`store ${llvmType} ${t}, ptr ${tmp}`);
        this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`);

        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "pop": {
        this.declareOneTime(
          "zen_list_pop",
          "declare void @_zen_list_pop(ptr, ptr)",
        );

        const type = this.getDeepestGeneric(object.generic);

        const isStruct = this.hasStruct(type);

        const unwrapGeneric = (g) => {
          if (!g || g.type !== "List") return null;
          return g.generic;
        };

        const nextGeneric = unwrapGeneric(object.generic);
        const isNestedList = nextGeneric?.type === "List";

        // STRUCT — out ptr IS the struct ptr (heap/caller-allocated, no extra alloca needed)
        if (isStruct) {
          /*
          this.declareOneTime("malloc", "declare ptr @malloc(i64)");
          const size = this.sizeOf(type);
          const out = this.newTemp();
          this.emit(`${out} = call ptr @malloc(i64 ${size})`);
*/

          const out = this.newTemp();
          this.emitAlloca(out, `%${type}`);

          this.emit(`call void @_zen_list_pop(ptr ${listPtr}, ptr ${out})`);

          return {
            ptr: out,
            type,
            llvmType: "ptr",
            local: [],
            global: [],
            isTemp: true,
            isStruct: true,
            isListAccess: true,
            needsLoad: false,
          };
        }

        // LIST (nested list popped out) — out is a ptr slot holding the inner list ptr
        if (isNestedList) {
          const out = this.newTemp();
          this.emitAlloca(out, "ptr");

          this.emit(`call void @_zen_list_pop(ptr ${listPtr}, ptr ${out})`);

          const val = this.newTemp();
          this.emit(`${val} = load ptr, ptr ${out}`);

          return {
            ptr: val,
            type,
            llvmType: "ptr",
            local: [],
            global: [],
            isList: true,
            isTemp: true,
            generic: nextGeneric,
            needsLoad: false,
          };
        }

        // PRIMITIVE
        const llvmType = this.getListElementLLVM(object.generic);

        const out = this.newTemp();
        this.emitAlloca(out, llvmType);

        this.emit(`call void @_zen_list_pop(ptr ${listPtr}, ptr ${out})`);

        const val = this.newTemp();
        this.emit(`${val} = load ${llvmType}, ptr ${out}`);

        return {
          ptr: val,
          type,
          llvmType,
          local: [],
          global: [],
          isList: false,
          isTemp: type === "string",
          generic: null,
        };
      }

      case "removeAt": {
        this.declareOneTime(
          "zen_list_remove",
          "declare void @_zen_list_remove(ptr, i32)",
        );

        const index = this.expr.handleExpression(node.args[0]);

        const invalidIndex = index.type !== "int" || index.isList;

        if (invalidIndex) {
          this.emitError(
            "TypeError",
            `List '${node.object.name}' index must be of type 'int'`,
            node.args[0],
          );
        }

        this.emitExpr(index);

        this.emit(
          `call void @_zen_list_remove(ptr ${listPtr}, i32 ${index.ptr})`,
        );

        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "clear": {
        this.declareOneTime(
          "zen_list_clear",
          "declare void @_zen_list_clear(ptr)",
        );

        this.emit(`call void @_zen_list_clear(ptr ${listPtr})`);
        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "contains": {
        const expType = object?.generic?.generic?.type;

        const allowed =
          expType === "int" ||
          expType === "double" ||
          expType === "bool" ||
          expType === "string";

        if (!allowed) {
          this.emitError(
            "TypeError",
            `'contains' is currently only supported for List<int>, List<double>, List<bool>, and List<string>. Got List<${expType}>`,
            node.args[0],
          );
        }

        const isStringElement = expType === "string";
        const fnName = isStringElement
          ? "_zen_list_contains_string"
          : "_zen_list_contains_primitive";

        this.declareOneTime(fnName, `declare i1 @${fnName}(ptr, ptr)`);

        const arg = this.expr.handleExpression(node.args[0]);

        const expArgType = arg?.isList === true ? "List" : arg?.type;
        if (expArgType !== expType) {
          this.emitError(
            "TypeError",
            `'${node.object.name}.contains' expects type '${expType}', got '${expArgType}'`,
            node.args[0],
          );
        }

        this.emitExpr(arg);

        const llvmType = this.getListElementLLVM(object.generic);

        const tmp = this.newTemp();
        this.emitAlloca(tmp, llvmType);

        let ptr;
        if (arg.needsLoad) {
          const t = this.newTemp();
          this.emit(`${t} = load ${llvmType}, ptr ${arg.ptr}`);
          ptr = t;
        } else {
          ptr = arg.ptr;
        }

        this.emit(`store ${llvmType} ${ptr}, ptr ${tmp}`);

        const val = this.newTemp();
        this.emit(`${val} = call i1 @${fnName}(ptr ${listPtr}, ptr ${tmp})`);

        if (expType === "string" && (arg.isTemp || arg.kind === "literal")) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${ptr})`);
        }

        return {
          ptr: val,
          type: "bool",
          llvmType: "i1",
          local: [],
          global: [],
        };
      }

      case "indexOf": {
        const expType = object.generic.generic.type;

        const allowed =
          expType === "int" ||
          expType === "double" ||
          expType === "bool" ||
          expType === "string";

        if (!allowed) {
          this.emitError(
            "TypeError",
            `'indexOf' is currently only supported for List<int>, List<double>, List<bool>, and List<string>. Got List<${expType}>`,
            node.args[0],
          );
        }

        const isStringElement = expType === "string";
        const fnName = isStringElement
          ? "_zen_list_indexOf_string"
          : "_zen_list_indexOf_primitive";

        this.declareOneTime(fnName, `declare i32 @${fnName}(ptr, ptr)`);

        const arg = this.expr.handleExpression(node.args[0]);

        const expArgType = arg?.isList === true ? "List" : arg?.type;
        if (expArgType !== expType) {
          this.emitError(
            "TypeError",
            `'${node.object.name}.indexOf' expects type '${expType}', got '${expArgType}'`,
            node.args[0],
          );
        }

        this.emitExpr(arg);

        const llvmType = this.getListElementLLVM(object.generic);

        const tmp = this.newTemp();
        this.emitAlloca(tmp, llvmType);

        let ptr;
        if (arg.needsLoad) {
          const t = this.newTemp();
          this.emit(`${t} = load ${llvmType}, ptr ${arg.ptr}`);
          ptr = t;
        } else {
          ptr = arg.ptr;
        }

        this.emit(`store ${llvmType} ${ptr}, ptr ${tmp}`);

        const val = this.newTemp();
        this.emit(`${val} = call i32 @${fnName}(ptr ${listPtr}, ptr ${tmp})`);

        if (expType === "string" && (arg.isTemp || arg.kind === "literal")) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${ptr})`);
        }

        return {
          ptr: val,
          type: "int",
          llvmType: "i32",
          local: [],
          global: [],
        };
      }

      case "join": {
        const immediateType = object.generic?.generic?.type;

        if (immediateType !== "string") {
          this.emitError(
            "TypeError",
            `'join' is only supported for flat List<string>, got List<${immediateType}>`,
            node.args[0],
          );
        }

        const elemType = this.getDeepestGeneric(object.generic);

        // already correctly blocks non-string (which also covers structs implicitly)
        if (elemType !== "string") {
          this.emitError(
            "TypeError",
            `'join' is only supported for List<string>`,
            node,
          );
        }

        this.declareOneTime(
          "zen_list_join",
          "declare ptr @_zen_list_join(ptr, ptr)",
        );

        const sepNode = node.args?.[0];

        let sepPtr;
        let sepTemp = null;
        if (sepNode) {
          const sep = this.expr.handleExpression(sepNode);

          if (sep.type !== "string") {
            this.emitError(
              "TypeError",
              `'join' separator must be string`,
              sepNode,
            );
          }

          this.emitExpr(sep);
          sepPtr = sep.ptr;
          if (sep.isTemp || sep.kind === "literal") sepTemp = sep.ptr;
        } else {
          sepPtr = this.newGlobalStringEmit("").name;
          sepTemp = sepPtr;
        }

        const val = this.newTemp();

        this.emit(
          `${val} = call ptr @_zen_list_join(ptr ${listPtr}, ptr ${sepPtr})`,
        );

        if (sepTemp) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${sepTemp})`);
        }

        return {
          ptr: val,
          type: "string",
          llvmType: "ptr",
          local: [],
          global: [],
          isTemp: true,
        };
      }

      case "remove": {
        const expType = object.generic?.generic?.type;

        const allowed =
          expType === "byte" ||
          expType === "int" ||
          expType === "long" ||
          expType === "double" ||
          expType === "bool" ||
          expType === "string";

        if (!allowed) {
          this.emitError(
            "TypeError",
            `'remove' is currently only supported for List<byte>, List<int>, List<long>, List<double>, List<bool>, and List<string>. Got List<${expType}>`,
            node.args[0],
          );
        }

        const fnName =
          expType === "byte"
            ? "_zen_list_remove_byte"
            : expType === "int"
              ? "_zen_list_remove_int"
              : expType === "long"
                ? "_zen_list_remove_long"
                : expType === "double"
                  ? "_zen_list_remove_double"
                  : expType === "bool"
                    ? "_zen_list_remove_bool"
                    : "_zen_list_remove_string";

        const llvmType =
          expType === "byte"
            ? "i8"
            : expType === "int"
              ? "i32"
              : expType === "long"
                ? "i64"
                : expType === "double"
                  ? "double"
                  : expType === "bool"
                    ? "i1"
                    : "ptr";

        this.declareOneTime(
          fnName,
          `declare void @${fnName}(ptr, ${llvmType})`,
        );

        const arg = this.expr.handleExpression(node.args[0]);

        const argType = arg?.isList === true ? "List" : arg?.type;

        if (argType !== expType) {
          this.emitError(
            "TypeError",
            `'${node.object.name}.remove' expects type '${expType}', got '${argType}'`,
            node.args[0],
          );
        }

        this.emitExpr(arg);

        let value = arg.ptr;

        if (arg.needsLoad) {
          const loaded = this.newTemp();

          this.emit(`${loaded} = load ${llvmType}, ptr ${arg.ptr}`);

          value = loaded;
        }

        this.emit(`call void @${fnName}(ptr ${listPtr}, ${llvmType} ${value})`);

        if (expType === "string" && (arg.isTemp || arg.kind === "literal")) {
          this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
          this.emit(`call void @zen_release(ptr ${value})`);
        }

        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "reverse": {
        this.declareOneTime(
          "zen_list_reverse",
          "declare void @_zen_list_reverse(ptr)",
        );

        this.emit(`call void @_zen_list_reverse(ptr ${listPtr})`);

        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "sort": {
        const expType = object.generic?.generic?.type;

        if (
          expType !== "byte" &&
          expType !== "int" &&
          expType !== "long" &&
          expType !== "double" &&
          expType !== "string"
        ) {
          this.emitError(
            "TypeError",
            `'sort' is only supported for List<byte>, List<int>, List<long>, List<double>, and List<string>. Got List<${expType}>`,
            node,
          );
        }

        const fnName =
          expType === "byte"
            ? "_zen_list_sort_byte"
            : expType === "int"
              ? "_zen_list_sort_int"
              : expType === "long"
                ? "_zen_list_sort_long"
                : expType === "double"
                  ? "_zen_list_sort_double"
                  : "_zen_list_sort_string";

        this.declareOneTime(fnName, `declare void @${fnName}(ptr)`);

        this.emit(`call void @${fnName}(ptr ${listPtr})`);

        return {
          ptr: null,
          type: "void",
          llvmType: "void",
          local: [],
          global: [],
        };
      }

      case "sum": {
        const expType = object.generic?.generic?.type;

        if (
          expType !== "byte" &&
          expType !== "int" &&
          expType !== "long" &&
          expType !== "double"
        ) {
          this.emitError(
            "TypeError",
            `'sum' is only supported for List<byte>, List<int>, List<long>, and List<double>. Got List<${expType}>`,
            node,
          );
        }

        const fnName =
          expType === "byte"
            ? "_zen_list_sum_byte"
            : expType === "int"
              ? "_zen_list_sum_int"
              : expType === "long"
                ? "_zen_list_sum_long"
                : "_zen_list_sum_double";

        const llvmType =
          expType === "byte"
            ? "i8"
            : expType === "int"
              ? "i32"
              : expType === "long"
                ? "i64"
                : "double";

        this.declareOneTime(fnName, `declare ${llvmType} @${fnName}(ptr)`);

        const val = this.newTemp();

        this.emit(`${val} = call ${llvmType} @${fnName}(ptr ${listPtr})`);

        return {
          ptr: val,
          type: expType,
          llvmType,
          local: [],
          global: [],
        };
      }

      case "avg": {
        const expType = object.generic?.generic?.type;

        if (
          expType !== "byte" &&
          expType !== "int" &&
          expType !== "long" &&
          expType !== "double"
        ) {
          this.emitError(
            "TypeError",
            `'avg' is only supported for List<byte>, List<int>, List<long>, and List<double>. Got List<${expType}>`,
            node,
          );
        }

        const fnName =
          expType === "byte"
            ? "_zen_list_avg_byte"
            : expType === "int"
              ? "_zen_list_avg_int"
              : expType === "long"
                ? "_zen_list_avg_long"
                : "_zen_list_avg_double";

        this.declareOneTime(fnName, `declare double @${fnName}(ptr)`);

        const val = this.newTemp();

        this.emit(`${val} = call double @${fnName}(ptr ${listPtr})`);

        return {
          ptr: val,
          type: "double",
          llvmType: "double",
          local: [],
          global: [],
        };
      }

      case "flat": {
        if (node.args && node.args.length > 0) {
          this.emitError("ArgumentError", `'flat' takes no arguments`, node);
        }

        if (object.generic?.generic?.type !== "List") {
          this.emitError(
            "TypeError",
            `'flat' is only supported for nested lists like List<List<T>>`,
            node,
          );
        }

        let depth = 0;
        let g = object.generic;
        while (g && g.type === "List") {
          depth++;
          g = g.generic;
        }

        const leaf = this.getDeepestGeneric(object.generic);
        const isString = leaf === "string" ? 1 : 0;

        let elemSize = 8;
        if (this.hasStruct(leaf)) {
          elemSize = this.sizeOf(leaf);
        } else if (leaf === "byte" || leaf === "bool") {
          elemSize = 1;
        } else if (leaf === "int") {
          elemSize = 4;
        }

        this.declareOneTime(
          "zen_list_flat",
          "declare ptr @_zen_list_flat(ptr, i64, i32, i32)",
        );

        const val = this.newTemp();
        this.emit(
          `${val} = call ptr @_zen_list_flat(ptr ${listPtr}, i64 ${elemSize}, i32 ${depth}, i32 ${isString})`,
        );

        return {
          ptr: val,
          type: leaf,
          llvmType: "ptr",
          local: [],
          global: [],
          isList: true,
          generic: { type: "List", generic: { type: leaf } },
          isDirectCall: true,
          needsLoad: false,
        };
      }

      default:
        this.emitError(
          "TypeError",
          Array.isArray(node?.args)
            ? `List has no method .${field}()`
            : `List has no property .${field}`,
          node,
        );
    }
  }

  isNestedList(generic) {
    return generic?.type === "List" && generic?.generic?.type === "List";
  }

  normalizeCompound(node) {
    if (!node || typeof node !== "object") return node;

    for (const key in node) {
      if (node[key] && typeof node[key] === "object") {
        node[key] = this.normalizeCompound(node[key]);
      }
    }

    if (node.type === "ASSIGNMENT") {
      const op = node.operator;
      if (op !== "=") {
        const binaryOp = op[0];
        node.value = {
          type: "BINARY_EXPRESSION",
          operator: binaryOp,
          left: { type: "variable", name: node.name },
          right: node.value,
        };
        node.operator = "=";
      }
    } else if (node.type === "MEMBER_ASSIGNMENT") {
      const op = node.operator;
      if (op !== "=") {
        const binaryOp = op[0];
        node.value = {
          type: "BINARY_EXPRESSION",
          operator: binaryOp,
          left: {
            type: "MEMBER_ACCESS",
            object: node.object,
            field: node.field,
            line: node.object.line,
            column: node.object.column,
          },
          right: node.value,
        };
        node.operator = "=";
      }
    } else if (node.type === "ARRAY_ACCESS" && COMPOUND_OPERATORS.includes(node.operator)) {
      const hasSideEffect = (n) =>
        !!n && typeof n === "object" &&
        (n.type === "CALL" ||
          (n.type === "MEMBER_ACCESS" && !!n.args) ||
          (n.type === "UNARY_EXPRESSION" && ["++", "--"].includes(n.operator)) ||
          Object.values(n).some(hasSideEffect));

      if (hasSideEffect(node.array) || hasSideEffect(node.index)) {
        this.emitError(
          "SyntaxError",
          `'${node.operator}' cannot be used when the index has a call or ++/--; store it in a variable first`,
          node,
        );
      }

      node.value = {
        type: "BINARY_EXPRESSION",
        operator: node.operator[0],
        left: {
          type: "ARRAY_ACCESS",
          array: node.array,
          index: node.index,
          line: node.line,
          column: node.column,
        },
        right: node.value,
      };
      node.operator = "=";
    }

    return node;
  }

  normalizeUpdateToExpr(update) {
    if (update.type === "UNARY_EXPRESSION") {
      const op = update.operator === "++" ? "+" : "-";
      return {
        type: "ASSIGNMENT",
        name: update.argument.name,
        operator: "=",
        value: {
          type: "BINARY_EXPRESSION",
          left: {
            type: "variable",
            name: update.argument.name,
          },
          operator: op,
          right: {
            type: "int",
            value: 1,
          },
        },
      };
    }

    if (update.type === "ASSIGNMENT" && update.operator) {
      if (COMPOUND_OPERATORS.includes(update.operator)) {
        return this.normalizeCompound(update);
      }
      // plain i = expr is already an assignment, so pass through
      return update;
    }

    this.emitError("SyntaxError", `Invalid update expression in loop`, update);
  }

  getDeepestGeneric(generic) {
    let cur = generic;

    while (cur?.generic) {
      cur = cur.generic;
    }

    return cur?.type || null;
  }

  constEval(node, context) {
    if (node.type === "int") return Number(node.value);

    if (this.enums.has(node?.object?.name)) {
      const field = node.field;
      const e = this.enums.get(node.object.name).members.has(field);
      if (e) {
        return Number(this.enums.get(node.object.name).members.get(field));
      } else {
        this.emitError(
          "ReferenceError",
          `enum '${node.object.name}' does't have member '${field}'`,
          node,
        );
      }
    }

    if (node.type === "BINARY_EXPRESSION") {
      const l = this.constEval(node.left, context);
      const r = this.constEval(node.right, context);

      if (typeof l === "number" && typeof r === "number") {
        switch (node.operator) {
          case "+":
            return l + r;
          case "-":
            return l - r;
          case "*":
            return l * r;
          case "/":
            return Math.floor(l / r);
        }
      }
    }

    if (node.type === "variable") {
      const ref = this.getVar(node.name);

      if (!ref?.isCompileConstant) {
        this.emitError(
          "ArrayError",
          "array size must be a compile-time constant",
          node,
        );
      }

      return Number(ref.value);
    }

    this.emitError(
      "ConstError",
      `Cannot use a non-constant expression in '${context}'`,
      node,
    );
  }

  generateScreenString(typeInfo) {
    if (!typeInfo) {
      return "unknown";
    }

    if (typeInfo.type !== "List") {
      return typeInfo.type;
    }

    const inner = this.generateScreenString(typeInfo.generic);

    return `List<${inner}>`;
  }

  lastEmit() {
    const body = this.getActiveFunction()?.body;
    if (!body) return "";
    const last = body[body.length - 1];
    return last?.trim() ?? "";
  }

  hasTerminator() {
    const last = this.lastEmit();
    return (
      last.startsWith("ret ") ||
      last.startsWith("br ") ||
      last === "unreachable"
    );
  }

  getGenericTypeName(generic) {
    if (!generic) return "?";
    if (generic.type === "List") {
      return `List<${this.getGenericTypeName(generic.generic)}>`;
    }
    return generic.type;
  }

  emitNestedListLiteral(arrayNode, elementGeneric, fullGeneric, ctx = null) {
    this.declareOneTime(
      "ZenList",
      "%ZenList = type { ptr, i32, i32, i64, i32, i32 }",
    );
    this.declareOneTime("zen_list_new", "declare ptr @_zen_list_new(i64)");
    this.declareOneTime(
      "zen_list_push",
      "declare ptr @_zen_list_push(ptr, ptr)",
    );

    const typeName = this.getGenericTypeName(fullGeneric);
    const where = ctx
      ? `field '${ctx.fieldName}' of type '${typeName}' in struct '${ctx.structName}'`
      : `list of type '${typeName}'`;

    const elemType = elementGeneric?.generic;
    if (!elemType) {
      this.emitError("TypeError", `Invalid list type for ${where}`, arrayNode);
    }

    const isNestedList = elemType.type === "List";
    const elementSize =
      isNestedList || elemType.type === "Map" ? 8 : this.sizeOf(elemType.type);

    const listPtr = this.newTemp();
    this.emit(`${listPtr} = call ptr @_zen_list_new(i64 ${elementSize})`);

    this.declareOneTime(
      "zen_list_set_meta",
      "declare void @_zen_list_set_meta(ptr, i32, i32)",
    );
    /*
    this.emit(
      `call void @_zen_list_set_meta(ptr ${listPtr}, i32 ${this.getListDepth(elementGeneric)}, i32 ${this.getListTypeCode(this.getDeepestGeneric(elementGeneric))})`,
    );*/

    this.emitListMeta(
      listPtr,
      this.getListDepth(elementGeneric),
      this.getDeepestGeneric(elementGeneric),
    );

    const pushPtrValue = (valuePtr) => {
      const tmp = this.newTemp();
      this.emitAlloca(tmp, "ptr");
      this.emit(`store ptr ${valuePtr}, ptr ${tmp}`);
      this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`);
    };

    for (const el of arrayNode.elements) {
      // ---- inner list ----
      if (el.type === "ARRAY") {
        if (!isNestedList) {
          this.emitError("TypeError", `Cannot assign list to ${where}`, el);
        }
        const innerListPtr = this.emitNestedListLiteral(
          el,
          elemType,
          fullGeneric,
          ctx,
        );
        pushPtrValue(innerListPtr);
        continue;
      }

      // ---- struct literal ----
      if (el.type === "STRUCT_LITERAL") {
        if (isNestedList || !this.hasStruct(elemType.type)) {
          this.emitError("TypeError", `Cannot assign struct to ${where}`, el);
        }
        const inner = this.emitStructLiteral(elemType.type, el);
        let innerPtr = inner.ptr;
        if (inner.needsLoad) {
          const t = this.newTemp();
          this.emit(`${t} = load ptr, ptr ${innerPtr}`);
          innerPtr = t;
        }
        this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${innerPtr})`);
        continue;
      }

      //  scalar or exp
      const expr = this.expr.handleExpression(el);
      if (isNestedList || expr.type !== elemType.type) {
        this.emitError(
          "TypeError",
          `Cannot assign list element of type '${expr.type}' to ${where}`,
          el,
        );
      }
      this.emitExpr(expr);
      const tmp = this.newTemp();
      this.emitAlloca(tmp, expr.llvmType);
      this.emit(`store ${expr.llvmType} ${expr.ptr}, ptr ${tmp}`);
      this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`);
    }

    return listPtr;
  }

  storeHandle(addr, val) {
    const old = this.newTemp();
    this.emit(`${old} = load ptr, ptr ${addr}`);
    this.emit(`store ptr ${val}, ptr ${addr}`);
    this.releasePtr(old);
  }

  emitStructLiteral(
    structName,
    mapLiteralNode,
    globalScope = false,
    existingPtr = null,
  ) {
    if (mapLiteralNode?.typeName && mapLiteralNode.typeName !== structName) {
      this.emitError(
        "TypeError",
        `Cannot use '${mapLiteralNode.typeName}' literal where '${structName}' is expected`,
        mapLiteralNode,
      );
    }
    if (structName === "Map") {
      return this.emitMapLiteral(mapLiteralNode, globalScope);
    }

    const llvmType = `%${structName}`;
    const structInfo = this.getStruct(structName, mapLiteralNode);

    let structPtr;
    if (existingPtr) {
      structPtr = existingPtr;
    } else if (globalScope) {
      structPtr = this.newGlobalTemp();
      this.globals.push(`${structPtr} = global ${llvmType} zeroinitializer`);
    } else {
      structPtr = this.newTemp();
      this.emitAlloca(structPtr, llvmType);
      this.emit(`store ${llvmType} zeroinitializer, ptr ${structPtr}`);
      this.applyFieldInitializers(structPtr, structName, structInfo);
    }

    const seen = new Set();

    for (const prop of mapLiteralNode.properties) {
      const field = structInfo.layout.find((f) => f.name === prop.key);

      if (!field) {
        this.emitError(
          "ReferenceError",
          `Unknown field '${prop.key}' in struct '${structName}'`,
          mapLiteralNode,
        );
      }

      if (seen.has(prop.key)) {
        this.emitError(
          "ReferenceError",
          `Duplicate field '${prop.key}' in struct literal '${structName}'`,
          prop.value,
        );
      }
      seen.add(prop.key);

      const value = prop.value;
      const isListField = !!field.isList || field.generic?.type === "List";
      const fieldTypeName = isListField
        ? this.getGenericTypeName(field.generic)
        : field.type;
      const where = `field '${prop.key}' of type '${fieldTypeName}' in struct '${structName}'`;

      const fieldPtr = this.newTemp();
      this.emit(
        `${fieldPtr} = getelementptr inbounds ${llvmType}, ptr ${structPtr}, i32 0, i32 ${field.index}`,
      );

      // [ ... ]
      if (value.type === "ARRAY") {
        if (!isListField) {
          this.emitError("TypeError", `Cannot assign list to ${where}`, value);
        }
        const listPtr = this.emitNestedListLiteral(
          value,
          field.generic,
          field.generic,
          { structName, fieldName: prop.key },
        );

        const oldList = this.newTemp();
        this.emit(`${oldList} = load ptr, ptr ${fieldPtr}`);
        this.emit(`store ptr ${listPtr}, ptr ${fieldPtr}`);
        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        this.emit(`call void @zen_release(ptr ${oldList})`);
        continue;
      }

      // { ... }
      if (value.type === "STRUCT_LITERAL") {
        if (isListField) {
          this.emitError(
            "TypeError",
            `Cannot assign struct to ${where}`,
            value,
          );
        }

        // Map field will always go through emitMapLiteral
        if (field.type === "Map") {
          const res = this.emitMapLiteral(value, false);
          let mapPtr = typeof res === "string" ? res : res.ptr;
          if (res && res.needsLoad) {
            const t = this.newTemp();
            this.emit(`${t} = load ptr, ptr ${mapPtr}`);
            mapPtr = t;
          }
          this.emit(`store ptr ${mapPtr}, ptr ${fieldPtr}`);
          continue;
        }

        if (!this.hasStruct(field.type)) {
          this.emitError(
            "TypeError",
            `Cannot assign struct to ${where}`,
            value,
          );
        }

        // build nested struct in place
        this.emitStructLiteral(field.type, value, false, fieldPtr);
        continue;
      }

      const expr = this.expr.handleExpression(value, false, structName);

      if (isListField && !expr.isList) {
        this.emitError(
          "TypeError",
          `Cannot assign type '${expr.type}' to ${where}`,
          value,
        );
      }

      if (!isListField && field.type !== "Ptr" && expr.isList) {
        this.emitError("TypeError", `Cannot assign list to ${where}`, value);
      }

      if (expr.type !== field.type) {
        this.emitError(
          "TypeError",
          `Cannot assign type '${expr.type}' to ${where}`,
          value,
        );
      }

      if (isListField && expr.generic) {
        const expDepth = this.getListDepth(field.generic);
        const gotDepth = this.getListDepth(expr.generic);
        if (expDepth !== gotDepth) {
          this.emitError(
            "TypeError",
            `Cannot assign type '${this.getGenericTypeName(expr.generic)}' to ${where}`,
            value,
          );
        }
      }

      this.emitExpr(expr);

      if (!isListField && field.type !== "Ptr" && this.hasStruct(field.type)) {
        if (this.isArcHandle(field.type)) {
          let hv = expr.ptr;
          if (expr.needsLoad) {
            hv = this.newTemp();
            this.emit(`${hv} = load ptr, ptr ${expr.ptr}`);
          }
          if (!expr.isTemp) this.retainPtr(hv);
          const oldF = this.newTemp();
          this.emit(`${oldF} = load ptr, ptr ${fieldPtr}`);
          this.emit(`store ptr ${hv}, ptr ${fieldPtr}`);
          this.releasePtr(oldF);
          continue;
        }
        this.declareOneTime(
          "llvm.memcpy.p0.p0.i64",
          "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
        );
        const size = this.sizeOf(field.type);
        if (!expr.isTemp) this.retainStructFields(expr.ptr, field.type);
        this.releaseStructFields(fieldPtr, field.type);
        this.emit(
          `call void @llvm.memcpy.p0.p0.i64(ptr ${fieldPtr}, ptr ${expr.ptr}, i64 ${size}, i1 false)`,
        );
        continue;
      }

      // scalar or ptr
      let rhsPtr = expr.ptr;
      if (expr.isList && expr.needsLoad) {
        rhsPtr = this.newTemp();
        this.emit(`${rhsPtr} = load ptr, ptr ${expr.ptr}`);
      }

      if (!isListField && field.type === "string") {
        if (expr.isVarRef) {
          this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
          this.emit(`call void @zen_retain(ptr ${rhsPtr})`);
        }
        const old = this.newTemp();
        this.emit(`${old} = load ptr, ptr ${fieldPtr}`);
        this.emit(`store ptr ${rhsPtr}, ptr ${fieldPtr}`);
        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        this.emit(`call void @zen_release(ptr ${old})`);
        continue;
      }

      if (isListField) {
        if (!(expr.isListLiteral || expr.isDirectCall || expr.isTemp)) {
          this.declareOneTime("zen_retain", "declare void @zen_retain(ptr)");
          this.emit(`call void @zen_retain(ptr ${rhsPtr})`);
        }
        const oldL = this.newTemp();
        this.emit(`${oldL} = load ptr, ptr ${fieldPtr}`);
        this.emit(`store ptr ${rhsPtr}, ptr ${fieldPtr}`);
        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        this.emit(`call void @zen_release(ptr ${oldL})`);
        continue;
      }

      this.emit(`store ${field.llvmType} ${rhsPtr}, ptr ${fieldPtr}`);
    }

    return { ptr: structPtr, needsLoad: false };
  }

  loadFile(source, node) {
    if (!source) {
      this.emitError("ModuleError", "Missing module source", node);
    }

    if (source.endsWith(".zen")) {
      return this.safeReadFile(source);
    }

    const packageDir = path.join(os.homedir(), ".zen_packages", source);

    if (!fs.existsSync(packageDir)) {
      this.emitError("ModuleError", `Package '${source}' not found`, node);
    }

    const manifestPath = path.join(packageDir, "zen.json");

    if (!fs.existsSync(manifestPath)) {
      this.emitError(
        "ModuleError",
        `Package '${source}' missing zen.json`,
        node,
      );
    }

    let manifest;
    try {
      manifest = JSON.parse(fs.readFileSync(manifestPath, "utf8"));
    } catch {
      this.emitError("ModuleError", `Invalid zen.json in '${source}'`, node);
    }

    if (!manifest.bin) {
      this.emitError(
        "ModuleError",
        `Package '${source}' missing bin entry`,
        node,
      );
    }

    const entryFile = path.join(packageDir, manifest.bin);

    if (!fs.existsSync(entryFile)) {
      this.emitError(
        "ModuleError",
        `Entry file not found in '${source}'`,
        node,
      );
    }

    return this.safeReadFile(entryFile);
  }

  getModuleNativeDir(source) {
    if (source.endsWith(".zen")) {
      return path.dirname(path.resolve(source));
    }

    return path.join(os.homedir(), ".zen_packages", source);
  }

  registerBuiltInStructs(
    name,
    fields = [],
    methods = {},
    needSize = false,
    builtinSize = null,
    builtinAlign = null,
  ) {
    const layout = [];
    const fieldMap = {};
    const llvmFields = [];

    for (let i = 0; i < fields.length; i++) {
      const f = fields[i];

      const llvmType = this.getLLVMType(f.type);

      layout.push({
        name: f.name,
        type: f.type,
        llvmType,
        index: i,
        isList: false,
        generic: null,
        dimensions: [],
      });

      fieldMap[f.name] = i;
      llvmFields.push(llvmType);
    }

    if (needSize) {
      this.globals.push(`%${name} = type { ptr }`);
    } else if (methods.opaque) {
      this.globals.push(`%${name} = type opaque`);
    } else {
      this.globals.push(`%${name} = type { ${llvmFields.join(", ")} }`);
    }

    this.setStruct(name, {
      isBuiltin: true,
      isGlobal: true,
      isOpaque: methods.opaque,
      layout,
      fieldMap,
      size: fields.length,
      byteSize: builtinSize,
      align: builtinAlign,
      methods,
    });

    if (builtinSize === null) {
      this.getStruct(name).byteSize = this.sizeOf(name);
    }
    if (builtinAlign === null) {
      this.getStruct(name).align = this.alignOf(name);
    }
  }

  initBuiltInStructs() {
    this.registerBuiltInStructs("HttpServer", [], { opaque: true });

    this.registerBuiltInStructs("HttpRequest", [], { opaque: true });

    this.registerBuiltInStructs("HttpResponse", [], { opaque: true });

    this.registerBuiltInStructs("Json", [], { opaque: true });

    this.registerBuiltInStructs("JsonArray", [], { opaque: true });

    this.registerBuiltInStructs("JsonObject", [], { opaque: true });

    this.registerBuiltInStructs("Ptr", [], { opaque: true }, true);

    this.registerBuiltInStructs("Map", [], { opaque: true });

    this.registerBuiltInStructs("Tcp", [], { opaque: true });

    this.registerBuiltInStructs("TcpServer", [], { opaque: true });
  }

  allocStructStorage(
    node,
    structInfo,
    structName,
    globalScope,
    allocate = true,
  ) {
    // speacial case for Map

    if (structName === "Map") {
      this.declareOneTime("zen_map_new", "declare ptr @_zen_map_new()");

      if (globalScope) {
        const ptr = this.newGlobalTemp();
        this.globals.push(`${ptr} = global ptr null`);

        const map = this.newTemp();
        this.emit(`${map} = call ptr @_zen_map_new()`);
        this.emit(`store ptr ${map}, ptr ${ptr}`);

        return ptr;
      }

      const ptr = this.newTemp();
      this.emitAlloca(ptr, "ptr");

      if (allocate) {
        const map = this.newTemp();
        this.emit(`${map} = call ptr @_zen_map_new()`);
        this.emit(`store ptr ${map}, ptr ${ptr}`);
      }

      return ptr;
    }

    const isOpaque = structInfo.isBuiltin && structInfo.isOpaque;
    const llvmType = isOpaque ? "ptr" : `%${structName}`;
    const initVal = isOpaque ? "null" : "zeroinitializer";

    if (globalScope) {
      const ptr = this.newGlobalTemp();
      this.globals.push(`${ptr} = global ${llvmType} ${initVal}`);
      return ptr;
    }

    this.guardStackOp(`STRUCT_INSTANCE - ${structName}`, node);
    const ptr = this.newTemp();
    this.emitAlloca(ptr, llvmType);
    if (isOpaque) {
      this.emit(`store ptr null, ptr ${ptr}`);
    } else {
      this.emit(`store ${llvmType} zeroinitializer, ptr ${ptr}`);
    }
    return ptr;
  }

  handleBuiltinStructMethod(
    structName,
    methodName,
    object,
    basePtr,
    node,
    obj,
    fieldAddr = null,
  ) {
    const method = BUILTIN_STRUCT_METHODS?.[structName]?.[methodName];

    if (!method) {
      this.emitError(
        "ReferenceError",
        `'${structName}' has no method '${methodName}()'`,
        node,
      );
    }

    const args = node.args ?? [];

    if (args.length !== method.args.length) {
      this.emitError(
        "ArgumentError",
        `'${structName}.${methodName}()' expects ${method.args.length} argument(s), got ${args.length}`,
        node,
      );
    }

    const llvmArgs = [];
    const llvmArgTypes = [];
    const argExprs = [];

    const local = [];
    const global = [];
    const tempStrArgs = [];

    for (let i = 0; i < args.length; i++) {
      if (args[i].type === "STRUCT_LITERAL") {
        const ptr = this.emitStructLiteral(structName, args[i]);

        if (ptr.needsLoad) {
          const t = this.newTemp();
          local.push(`${t} = load ptr, ptr ${ptr.ptr}`);
          ptr.ptr = t;
        }

        llvmArgs.push(`ptr ${ptr.ptr}`);
        llvmArgTypes.push("ptr");

        continue;
      }

      const expr = this.expr.handleExpression(args[i]);
      argExprs.push(expr);

      const actualType = this.getExpressionTypeString(expr);
      const expectedType = method.args[i].trim();

      if (
        actualType !== expectedType &&
        !(expectedType === "List" && actualType.startsWith("List<"))
      ) {
        this.emitError(
          "TypeError",
          `'${structName}.${methodName}()' argument ${i + 1} expects '${expectedType}', got '${actualType}'`,
          node,
        );
      }

      if (expr.global?.length) {
        global.push(...expr.global);
      }

      if (expr.local?.length) {
        local.push(...expr.local);
      }

      let t = this.newTemp();

      if (expr?.needsLoad) {
        local.push(`${t} = load ptr, ptr ${expr.ptr}`);
      } else {
        t = expr.ptr;
      }

      if (this.hasStruct(expr.type)) {
        llvmArgs.push(`ptr ${t}`);
        llvmArgTypes.push("ptr");
      } else {
        llvmArgs.push(`${expr.llvmType} ${t}`);
        llvmArgTypes.push(expr.llvmType);
      }

      if (
        expr.type === "string" &&
        !expr.isList &&
        (expr.kind === "literal" || expr.isTemp)
      ) {
        tempStrArgs.push(t);
      }
    }

    if (methodName === "parse") {
      this.JsonParseMap.set(object.name, true);
    }

    const isStruct = this.hasStruct(method.returnType);

    const llvmReturn = method.storeResult
      ? "ptr"
      : isStruct
        ? "ptr"
        : this.getLLVMType(method.returnType);

    const fnName = method.llvmName ?? `_zen_${structName}_${methodName}`;

    const callArgs = [];

    if (method.hasReceiver !== false) {
      callArgs.push(`ptr ${basePtr}`);
    }

    callArgs.push(...llvmArgs);

    if (structName === "Map" && methodName === "setList") {
      const listExpr = argExprs[1];

      const depth = this.getListDepth(listExpr.generic);
      const deepestType = this.getDeepestGeneric(listExpr.generic);

      if (node.generic) {
        const declared = this.normalizeGeneric(node.generic);
        const declaredDepth = this.getListDepth(declared);
        const declaredDeepest = this.getDeepestGeneric(declared);

        if (declaredDepth !== depth || declaredDeepest !== deepestType) {
          this.emitError(
            "TypeError",
            `'Map.setList' generic ${this.getGenericTypeName(declared)} does not match the list argument ${this.getGenericTypeName(listExpr.generic)}`,
            node,
          );
        }
      }

      callArgs.push(`i32 ${depth}`);
      callArgs.push(`i32 ${this.getListTypeCode(deepestType)}`);
    }

    if (structName === "Map" && methodName === "getList") {
      if (!node.generic) {
        this.emitError(
          "TypeError",
          `'map.getList' requires an explicit compile-time generic, e.g. map.getList<List<int>>("key")`,
          node,
        );
      }

      const requested = this.normalizeGeneric(node.generic);

      callArgs.push(`i32 ${this.getListDepth(requested)}`);
      callArgs.push(
        `i32 ${this.getListTypeCode(this.getDeepestGeneric(requested))}`,
      );
    }

    this.declareOneTime(
      fnName,
      `declare ${llvmReturn} @${fnName}(${callArgs.length ? callArgs.map((a) => a.split(" ")[0]).join(", ") : ""
      })`,
    );

    const freeTempArgs = () => {
      if (!tempStrArgs.length) return;
      this.declareOneTime(
        "_zen_string_free",
        "declare void @_zen_string_free(ptr)",
      );
      for (const p of tempStrArgs) {
        local.push(`call void @_zen_string_free(ptr ${p})`);
      }
    };

    if (method.storeResult) {
      const temp = this.newTemp();
      local.push(`${temp} = call ptr @${fnName}(${callArgs.join(", ")})`);
      const target = fieldAddr ?? obj.ptr;
      if (this.isArcHandle(structName)) {
        const oldH = this.newTemp();
        local.push(`${oldH} = load ptr, ptr ${target}`);
        local.push(`store ptr ${temp}, ptr ${target}`);
        this.declareOneTime("zen_release", "declare void @zen_release(ptr)");
        local.push(`call void @zen_release(ptr ${oldH})`);
      } else {
        local.push(`store ptr ${temp}, ptr ${target}`);
      }
      freeTempArgs();

      return {
        ptr: null,
        type: "void",
        llvmType: "void",
        local,
        global,
        isVarRef: false,
        needsLoad: false,
      };
    }

    if (method.returnType === "void") {
      local.push(`call void @${fnName}(${callArgs.join(", ")})`);

      freeTempArgs();

      return {
        ptr: null,
        type: "void",
        llvmType: "void",
        local,
        global,
        isVarRef: false,
        needsLoad: false,
      };
    }

    const temp = this.newTemp();

    local.push(
      `${temp} = call ${llvmReturn} @${fnName}(${callArgs.join(", ")})`,
    );

    freeTempArgs();

    if (structName === "Map" && methodName === "getList") {
      const normalizedGeneric = this.normalizeGeneric(node.generic);
      const deepestType = this.getDeepestGeneric(normalizedGeneric);

      return {
        ptr: temp,
        type: deepestType,
        llvmType: "ptr",
        local,
        global,
        isVarRef: false,
        needsLoad: false,
        isDirectCall: true,
        isList: true,
        generic: normalizedGeneric,
      };
    }

    if (method.returnType.startsWith("List")) {
      const generic = this.parseGenericFromString(method.returnType);
      const deepestType = this.getDeepestGeneric(generic);

      return {
        ptr: temp,
        type: deepestType,
        llvmType: "ptr",
        generic,
        local,
        global,
        isVarRef: false,
        needsLoad: false,
        isDirectCall: true,
        isList: true,
      };
    }

    return {
      ptr: temp,
      type: method.returnType,
      llvmType: llvmReturn,
      local,
      global,
      isVarRef: false,
      isStruct,
      isTemp:
        (isStruct && this.isArcHandle(method.returnType)) ||
        (method.returnType === "string" && !method.returnsBorrowed),
    };
  }

  handleBuiltinStructProp(structName, propName, object, basePtr, node) {
    const prop = BUILTIN_STRUCT_PROPS?.[structName]?.[propName];

    if (!prop) {
      this.emitError(
        "ReferenceError",
        `'${structName}' has no property '${propName}'`,
        node,
      );
    }

    if (node?.args && node.args.length > 0) {
      this.emitError(
        "ArgumentError",
        `'${structName}.${propName}' is a property and cannot receive arguments`,
        node,
      );
    }

    const isStruct = this.hasStruct(prop.returnType);

    const llvmReturn = isStruct ? "ptr" : this.getLLVMType(prop.returnType);

    const fnName = prop.llvmName ?? `_zen_${structName}_${propName}`;

    const callArgs = [];

    if (prop.hasReceiver !== false) {
      callArgs.push(`ptr ${basePtr}`);
    }

    this.declareOneTime(
      fnName,
      `declare ${llvmReturn} @${fnName}(${callArgs.length ? "ptr" : ""})`,
    );

    const temp = this.newTemp();

    this.emit(
      `${temp} = call ${llvmReturn} @${fnName}(${callArgs.join(", ")})`,
    );

    return {
      ptr: temp,
      type: prop.returnType,
      llvmType: llvmReturn,
      local: [],
      global: [],
      isVarRef: false,
      isStruct,
      needsLoad: !isStruct,
    };
  }

  resolveFunction(name, node) {
    if (this.functionParamTable.has(name)) {
      const fn = this.functionParamTable.get(name);

      if (
        this.anonymCurrentFunction &&
        fn.ownerFunction &&
        fn.ownerFunction !== this.anonymCurrentFunction.name
      ) {
        this.emitError(
          "SemanticError",
          `inline function '${this.anonymCurrentFunction.name}' cannot capture outer function '${name}'`,
          node,
        );
      }

      return fn;
    }

    if (this.anonymCurrentFunction !== null) {
      if (this.anonymFunctions.has(name)) {
        return this.anonymFunctions.get(name);
      }
    }

    return this.getFunction(name, node);
  }

  // debug.pretty() helper

  globalStringPtr(str) {
    let globalName;

    if (this.cachedStrings.has(str)) {
      ({ globalName } = this.cachedStrings.get(str));
    } else {
      const escaped = this.escapeLLVMString(str);
      globalName = this.strTemp();
      const len = this.utf8LenWithNull(str);
      this.globals.push(
        `${globalName} = private unnamed_addr constant [${len} x i8] c"${escaped}\\00"`,
      );
      this.cachedStrings.set(str, { globalName, len });
    }

    return globalName;
  }

  getOrBuildStructPrinter(structName) {
    this._structPrinters ??= {};
    this._structBodies ??= {};
    if (this._structPrinters[structName])
      return this._structPrinters[structName];

    const fnName = `_debug_pretty_struct_${structName}`;
    const bodyName = `${fnName}_body`;
    this._structPrinters[structName] = fnName;
    this._structBodies[structName] = bodyName;

    this.declareOneTime("printf", "declare i32 @printf(ptr, ...)");
    this.declareOneTime(
      "_debug_print_indent",
      "declare void @_debug_print_indent(i32)",
    );

    const { layout } = this.getStruct(structName);
    const g = (s) => this.globalStringPtr(s);
    const buf = [];
    const pf = (fmt, ...args) =>
      buf.push(
        `  call i32 (ptr, ...) @printf(ptr ${g(fmt)}${args.map((a) => `, ${a}`).join("")})`,
      );

    const guarded = (i, ptrVal, body) => {
      buf.push(`  %n${i} = icmp eq ptr ${ptrVal}, null`);
      buf.push(`  br i1 %n${i}, label %f${i}_null, label %f${i}_ok`);
      buf.push(`f${i}_null:`);
      pf("null");
      buf.push(`  br label %f${i}_end`);
      buf.push(`f${i}_ok:`);
      body();
      buf.push(`  br label %f${i}_end`);
      buf.push(`f${i}_end:`);
    };

    buf.push(`define void @${bodyName}(ptr %s, i32 %indent) {`);
    buf.push(`entry:`);
    buf.push(`  %fieldIndent = add i32 %indent, 2`);

    if (layout.length === 0) {
      pf("{}");
    } else {
      pf("{\n");

      layout.forEach((field, i) => {
        const fp = `%f${i}`;
        buf.push(
          `  ${fp} = getelementptr inbounds %${structName}, ptr %s, i32 0, i32 ${field.index}`,
        );
        buf.push(`  call void @_debug_print_indent(i32 %fieldIndent)`);
        pf(`${field.name}: `);

        if (field.isList) {
          const depth = this.getListDepth(field.generic);
          const deepest = this.getDeepestGeneric(field.generic);
          buf.push(`  %l${i} = load ptr, ptr ${fp}`);

          guarded(i, `%l${i}`, () => {
            if (deepest === "Map") {
              this.emitError(
                "TypeError",
                `debug.pretty() does not support List<Map> in field '${field.name}' of struct '${structName}'`,
              );
            } else if (this.hasStruct(deepest)) {
              const si = this.getStruct(deepest);
              if (si?.isBuiltin && si?.isOpaque) {
                this.emitError(
                  "TypeError",
                  `debug.pretty() does not support List<${deepest}> in field '${field.name}'`,
                );
              }
              const nested = this.getOrBuildStructPrinter(deepest);
              this.declareOneTime(
                "_debug_pretty_list_struct_impl",
                "declare void @_debug_pretty_list_struct_impl(ptr, i32, ptr)",
              );
              buf.push(
                `  call void @_debug_pretty_list_struct_impl(ptr %l${i}, i32 ${depth}, ptr @${nested})`,
              );
            } else {
              this.declareOneTime(
                "_debug_pretty_list_impl",
                "declare void @_debug_pretty_list_impl(ptr, i32, i32)",
              );
              buf.push(
                `  call void @_debug_pretty_list_impl(ptr %l${i}, i32 ${depth}, i32 ${this.getListTypeCode(deepest)})`,
              );
            }
          });
        }
        // ---- MAP ----
        else if (field.type === "Map") {
          this.declareOneTime(
            "_debug_pretty_map",
            "declare void @_debug_pretty_map(ptr, i32)",
          );
          buf.push(`  %m${i} = load ptr, ptr ${fp}`);
          guarded(i, `%m${i}`, () => {
            buf.push(
              `  call void @_debug_pretty_map(ptr %m${i}, i32 %fieldIndent)`,
            );
          });
        }
        // raw pointer
        else if (field.type === "Ptr") {
          buf.push(`  %v${i} = load ptr, ptr ${fp}`);
          pf("%p", `ptr %v${i}`);
        }
        // struct fields
        else if (this.hasStruct(field.type)) {
          const si = this.getStruct(field.type);
          if (si?.isBuiltin && si?.isOpaque) {
            pf(`<${field.type}>`); // Json, Tcp, HttpServer, ...
          } else {
            this.getOrBuildStructPrinter(field.type);
            buf.push(
              `  call void @${this._structBodies[field.type]}(ptr ${fp}, i32 %fieldIndent)`,
            );
          }
        }
        // scalars
        else {
          const v = `%v${i}`;
          buf.push(`  ${v} = load ${field.llvmType}, ptr ${fp}`);

          switch (field.type) {
            case "string":
              pf('"%s"', `ptr ${v}`);
              break;
            case "bool":
              buf.push(
                `  %b${i} = select i1 ${v}, ptr ${g("true")}, ptr ${g("false")}`,
              );
              pf("%s", `ptr %b${i}`);
              break;
            case "int":
              pf("%d", `i32 ${v}`);
              break;
            case "long":
              pf("%lld", `i64 ${v}`);
              break;
            case "byte":
              buf.push(`  %z${i} = zext i8 ${v} to i32`);
              pf("%d", `i32 %z${i}`);
              break;
            case "double":
              pf("%g", `double ${v}`);
              break;
            default:
              this.emitError(
                "TypeError",
                `debug.pretty() cannot print field '${field.name}' of type '${field.type}'`,
              );
          }
        }

        pf(i === layout.length - 1 ? "\n" : ",\n");
      });

      buf.push(`  call void @_debug_print_indent(i32 %indent)`);
      pf("}");
    }

    buf.push(`  ret void`);
    buf.push(`}`);

    buf.push(`define void @${fnName}(ptr %s, i32 %indent) {`);
    buf.push(`entry:`);
    buf.push(`  call void @${bodyName}(ptr %s, i32 %indent)`);
    buf.push(`  call i32 (ptr, ...) @printf(ptr ${g("\n")})`);
    buf.push(`  ret void`);
    buf.push(`}`);

    this.functionBuff.push(buf.join("\n"));
    return fnName;
  }

  emitMapLiteral(mapLiteral, globalScope) {
    this.declareOneTime("zen_map_new", "declare ptr @_zen_map_new()");

    let varPtr;

    if (globalScope) {
      varPtr = this.newGlobalTemp();
      this.globals.push(`${varPtr} = global ptr null`);
    } else {
      varPtr = this.newTemp();
      this.emitAlloca(varPtr, "ptr");
    }

    const mapPtr = this.newTemp();
    this.emit(`${mapPtr} = call ptr @_zen_map_new()`);
    this.emit(`store ptr ${mapPtr}, ptr ${varPtr}`);

    if (
      mapLiteral &&
      mapLiteral.properties &&
      mapLiteral.properties.length > 0
    ) {
      this.buildMapRecursive(mapPtr, mapLiteral);
    }

    return {
      ptr: varPtr,
      needsLoad: true,
    };
  }

  getTargetInfo() {
    if (this.stdlibMode) return null;
    try {
      const ir = execSync("clang -emit-llvm -S -x c - -o -", {
        input: "",
      }).toString();

      return {
        triple: ir.match(/target triple = "([^"]+)"/)?.[1] || false,
        dataLayout: ir.match(/target datalayout = "([^"]+)"/)?.[1] || false,
      };
    } catch {
      return false;
    }
  }

  getListTypeCode(type) {
    if (type === "Map") return 6;
    if (this.hasStruct(type)) {
      let h = 2166136261;
      for (let i = 0; i < type.length; i++) {
        h ^= type.charCodeAt(i);
        h = Math.imul(h, 16777619);
      }
      return 1000 + ((h >>> 0) % 1000000);
    }

    const code = TYPE_MAP[type];

    if (code === undefined) {
      this.emitError("InternalError", `no type code mapping for '${type}'`);
    }

    return code;
  }

  inferDepthAndTypeFromElement(el) {
    // nested list literal: recurse, since infer.infer() doesn't walk into these
    if (el.type === "ARRAY" || el.type === "LIST_LITERAL") {
      if (!el.elements || el.elements.length === 0) {
        this.emitError(
          "TypeError",
          "cannot infer the element type of an empty nested list literal without context",
          el,
        );
      }

      const results = el.elements.map((c) =>
        this.inferDepthAndTypeFromElement(c),
      );
      const first = results[0];

      for (const r of results) {
        if (r.deepestType !== first.deepestType || r.depth !== first.depth) {
          this.emitError(
            "TypeError",
            "list literal has mixed element types",
            el,
          );
        }
      }

      return { deepestType: first.deepestType, depth: first.depth + 1 };
    }

    if (el.type === "STRUCT_LITERAL") {
      this.emitError(
        "TypeError",
        "cannot infer struct type inside an untyped list literal — assign it to a typed variable first",
        el,
      );
    }

    return { deepestType: this.infer.infer(el), depth: 0 };
  }

  countGenericDepth(generic) {
    let depth = 0;
    let g = generic;
    while (g?.type === "List") {
      depth++;
      g = g.generic;
    }
    return depth;
  }

  inferListContextFromLiteral(node) {
    if (!node.elements || node.elements.length === 0) {
      this.emitError(
        "TypeError",
        "cannot infer the element type of an empty list literal — assign it to a typed variable first (e.g. List<int> a = [])",
        node,
      );
    }

    const results = node.elements.map((el) =>
      this.inferDepthAndTypeFromElement(el),
    );
    const first = results[0];

    for (const r of results) {
      if (r.deepestType !== first.deepestType || r.depth !== first.depth) {
        this.emitError(
          "TypeError",
          "list literal elements have inconsistent types",
          node,
        );
      }
    }

    let generic = { type: first.deepestType };
    for (let i = 0; i < first.depth; i++) {
      generic = { type: "List", generic };
    }

    return { generic, type: first.deepestType, depth: first.depth + 1 };
  }

  cleanupBuiltinStringTemps(args) {
    for (const a of args || []) {
      if (a.type === "string" && (a.isTemp || a?.kind === "literal")) {
        this.declareOneTime(
          "_zen_string_free",
          "declare void @_zen_string_free(ptr)",
        );

        this.emit(`call void @_zen_string_free(ptr ${a.ptr})`);
      }
    }
  }

  getActiveFunction() {
    return this.anonymCurrentFunction ?? this.currentFunction;
  }

  initNamespaces() {
    for (const [name, map] of Object.entries(NAMESPACE_REG)) {
      this.setVar(name, {
        name,
        returnType: null,
        type: "namespace",
        members: map,
      });
    }
  }

  parseGenericFromString(typeStr) {
    const trimmed = typeStr.trim();
    const match = trimmed.match(/^List<(.+)>$/);

    if (!match) {
      return this.normalizeGeneric(trimmed);
    }

    return {
      type: "List",
      generic: this.parseGenericFromString(match[1]),
    };
  }

  getExpressionTypeString(expr) {
    if (!expr) return "";

    const typeToString = (node) => {
      if (!node) return "";

      if (typeof node === "string") {
        return node;
      }

      // Unwrap nested generic metadata
      if (!node.type && node.generic) {
        return typeToString(node.generic);
      }

      if (node.type === "List") {
        return `List<${typeToString(node.generic)}>`;
      }

      return node.type ?? "";
    };

    // Already structured: { type: "List", generic: { type: "byte" } }
    if (expr.type === "List") {
      return typeToString(expr);
    }

    if (expr.isList) {
      if (expr.generic?.type === "List") {
        return typeToString(expr.generic);
      }

      // Build List<T> only once
      return `List<${typeToString(expr.generic ?? { type: expr.type })}>`;
    }

    // Normal type
    return typeToString(expr);
  }

  createThreadArgContext(fnName, fn, args, argStr, local) {
    const parsed = argStr.map((s) => {
      const i = s.indexOf(" ");
      return { type: s.slice(0, i), value: s.slice(i + 1) };
    });

    const structType = `{ ${parsed.map((p) => p.type).join(", ")} }`;
    const mangledName = fnName; // @zen_name, already mangled by caller

    // build (once per distinct thread fn) the trampoline
    const trampolineName = `_${mangledName}_trampoline`;

    if (!this.threadTrampolines.has(mangledName)) {
      this.threadTrampolines.add(mangledName);

      const tLines = [];
      tLines.push(`define void @${trampolineName}(ptr %ctx) {`);
      tLines.push(`entry:`);

      const callArgs = parsed.map((p, idx) => {
        const fieldPtr = `%f${idx}`;
        const loaded = `%a${idx}`;
        tLines.push(
          `  ${fieldPtr} = getelementptr ${structType}, ptr %ctx, i32 0, i32 ${idx}`,
        );
        tLines.push(`  ${loaded} = load ${p.type}, ptr ${fieldPtr}`);
        return `${p.type} ${loaded}`;
      });

      this.declareOneTime("free", "declare void @free(ptr)");
      tLines.push(`  call void @free(ptr %ctx)`);

      tLines.push(`  call void @${mangledName}(${callArgs.join(", ")})`);
      tLines.push(`  ret void`);
      tLines.push(`}`);

      this.functionBuff.push(tLines.join("\n"));
    }

    //  heap-allocate and pack the context struct (per call site)
    this.declareOneTime("malloc", "declare ptr @malloc(i64)");

    const id = ++this.threadCtxCounter;
    const ctx = `%thread_ctx_${id}`;
    const sizePtr = `%thread_ctx_size_${id}`;
    const sizeInt = `%thread_ctx_sizeint_${id}`;

    local.push(`${sizePtr} = getelementptr ${structType}, ptr null, i32 1`);
    local.push(`${sizeInt} = ptrtoint ptr ${sizePtr} to i64`);
    local.push(`${ctx} = call ptr @malloc(i64 ${sizeInt})`);

    parsed.forEach((p, idx) => {
      const fieldPtr = `%thread_ctx_field_${id}_${idx}`;
      local.push(
        `${fieldPtr} = getelementptr ${structType}, ptr ${ctx}, i32 0, i32 ${idx}`,
      );
      local.push(`store ${p.type} ${p.value}, ptr ${fieldPtr}`);
    });

    return { ctx, trampolineName };
  }

  usesThis(node) {
    if (!node || typeof node !== "object") return false;
    if (node.type === "THIS") return true;
    return Object.values(node).some((v) => this.usesThis(v));
  }

  applyFieldInitializers(ptr, structName, structInfo) {
    for (const field of structInfo.layout) {
      const fieldPtr = this.newTemp();

      this.emit(
        `${fieldPtr} = getelementptr %${structName}, %${structName}* ${ptr}, i32 0, i32 ${field.index}`,
      );

      if (field.value === null) {
        if (!field.isList && this.hasStruct(field.type)) {
          const nestedStructInfo = this.getStruct(field.type);

          this.applyFieldInitializers(fieldPtr, field.type, nestedStructInfo);

          continue;
        }

        if (field.isList) {
          this.declareOneTime(
            "ZenList",
            "%ZenList = type { ptr, i32, i32, i64, i32, i32 }",
          );

          this.declareOneTime(
            "zen_list_new",
            "declare ptr @_zen_list_new(i64)",
          );

          const elementType = this.getDeepestGeneric(field.generic);
          const elementSize =
            field.generic?.generic?.type === "List"
              ? 8
              : this.sizeOf(elementType);

          const listPtr = this.newTemp();

          this.emit(`${listPtr} = call ptr @_zen_list_new(i64 ${elementSize})`);

          this.declareOneTime(
            "zen_list_set_meta",
            "declare void @_zen_list_set_meta(ptr, i32, i32)",
          );
          this.emit(
            `call void @_zen_list_set_meta(ptr ${listPtr}, i32 ${this.getListDepth(field.generic)}, i32 ${this.getListTypeCode(this.getDeepestGeneric(field.generic))})`,
          );

          this.emit(`store ptr ${listPtr}, ptr ${fieldPtr}`);

          continue;
        }

        if (field.type === "Map" && !field.isList) {
          this.declareOneTime("zen_map_new", "declare ptr @_zen_map_new()");

          const mapPtr = this.newTemp();
          this.emit(`${mapPtr} = call ptr @_zen_map_new()`);
          this.emit(`store ptr ${mapPtr}, ptr ${fieldPtr}`);

          continue;
        }

        if (field.type === "string") {
          const empty = this.newGlobalStringEmit("");

          this.emit(`store ptr ${empty.name}, ptr ${fieldPtr}`);

          continue;
        }

        continue;
      }

      if (field.isList && field.value.type === "ARRAY") {
        this.declareOneTime(
          "ZenList",
          "%ZenList = type { ptr, i32, i32, i64, i32, i32 }",
        );

        this.declareOneTime("zen_list_new", "declare ptr @_zen_list_new(i64)");

        this.declareOneTime(
          "zen_list_push",
          "declare void @_zen_list_push(ptr, ptr)",
        );

        const isNestedList = field.generic?.generic?.type === "List";

        const elementSize = isNestedList
          ? 8
          : this.sizeOf(this.getDeepestGeneric(field.generic));

        const listPtr = this.newTemp();

        this.emit(`${listPtr} = call ptr @_zen_list_new(i64 ${elementSize})`);

        this.declareOneTime(
          "zen_list_set_meta",
          "declare void @_zen_list_set_meta(ptr, i32, i32)",
        );
        this.emit(
          `call void @_zen_list_set_meta(ptr ${listPtr}, i32 ${this.getListDepth(field.generic)}, i32 ${this.getListTypeCode(this.getDeepestGeneric(field.generic))})`,
        );

        for (const el of field.value.elements) {
          if (el.type === "ARRAY") {
            const innerListPtr = this.emitNestedListLiteral(
              el,
              field.generic.generic,
            );

            const tmp = this.newTemp();

            this.emitAlloca(tmp, "ptr");

            this.emit(`store ptr ${innerListPtr}, ptr ${tmp}`);

            this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`);

            continue;
          }

          if (el.type === "STRUCT_LITERAL") {
            const innerStructName = this.getDeepestGeneric(field.generic);

            const innerPtr = this.emitStructLiteral(innerStructName, el);

            let valuePtr = innerPtr.ptr;

            if (innerPtr.needsLoad) {
              const loaded = this.newTemp();

              this.emit(`${loaded} = load ptr, ptr ${valuePtr}`);

              valuePtr = loaded;
            }

            this.emit(
              `call void @_zen_list_push(ptr ${listPtr}, ptr ${valuePtr})`,
            );

            continue;
          }

          const expr = this.expr.handleExpression(el);

          this.emitExpr(expr);

          const tmp = this.newTemp();

          this.emitAlloca(tmp, expr.llvmType);

          this.emit(`store ${expr.llvmType} ${expr.ptr}, ptr ${tmp}`);

          this.emit(`call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`);
        }

        this.emit(`store ptr ${listPtr}, ptr ${fieldPtr}`);

        continue;
      }

      if (field.value.type === "STRUCT_LITERAL") {
        if (field.type === "Map") {
          const res = this.emitMapLiteral(field.value, false);
          let mapPtr = res.ptr;

          if (res.needsLoad) {
            const loaded = this.newTemp();
            this.emit(`${loaded} = load ptr, ptr ${mapPtr}`);
            mapPtr = loaded;
          }

          this.emit(`store ptr ${mapPtr}, ptr ${fieldPtr}`);
          continue;
        }

        const nestedPtr = this.emitStructLiteral(field.type, field.value);

        let nestedValuePtr = nestedPtr.ptr;

        if (nestedPtr.needsLoad) {
          const loaded = this.newTemp();

          this.emit(`${loaded} = load ptr, ptr ${nestedValuePtr}`);

          nestedValuePtr = loaded;
        }

        this.declareOneTime(
          "llvm.memcpy.p0.p0.i64",
          "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
        );

        this.emit(
          `call void @llvm.memcpy.p0.p0.i64(` +
          `ptr ${fieldPtr}, ` +
          `ptr ${nestedValuePtr}, ` +
          `i64 ${this.sizeOf(field.type)}, ` +
          `i1 false)`,
        );

        continue;
      }

      const expr = this.expr.handleExpression(field.value, false, structName);

      this.emitExpr(expr);

      if (
        !field.isList &&
        field.type !== "Ptr" &&
        this.hasStruct(field.type) &&
        !this.getStruct(field.type).isOpaque
      ) {
        this.declareOneTime(
          "llvm.memcpy.p0.p0.i64",
          "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
        );

        const size = this.sizeOf(field.type);

        this.emit(
          `call void @llvm.memcpy.p0.p0.i64(` +
          `ptr ${fieldPtr}, ` +
          `ptr ${expr.ptr}, ` +
          `i64 ${size}, ` +
          `i1 false)`,
        );

        continue;
      }

      this.emit(`store ${field.llvmType} ${expr.ptr}, ptr ${fieldPtr}`);
    }
  }

  checkArgTypes(displayName, params, exprs, args, skip = () => false) {
    exprs.forEach((e, i) => {
      if (skip(i)) return;

      const actualIsList = e?.isList === true;
      const actual = actualIsList ? `List<${e.type}>` : e.type;

      // variadic extras (ffi.printf): only reject lists
      if (i >= params.length) {
        if (actualIsList) {
          this.emitError(
            "TypeError",
            `${displayName}: argument ${i + 1} cannot be a list, got '${actual}'`,
            args[i],
          );
        }
        return;
      }

      const expected = params[i];
      const expectedIsList = expected.startsWith("List");
      const elem = expected.startsWith("List<") ? expected.slice(5, -1) : null;

      const valid = expectedIsList
        ? actualIsList && (elem === null || e.type === elem)
        : !actualIsList && e.type === expected;

      if (!valid) {
        this.emitError(
          "TypeError",
          `${displayName}: argument ${i + 1} must be '${expected}', but got '${actual}'`,
          args[i],
        );
      }
    });
  }
  canonType(s) {
    return typeof s === "string" ? s.replace(/\s+/g, "") : null;
  }

  parseType(t) {
    // "List<List<int>>" -> {depth:2, leaf:"int"}
    if (typeof t !== "string") return null;
    let depth = 0;
    while (t.startsWith("List<") && t.endsWith(">")) {
      t = t.slice(5, -1);
      depth++;
    }
    return { depth, leaf: t };
  }

  // anything -> canonical string, or null if it can't be determined
  typeOf(x) {
    if (x == null) return null;
    if (typeof x === "string") {
      const c = this.canonType(x);
      return c === "" || c === "List" ? null : c;
    }
    if (typeof x !== "object") return null;

    // symbol-table data or handleExpression result
    const isData =
      "llvmType" in x ||
      "ptr" in x ||
      x.isList !== undefined ||
      x.isStruct !== undefined;
    if (isData) {
      if (x.isList) return x.generic ? this.typeOf(x.generic) : null;
      return this.canonType(x.type);
    }

    // AST expression (pure inference, emits no IR)
    if (AST_KINDS.has(x.type)) {
      const t = this.canonType(this.inferer?.inferFull(x));
      return t && t !== "List" ? t : null;
    }

    // parser type node, or the {generic} wrapper from buildParams
    if (x.type === "List" || (x.type === undefined && x.generic)) {
      const inner = this.typeOf(x.generic);
      return inner ? `List<${inner}>` : null;
    }
    return this.canonType(x.type);
  }

  typeDepth(x) {
    const p = this.parseType(this.typeOf(x));
    return p ? p.depth : 0;
  }
  typeLeaf(x) {
    const p = this.parseType(this.typeOf(x));
    return p ? p.leaf : null;
  }

  diffType(a, b) {
    // null = compatible
    const ea = this.typeOf(a),
      eb = this.typeOf(b);
    if (ea == null || eb == null)
      return { kind: "unknown", side: ea == null ? "expected" : "actual" };
    const pa = this.parseType(ea),
      pb = this.parseType(eb);
    let kind = null;
    if (pa.depth !== pb.depth)
      kind = pa.depth === 0 || pb.depth === 0 ? "kind" : "depth";
    else if (pa.leaf !== pb.leaf && pa.leaf !== "?" && pb.leaf !== "?")
      kind = "leaf";
    return kind ? { kind, expected: ea, actual: eb, pa, pb } : null;
  }

  // a = expected/target, b = actual/value. ctx: { node, what, lenient }
  checkType(a, b, ctx = {}) {
    const what = ctx.what || "value";
    const d = this.diffType(a, b);
    if (!d) return true;
    if (d.kind === "unknown") {
      if (ctx.lenient) return true;
      this.emitError(
        "InternalError",
        `${what}: cannot determine ${d.side} type (list expression missing generic?)`,
        ctx.node,
      );
      return false;
    }
    if (d.kind === "depth")
      this.emitError(
        "TypeError",
        `${what} expected depth ${d.pa.depth} but got depth ${d.pb.depth} (${d.expected} vs ${d.actual})`,
        ctx.node,
      );
    else
      this.emitError(
        "TypeError",
        `${what} expected ${d.expected} but got ${d.actual}`,
        ctx.node,
      );
    return false;
  }
}
