import { IRBuilder } from "./helper/helper.js";
import { Conditional } from "./lib/conditional.js";
import { Block } from "./lib/block.js";
import { Variable } from "./lib/variable.js";
import { Loop } from "./lib/loop.js";
import { Ternary } from "./lib/ternary.js";
import { HandleFunction } from "./lib/function.js";
import { Call } from "./lib/call.js";
import { Switch } from "./lib/switch.js";
import { Module } from "./lib/moduleAnalyser.js";
import { Expression } from "./lib/expression.js";
import { Enum } from "./lib/enum.js";
import { ZenList } from "./lib/list.js";
import { Struct } from "./lib/struct.js";
import { Type } from "./lib/builtins/type/type.js";
import { ZenHttp } from "./lib/builtins/http/http.js";
import { ZenCrypto } from "./lib/builtins/crypto/crypto.js";
import { ZenSys } from "./lib/builtins/sys/sys.js";
import { OS } from "./lib/builtins/os/os.js";
import { Time } from "./lib/builtins/time/time.js";
import { ZenNetwork } from "./lib/builtins/network/network.js";
import { ZenHttpServer } from "./lib/builtins/httpServer/httpServer.js";
import { DEBUG } from "./lib/builtins/debug/debug.js";
import { Thread } from "./lib/builtins/thread/thread.js";
import { InferType } from "./infer/infer.js";
import { ZenFileSystem } from "./lib/builtins/fileSystem/file.js";
import { IO } from "./lib/builtins/io/io.js";
import { ZenString } from "./lib/builtins/string/string.js";
import { FFI } from "./lib/builtins/ffi/ffi.js";
import { PATH } from "./lib/builtins/path/path.js";

import {
  SCALAR_TYPES,
  VOID_BUILTIN_FUNCTIONS,
  GLOBAL_EXTERNAL,
  STD_FUNCTIONS_SCHEMA,
  BUILTIN_MAP,
  RESERVED_FUNCTIONS,
  COMPOUND_OPERATORS,
  BUILTIN_STRUCT_ABI,
  BUILTIN_STRUCTS,
} from "../config/config.js";

export class CodeGen {
  constructor(ast, moduleFiles) {
    this.ast = ast;
    this.moduleName = moduleFiles.currentModuleName;

    this.IRB = new IRBuilder(this.moduleName);
    this.IRB.source = moduleFiles.getCurrentCompilingSource();

    this.expr = new Expression(this.IRB, this.infer);
    this.time = new Time(this.IRB, this.expr);
    this.ffi = new FFI(this.IRB, this.expr);
    this.network = new ZenNetwork(this.IRB, this.expr);
    this.thread = new Thread(this.IRB, this.expr);
    this.debug = new DEBUG(this.IRB, this.expr);
    this.httpServer = new ZenHttpServer(this.IRB, this.expr);
    this.infer = new InferType(this.IRB);
    this.expr.setInfer(this.infer);

    this.enum = new Enum(this.IRB);
    this.file = new ZenFileSystem(this.IRB, this.expr);
    this.path = new PATH(this.IRB, this.expr);
    this.module = new Module(this.IRB, moduleFiles);
    this.ternary = new Ternary(this.IRB, this.expr);
    this.crypto = new ZenCrypto(this.IRB, this.expr);
    this.expr.setTernary(this.ternary);
    this.os = new OS(this.IRB, this.expr);
    this.http = new ZenHttp(this.IRB, this.expr);
    this.sys = new ZenSys(this.IRB, this.expr);
    this.list = new ZenList(this.IRB, this.expr, this.infer);
    this.IRB.setCall(this.expr);

    this.io = new IO(this.IRB, this.expr);

    this.type = new Type(this.IRB, this.expr, this.infer);
    this.string = new ZenString(this.IRB, this.expr);
    this.call = new Call(
      this.IRB,
      this.expr,
      this.moduleName,
      this.io,
      this.type,
      this.string,
      this.file,
      this.os,
      this.time,
      this.network,
      this.http,
      this.sys,
      this.ffi,
      this.path,
      this.httpServer,
      this.thread,
      this.debug,
      this.crypto,
      this.IRB.sourceName,
    );

    this.expr.setCall(this.call);
    this.call.setExpression(this.expr);

    this.block = new Block(this.IRB, this);
    this.switch = new Switch(this.IRB, this.expr, this.block);
    this.conditional = new Conditional(this.IRB, this.expr, this.block);
    this.fn = new HandleFunction(
      this.IRB,
      this.expr,
      this.block,
      this.infer,
      moduleFiles,
      this.moduleName,
      BUILTIN_STRUCT_ABI,
      BUILTIN_STRUCTS,
      this.IRB.sourceName,
    );
    this.call.applyFn(this.fn);
    this.expr.setFn(this.fn);
    this.struct = new Struct(this.IRB, this.expr, this.fn);
    this.variable = new Variable(this.IRB, this.expr, this.call, this.infer);
    this.loop = new Loop(this.IRB, this.expr, this.variable, this.block);
  }

  // main entry
  generateLLVM() {
    if (!this.IRB.DEBUG_IR) {
      this.IRB.loadGlobalConstants();
    }

    const target = this.IRB.getTargetInfo();

    if (target) {
      this.IRB.meta.push(`target triple = "${target.triple}"`);
      this.IRB.meta.push(`target datalayout = "${target.dataLayout}"`);
    }

    this.IRB.initBuiltInStructs();
    this.IRB.initNamespaces();

    const exportNodes = this.ast.filter((f) => f.type === "EXPORT");

    this.IRB.exportNames = new Set(
      exportNodes.flatMap((node) => node.names || []),
    );

    if (exportNodes.length > 0) {
      this.IRB.haveExport = true;
      this.IRB.globals.push(`@argc = external global i32`);
      this.IRB.globals.push(`@argv = external global ptr`);
    }

    for (const node of this.ast) {
      if (node.type === "EXPORT") {
        this.IRB.exported = true;
      }

      if (node.type === "IMPORT") {
        this.module.moduleAnalyser(node);
      }
    }

    if (!this.IRB.stdlibMode) {
      if (!this.IRB.exported) {
        this.IRB.functionBuff.push(`
define void @_assignSeed () {
  entry:

  %t0 = call i64 @_time_millis()
  store i64 %t0, ptr @SEED
  ret void
}
    `);
        this.IRB.declareOneTime("_time_millis", "declare i64 @_time_millis()");
      }
    }

    if (!this.IRB.exported && !this.IRB.stdlibMode) {
      this.IRB.globals.push(`@argc = global i32 0`);
      this.IRB.globals.push(`@argv = global ptr null`);
      this.IRB.emit(
        `define i32 @main(i32 %argc, ptr %argv) { \nentry:\n${this.IRB.stdlibMode ? "" : "call void @_assignSeed()"}`,
      );

      this.IRB.emit(`store i32 %argc, ptr @argc`);
      this.IRB.emit(`store ptr %argv, ptr @argv`);
    }

    // set builtins
    this.IRB.registerBuiltins(BUILTIN_MAP);

    // function hoisting

    for (const node of this.ast) {
      if (node.type === "FUNCTION_DECLARATION") {
        if (!this.IRB.stdlibMode) {
          const stdlibSet = new Set([...RESERVED_FUNCTIONS]);

          if (stdlibSet.has(node.name)) {
            this.IRB.emitError(
              "ReservedFunctionError",
              `${node.name} is a reserved function name`,
              node,
            );
          }
        }

        const returnType =
          node.returnType === "void" ? "void" : node.returnType.type;

        if (node.isDeclaration) {
          if (returnType === "auto") {
            this.IRB.emitError(
              "SemanticError",
              `function declaration '${node.name}' cannot use auto inference`,
              node,
            );
          }
        }

        const isArrayRet =
          returnType === "void"
            ? false
            : returnType === "List"
              ? false
              : node.returnType?.dimensions.length > 0;
        const retGeneric =
          returnType === "List"
            ? this.IRB.getDeepestGeneric(node.returnType.generic)
            : returnType;
        const generic = returnType === "List" ? node.returnType : null;

        if (isArrayRet) {
          this.IRB.emitError(
            "SemanticError",
            `function ${node.name} cannot return array`,
            node,
          );
        }

        // thread fn CHECK

        if (node.isThread) {
          /*
          if (node.params.length > 0) {
            this.IRB.emitError(
              "ThreadError",
              "Thread functions cannot accept arguments yet",
              node.params,
            );
          }
          */

          if (returnType !== "void") {
            this.IRB.emitError(
              "ThreadError",
              "Thread functions must have a void return type",
              node,
            );
          }
        }

        const data = {
          name: node.name,
          returnType,
          params: node.params,
          retGeneric,
          generic,
          hasVarArgs: node.params.some((r) => r.isRest),
          nativeReturnABI: BUILTIN_STRUCT_ABI.includes(returnType),
          isThread: node.isThread,
          isPrivate: node.isPrivate,
          isDeclaration: node.isDeclaration,
          isExtern: node.isExtern,
          isAsync: node?.isAsync,
        };

        this.IRB.setFunction(`${node.name}`, data, node);
      }
    }

    this.IRB.allocaBuff = []; // reset buffer

    for (const node of this.ast) this.dispatch(node);

    this.IRB.locals.splice(1, 0, this.IRB.allocaBuff.join("\n"));

    if (!this.IRB.exported && !this.IRB.stdlibMode) {
      this.IRB.emit("ret i32 0 \n}\n");
    }

    if (!this.IRB.DEBUG_IR) {
      for (const [name, meta] of Object.entries(GLOBAL_EXTERNAL)) {
        const kind = meta.mutable ? "global" : "constant";

        this.IRB.globals.unshift(`@${name} = external ${kind} ${meta.type}`);
      }

      if (!this.IRB.stdlibMode) {
        for (const [name, fn] of Object.entries(STD_FUNCTIONS_SCHEMA)) {
          if (!this.IRB.usedStdFunctions?.has(name)) continue;

          const params = fn.params.join(", ");

          this.IRB.globals.unshift(
            `declare ${fn.ret} @_zen_std_${name}(${params})`,
          );
        }
      }
    }

    return {
      ir: this.IRB.getIR() || "",
      modules: this.module.moduleFiles || [],
      symbolTable: this.IRB.symbolTable || [],
      functionTable: this.IRB.functions || [],
      structTable: this.IRB.structTable || [],
      structInitializers: this.IRB.structInitializers || new Map(),
      exportNames: this.IRB.exportNames,
    };
  }

  dispatch(node, globalScope = true, fromInsideBlock = false) {
    // if its direct node dont again hoist function. we can toggle this in src/codegen/lib/block.js

    // block level function hoisting
    if (fromInsideBlock) {
      if (node.type === "FUNCTION_DECLARATION") {
        if (!this.IRB.stdlibMode) {
          const stdlibSet = new Set([...RESERVED_FUNCTIONS]);

          if (stdlibSet.has(node.name)) {
            this.IRB.emitError(
              "ReservedFunctionError",
              `${node.name} is a reserved function name`,
              node,
            );
          }
        }

        const returnType =
          node.returnType === "void" ? "void" : node.returnType.type;

        if (node.isDeclaration) {
          if (returnType === "auto") {
            this.IRB.emitError(
              "SemanticError",
              `function declaration '${node.name}' cannot use auto inference`,
              node,
            );
          }
        }

        const isArrayRet =
          returnType === "void"
            ? false
            : returnType === "List"
              ? false
              : node.returnType?.dimensions.length > 0;
        const retGeneric =
          returnType === "List"
            ? this.IRB.getDeepestGeneric(node.returnType.generic)
            : returnType;
        const generic = returnType === "List" ? node.returnType : null;

        if (isArrayRet) {
          this.IRB.emitError(
            "SemanticError",
            `function ${node.name} cannot return array`,
            node,
          );
        }

        // thread fn CHECK

        if (node.isThread) {
          /*
          if (node.params.length > 0) {
            this.IRB.emitError(
              "ThreadError",
              "Thread functions cannot accept arguments yet",
              node.params,
            );
          }
          */

          if (returnType !== "void") {
            this.IRB.emitError(
              "ThreadError",
              "Thread functions must have a void return type",
              node,
            );
          }
        }

        const data = {
          name: node.name,
          returnType,
          params: node.params,
          retGeneric,
          generic,
          hasVarArgs: node.params.some((r) => r.isRest),
          nativeReturnABI: BUILTIN_STRUCT_ABI.includes(returnType),
          isThread: node.isThread,
          isPrivate: node.isPrivate,
          isDeclaration: node.isDeclaration,
          isExtern: node.isExtern,
          isAsync: node?.isAsync,
        };

        this.IRB.setFunction(`${node.name}`, data, node);
      }
    }

    const type = node.type;

    switch (type) {
      case "VARIABLE_DECLARATION":
        this.handleVariable(node, globalScope);
        break;

      case "VARIABLE_REFERENCE":
        this.handleVariableRef(node, globalScope);
        break;

      case "CONDITIONAL":
        this.conditional.conditional(node);
        break;

      case "LOOP":
        this.loop.loop(node);
        break;

      case "LOOP_OF":
        this.loop.loopOf(node);
        break;

      /* case 'LOOP_IN':
        this.loop.loopIn(node);
        break;
      */

      case "STRUCT":
        this.struct.struct(node, globalScope);
        break;

      case "WHILE_LOOP":
        this.loop.whileLoop(node);
        break;

      case "DO_WHILE":
        this.loop.doWhileLoop(node);
        break;

      case "SWITCH":
        this.switch.handleSwitch(node);
        break;

      // ignore these import and export. handled in module analyzer
      case "IMPORT":
        return;

      case "EXPORT":
        return;

      case "RETURN":
        this.fn.handleReturn(node);
        break;

      case "ENUM":
        this.enum.handleEnum(node);
        break;

      case "BREAK":
        this.loop.handleBreak();
        break;

      case "CONTINUE":
        this.loop.handleContinue();
        break;

      case "FUNCTION_DECLARATION":
        this.fn.handleFunction(node);
        break;

      case "BLOCK":
        this.block.block(node, false);
        break;

      case "CALL": {
        const res = this.call.handleCall(node, true);
        if (
          ((res?.isDirectCall && !node.callee) || res?.isTemp) &&
          (res.isList || res.type === "string")
        ) {
          this.IRB.declareOneTime(
            "zen_release",
            "declare void @zen_release(ptr)",
          );
          this.IRB.emit(`call void @zen_release(ptr ${res.ptr})`);
        }
        break;
      }

      default:
        this.IRB.emitError("InternalError", `Unknown node type ${type}`, node);
    }
  }

  // variable declaration rooting

  handleVariable(node, globalScope) {
    let type = node.dataType;
    if (type === "auto") {
      type = this.infer.infer(node);
      node.dataType = type;
    }

    const isCall = node?.value?.type === "CALL";
    const isTernary = node?.value?.type === "TERNARY";
    const isArrayAccess = node?.value?.type === "ARRAY_ACCESS";
    const isStruct = node?.struct_ref;
    const isList = node.isList;

    if (isList) {
      this.list.list(node, globalScope);
      return;
    }

    if (isTernary) {
      const t = this.ternary.ternary(node.value);

      const isStruct = this.IRB.hasStruct(t.type);

      if (isStruct) {
        this.struct.structRef(node, globalScope);
        return;
      }
      const name = node.name;
      this.IRB.guardGlobal(name, node);
      this.IRB.guardStackOp("TERNARY", node);
      const gName = this.IRB.newGlobalTemp();
      const lName = this.IRB.newTemp();

      if (globalScope) {
        if (t.isList) {
          this.IRB.emitError(
            "TypeError",
            `${node.name} expect ${t.type} but got 'List'`,
            node,
          );
        }

        const initialValue = this.IRB.initialValue(node.dataType);

        this.IRB.globals.push(
          `${gName} = global ${t.llvmType} ${initialValue}`,
        );

        this.IRB.emit(`store ${t.llvmType} ${t.ptr}, ptr ${gName}`);
      } else {
        this.IRB.emitAlloca(lName, t.llvmType);

        this.IRB.emit(`store ${t.llvmType} ${t.ptr}, ptr ${lName}`);

        if (t.type === "string" && !t.isList) {
          this.IRB.ownString(lName); // ternary string result is +1
        }
      }

      this.IRB.setVar(
        name,
        this.IRB.createData({
          ptr: globalScope ? gName : lName,
          llvmType: t.llvmType,
          type: t.type,
          isConstant: node.isConstant,
          isGlobal: globalScope,
          needsLoad: true,
        }),
      );
      return;
    }

    if (isStruct) {
      this.struct.structRef(node, globalScope);
      return;
    }

    const isArray = node?.isArray;

    if (isArray) {
      this.variable.arrayVariable(node, globalScope);
      return;
    }

    if (isArrayAccess) {
      this.variable.arrayAccessVariable(node, globalScope);
      return;
    }

    if (isCall) {
      if (VOID_BUILTIN_FUNCTIONS.includes(node.value.name)) {
        this.IRB.emitError(
          "TypeError",
          `${node.value.name}() void function cannot be used in expression`,
          node,
        );
      }

      this.variable.callVariable(node, globalScope);
    } else if (SCALAR_TYPES.includes(type)) {
      this.variable.scalarVariable(node, globalScope);
    } else if (type === "string") {
      this.variable.stringVariable(node, globalScope);
    }
  }

  handleVariableRef(node, globalScope) {
    const isUnary = node.expression.type === "UNARY_EXPRESSION";
    const isMemberAssign = node.expression.type === "MEMBER_ASSIGNMENT";
    const isTernary = node.expression.type === "TERNARY";

    if (COMPOUND_OPERATORS.includes(node.expression.operator)) {
      const normalisedNode = this.IRB.normalizeCompound(node);

      const isMemberAssign =
        normalisedNode.expression.type === "MEMBER_ASSIGNMENT";

      if (isMemberAssign) {
        // inside redirect to map assign or struct
        this.struct.assignStruct(normalisedNode.expression, globalScope);
        return;
      }

      return this.variable.variableReference(normalisedNode);
    }

    if (isTernary) {
      const t = this.ternary.ternary(node.expression);

      // result is discarded so we release an owned string result
      if (t.type === "string" && !t.isList && t.isTemp) {
        this.IRB.declareOneTime(
          "zen_release",
          "declare void @zen_release(ptr)",
        );
        this.IRB.emit(`call void @zen_release(ptr ${t.ptr})`);
      }
      return;
    }

    if (isMemberAssign) {
      // inside redirect ro map assign
      this.struct.assignStruct(node.expression, globalScope);
      return;
    }

    if (isUnary) {
      return this.variable.handleUnary(node.expression);
    }

    if (node.expression.type === "BINARY_EXPRESSION") {
      return; // dead code
    }

    return this.variable.variableReference(node);
  }
}
