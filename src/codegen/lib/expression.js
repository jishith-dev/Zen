/* zen-arc-handles */
import {
  LOGICAL_OPS,
  COMPARISON_OPS,
  OP_CODES,
  LOOKUP,
  cmpMap,
  fcmpMap,
  NAMESPACE_MAP,
  SCALAR_TYPES,
  BUILTIN_STRUCTS,
  PRIMITIVE_TYPES,
  BUILTIN_STRUCT_ABI,
  RESERVED_FUNCTIONS,
} from "../../config/config.js";

export class Expression {
  constructor(IRB) {
    this.IRB = IRB;
  }

  setCall(call) {
    this.call = call;
  }

  setInfer(infer) {
    this.infer = infer;
  }

  setTernary(t) {
    this.ternary = t;
  }

  setFn(fn) {
    this.func = fn;
  }

  handleExpression(node, globalScope = true, Context = {}, needEmit = {}) {
    // default globalScope true

    if (node === undefined && node?.type === undefined) {
      this.IRB.emitError("InternalError", "node is empty");
    }

    const op = node?.operator;
    let local = this.IRB.makeSink();
    let global = [];

    // scalar types

    if (SCALAR_TYPES.includes(node.type)) {
      let value = node.value;

      if (node.type === "double") {
        value = this.IRB.formatDouble(value);
      }

      if (node.type === "bool") {
        value = node.value ? 1 : 0;
      }

      return {
        ptr: value,
        type: node.type,
        llvmType: this.IRB.getLLVMType(node.type),
        local: [],
        global: [],
        kind: "literal",
        endLabel: null,
        postOrPrefix: false,
        isVarRef: false,
      };
    }

    // non scalar type

    if (node.type === "string") {
      const str = node.value;
      const data = this.IRB.newGlobalString(str);

      return {
        ptr: data.name,
        ir: data.ir,
        symbol: data?.symbol,
        type: "string",
        llvmType: "ptr",
        length: data.length,
        local: data.local,
        global: data.global,
        kind: "literal",
        isLiteral: true,
        endLabel: null,
        postOrPrefix: false,
        isVarRef: false,
        rawStr: data.rawStr,
      };
    }

    // variable reference

    if (node.type === "variable") {
      const data = this.IRB.getVar(node.name, node);

      // check if its array so no need to load. we can load in array access
      const isArray = data?.isArray;
      const isStruct = data?.isStruct;
      const isList = data?.isList;
      const isVarArg = data?.isVarArg;
      let needsLoad = data?.needsLoad ?? false; // default false
      const fromLoopOf = data?.fromLoopOf;

      let t;
      if (!isArray && !isStruct && !isList && !isVarArg && needsLoad) {
        t = this.IRB.newTemp();
        this.IRB.emit(`${t} = load ${data.llvmType}, ptr ${data.ptr}`);
        needsLoad = false; // update
      } else {
        t = data.ptr;
      }

      return {
        ptr: t,
        addr: data.ptr, // only for unary
        type: data.type,
        stringGep: data?.ir,
        llvmType: data.llvmType,
        local: [],
        global: [],
        length: data?.length,
        endLabel: null,
        isVarRef: true,
        postOrPrefix: data.postOrPrefix,
        dimData: isArray ? data.dimensionsData : null, // only for array access bound checking
        isList,
        generic: data?.generic,
        fromParam: data?.fromParam,
        isVarArg,
        isArray: isArray ? true : false,
        needsLoad,
        name: data?.name,
        fromLoopOf,
        rawStr: data?.rawStr,
        isReactive: data?.isReactive,
        isStruct: data?.isStruct,
        isListAccess: data?.isListAccess,
        isRet: data?.isRet,
        isFunction: data?.isFunction,
        params: data?.params,
        returnType: data?.returnType,
      };
    }

    if (node.type === "TEMPLATE_LITERAL") {
      const normalize = (part) => {
        if (typeof part === "string") {
          return {
            type: "string",
            value: part,
          };
        }

        if (Array.isArray(part)) {
          part = part[0];
        }

        if (part.type === "VARIABLE_REFERENCE") {
          return part.expression;
        }

        return part;
      };

      let result = null;

      for (const part of node.parts) {
        const exprNode = normalize(part);

        if (!result) {
          result = exprNode;
          continue;
        }

        result = {
          type: "BINARY_EXPRESSION",
          left: result,
          operator: "+",
          right: exprNode,
        };
      }

      const expr = this.handleExpression(result);

      return expr;
    }

    if (node.type === "STRUCT_LITERAL") {
      this.IRB.emitError(
        "SemanticError",
        "struct litetals are not supported in standalone context",
        node,
      );
    }

    if (node.type === "ARRAY") {
      this.IRB.declareOneTime(
        "zen_list_new",
        "declare ptr @_zen_list_new(i64)",
      );
      this.IRB.declareOneTime(
        "zen_list_push",
        "declare void @_zen_list_push(ptr, ptr)",
      );
      this.IRB.declareOneTime(
        "ZenList",
        `%ZenList = type { ptr, i32, i32, i64, i32, i32 }`,
      );

      if (
        !Context?.generic &&
        Context?.type === undefined &&
        Context?.depth === undefined
      ) {
        Context = this.IRB.inferListContextFromLiteral(node);
      }

      if (
        Context?.generic &&
        Context?.type !== undefined &&
        Context?.depth !== undefined
      ) {
        const name = "list literal"; // used only in error messages , no declared var to reference here

        const deepestType = Context.type;
        const depth = Context.depth;

        const elementGeneric = Context.generic;
        const listGeneric = { type: "List", generic: elementGeneric };

        const type = deepestType;
        const listLLVM = "ptr";
        const elementSize = depth > 1 ? 8 : this.IRB.sizeOf(deepestType);

        let rootList = null;

        const validateDepth = (el, generic) => {
          const expectsList = generic.type === "List";

          let isActualList;
          if (el.type === "ARRAY" || el.type === "LIST_LITERAL") {
            isActualList = true;
          } else if (el.type === "STRUCT_LITERAL") {
            isActualList = false;
          } else {
            isActualList = this.IRB.typeDepth(el) > 0;
          }

          if (expectsList && !isActualList) {
            this.IRB.emitError(
              "TypeError",
              `List ${name} expects nested list elements`,
              el,
            );
          }

          if (!expectsList && isActualList) {
            this.IRB.emitError(
              "TypeError",
              `List ${name} expects '${generic.type}' but got List`,
              el,
            );
          }

          if (isActualList && el.type !== "variable") {
            for (const child of el.elements) {
              validateDepth(child, generic.generic);
            }
          }
        };

        const pushRecursive = (listPtr, element, generic) => {
          if (element.type === "STRUCT_LITERAL") {
            const structName = this.IRB.getDeepestGeneric(generic);
            const structPtr = this.IRB.emitStructLiteral(structName, element);

            const struct = this.IRB.getStruct(structName);
            const isOpaqueElement = struct?.isBuiltin && struct?.isOpaque;

            if (!isOpaqueElement && structPtr.needsLoad) {
              const t = this.IRB.newTemp();
              this.IRB.emit(`${t} = load ptr, ptr ${structPtr.ptr}`);
              structPtr.ptr = t;
            }

            this.IRB.emit(
              `call void @_zen_list_push(ptr ${listPtr}, ptr ${structPtr.ptr})`,
            );
            return;
          }

          if (element.type === "variable") {
            const e = this.handleExpression(element);
            this.IRB.emitExpr(e);
            if (e.isList) {
              let listVal = e.ptr;
              if (e.needsLoad) {
                const t = this.IRB.newTemp();
                this.IRB.emit(`${t} = load ptr, ptr ${e.ptr}`);
                listVal = t;
              }
              const tmp = this.IRB.newTemp();
              this.IRB.emitAlloca(tmp, `ptr`);
              this.IRB.emit(`store ptr ${listVal}, ptr ${tmp}`);
              this.IRB.declareOneTime(
                "zen_retain",
                "declare void @zen_retain(ptr)",
              );
              this.IRB.emit(`call void @zen_retain(ptr ${listVal})`);
              this.IRB.emit(
                `call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`,
              );
              return;
            }
          }

          if (element.type === "ARRAY" || element.type === "LIST_LITERAL") {
            if (generic.type !== "List") {
              this.IRB.emitError(
                "TypeError",
                "nested list inside non-list generic",
                node,
              );
            }

            const innerGeneric = generic.generic;
            const innerDepth = this.IRB.getListDepth(innerGeneric);
            const innerDeepest = this.IRB.getDeepestGeneric(innerGeneric);
            const innerSize =
              innerDepth > 1 ? 8 : this.IRB.sizeOf(innerDeepest);

            const childList = this.IRB.newTemp();
            this.IRB.emit(
              `${childList} = call ptr @_zen_list_new(i64 ${innerSize})`,
            );
            this.IRB.emitListMeta(childList, innerDepth, innerDeepest);

            for (const child of element.elements) {
              pushRecursive(childList, child, innerGeneric);
            }

            const tmp = this.IRB.newTemp();
            this.IRB.emitAlloca(tmp, `ptr`);
            this.IRB.emit(`store ptr ${childList}, ptr ${tmp}`);
            this.IRB.emit(
              `call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`,
            );
            return;
          }

          const expr = this.handleExpression(element);
          this.IRB.emitExpr(expr);

          if (expr.isStruct) {
            const struct = this.IRB.getStruct(expr.type);

            if (struct.isBuiltin && struct.isOpaque) {
              let p = expr.ptr;
              if (!expr.needsLoad) {
                const tmp = this.IRB.newTemp();
                this.IRB.emitAlloca(tmp, `ptr`);
                this.IRB.emit(`store ptr ${expr.ptr}, ptr ${tmp}`);
                p = tmp;
              }
              if (this.IRB.isArcHandle(expr.type) && !expr.isTemp) {
                const hv = this.IRB.newTemp();
                this.IRB.emit(`${hv} = load ptr, ptr ${p}`);
                this.IRB.retainPtr(hv);
              }
              this.IRB.emit(
                `call void @_zen_list_push(ptr ${listPtr}, ptr ${p})`,
              );
              return;
            }

            const structSize = this.IRB.sizeOf(expr.type);
            this.IRB.declareOneTime(
              "llvm.memcpy.p0.p0.i64",
              "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
            );

            const tmp = this.IRB.newTemp();
            this.IRB.emitAlloca(tmp, `%${expr.type}`);
            if (!expr.isTemp) this.IRB.retainStructFields(tmp, expr.type);
            this.IRB.emit(
              `call void @llvm.memcpy.p0.p0.i64(ptr ${tmp}, ptr ${expr.ptr}, i64 ${structSize}, i1 false)`,
            );
            this.IRB.emit(
              `call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`,
            );
            return;
          }

          const elementLLVM = this.IRB.getListElementLLVM(generic);
          const tmp = this.IRB.newTemp();
          this.IRB.emitAlloca(tmp, `${elementLLVM}`);

          if (expr.type === "string" && !expr.isList && expr.isVarRef) {
            this.IRB.declareOneTime(
              "zen_retain",
              "declare void @zen_retain(ptr)",
            );
            this.IRB.emit(`call void @zen_retain(ptr ${expr.ptr})`);
          }

          let valueToStore = expr.ptr;

          this.IRB.emit(`store ${elementLLVM} ${valueToStore}, ptr ${tmp}`);
          this.IRB.emit(
            `call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`,
          );
        };

        const listTemp = this.IRB.newTemp();
        this.IRB.emit(
          `${listTemp} = call ptr @_zen_list_new(i64 ${elementSize})`,
        );

        this.IRB.declareOneTime(
          "zen_list_set_meta",
          "declare void @_zen_list_set_meta(ptr, i32, i32)",
        );
        this.IRB.emitListMeta(listTemp, depth, deepestType);

        rootList = listTemp;

        const validate = (el, expectedType) => {
          if (el.type === "STRUCT_LITERAL") {
            const structDef = this.IRB.getStruct(expectedType);
            if (!structDef) {
              this.IRB.emitError(
                "TypeError",
                `List ${name} expected struct instance but got ${expectedType}`,
                el,
              );
            }
            return;
          }

          if (el.type === "ARRAY" || el.type === "LIST") {
            for (const sub of el.elements) {
              validate(sub, expectedType);
            }
            return;
          }

          const actualType = this.infer.infer(el);

          if (actualType !== expectedType) {
            this.IRB.emitError(
              "TypeError",
              `List ${name} expected ${expectedType} but got ${actualType}`,
              node,
            );
          }
        };

        if (node.elements && node.elements.length > 0) {
          for (const el of node.elements) {
            validateDepth(el, elementGeneric); // unwrapped
            validate(el, type);
            pushRecursive(rootList, el, listGeneric); // wrapped
          }
        }

        return {
          ptr: rootList,
          llvmType: listLLVM,
          type: deepestType,
          generic: listGeneric,
          internalType: "List",
          isList: true,
          isGlobal: false,
          isConstant: false,
          needsLoad: false,
          isListLiteral: true,
        };
      } else {
        this.IRB.emitError(
          "TypeError",
          "cannot determine element type for this list literal — assign it to a typed variable first (e.g. 'List<int> a = [1, 2, 3]')",
          node,
        );
      }
    }

    if (node.type === "TERNARY") {
      const res = this.ternary.ternary(node);

      return res;
    }

    if (node.type === "MEMBER_ACCESS") {
      const { base, fields } = this.IRB.resolveMemberChain(node);

      // namespace resolve

      if (
        this.IRB.hasVar(base.name, node) &&
        this.IRB.getVar(base.name, node)?.type === "namespace"
      ) {
        const n = this.IRB.getVar(base.name, node);

        const namespace = base.name;
        const path = this.IRB.getMemberPath(node);

        const members = path.split("_").slice(1);
        const memberPath = members.join("_");

        const memberName = `_${path}`;

        if (!n.members[memberName]) {
          this.IRB.emitError(
            "ReferenceError",
            `${namespace}.${members.join(".")} does not exist`,
            node.object,
          );
        }

        const callNode = {
          isInbuilt: true,
          type: "CALL",
          name: memberName,
          args: node.args,
          isAwait: node.isAwait,
        };

        return this.call.handleCall(callNode, true);
      }

      // enum

      if (base.type === "variable" && this.IRB.enums?.has(base.name)) {
        const enumInfo = this.IRB.enums.get(base.name);

        if (!enumInfo.members.has(node.field)) {
          this.IRB.emitError(
            "ReferenceError",
            `Enum '${base.name}' has no member '${node.field}'`,
            node,
          );
        }

        const value = enumInfo.members.get(node.field);

        return {
          ptr: value,
          type: "int",
          llvmType: "i32",
          local: [],
          global: [],
          isVarRef: false,
          isConstant: true,
        };
      }

      let object;

      if (base.type === "THIS") {
        object = {
          ptr: "%this",
          type: this.IRB.currentStruct,
          llvmType: `%${this.IRB.currentStruct}`,
          local: [],
          global: [],
          isStruct: true,
          isVarRef: false,
          isTHIS: true,
        };
      } else {
        object = this.handleExpression(base);
      }

      this.IRB.emitExpr(object);

      if (
        PRIMITIVE_TYPES.includes(object.type) &&
        !object.isList &&
        !object.isStruct
      ) {
        this.IRB.emitError(
          "TypeError",
          `'${object.type}' has no property or method '${fields[0]}'`,
          node,
        );
      }

      // struct chain
      if (object.isStruct) {
        let structName = object.type;
        let basePtr = object.ptr;

        let fieldInfo = null;
        let fieldAddr = null;

        // WALK CHAIN

        for (let i = 0; i < fields.length; i++) {
          const LIST_PROPS = [
            "push",
            "pop",
            "contains",
            "removeAt",
            "clear",
            "length",
            "capacity",
            "join",
            "indexOf",
          ];

          if (fieldInfo?.isList && LIST_PROPS.includes(fields[i])) {
            let t = this.IRB.newTemp();

            this.IRB.emit(`${t} = load ptr, ptr ${basePtr}`);

            this.IRB.declareOneTime(
              "ZenList",
              "%ZenList = type { ptr, i32, i32, i64, i32, i32 }",
            );

            const fakeObject = {
              ptr: t,
              slotPtr: basePtr,
              type: fieldInfo?.type,
              llvmType: fieldInfo?.llvmType,
              local: [],
              global: [],
              isList: true,
              isVarRef: true,
              generic: fieldInfo?.generic,
            };

            return this.IRB.handleListProperty(t, fakeObject, node.field, node);
          }

          if (!this.IRB.hasStruct(structName)) {
            if (node?.args && i === fields.length - 1) {
              this.IRB.emitError(
                "TypeError",
                `field '${fields[i]}' is not callable`,
                node,
              );
            }
            this.IRB.emitError(
              "ReferenceError",
              `Cannot access field '${fields[i]}' on non-struct type '${structName}'`,
              node,
            );
          }

          const structInfo = this.IRB.getStruct(structName);

          if (!structInfo) {
            this.IRB.emitError(
              "InternalError",
              `Unknown struct '${structName}'`,
              node,
            );
          }

          if (
            structInfo.isBuiltin &&
            structInfo.isOpaque &&
            object.needsLoad &&
            i === 0
          ) {
            const t = this.IRB.newTemp();
            this.IRB.emit(`${t} = load ptr, ptr ${basePtr}`);
            basePtr = t;
          }

          const currentField = fields[i];

          if (BUILTIN_STRUCTS.includes(structName)) {
            // diff prop and method call

            const isLastField = i === fields.length - 1;
            const isCall = isLastField && Array.isArray(node?.args);

            if (isCall) {
              const builtin = this.IRB.handleBuiltinStructMethod(
                structName,
                currentField,
                base,
                basePtr,
                node,
                object,
                fieldAddr,
              );

              if (builtin) {
                if (
                  i === 0 &&
                  object.isTemp &&
                  this.IRB.isArcHandle(structName)
                ) {
                  this.IRB.declareOneTime(
                    "zen_release",
                    "declare void @zen_release(ptr)",
                  );
                  builtin.local.push(`call void @zen_release(ptr ${basePtr})`);
                }
                return builtin;
              }
            } else {
              const builtin = this.IRB.handleBuiltinStructProp(
                structName,
                currentField,
                base,
                basePtr,
                node,
                object,
              );

              if (builtin) return builtin;
            }
          }

          const possibleMethod = `${structName}_${currentField}`;

          const isMethod = this.IRB.functions.has(possibleMethod);

          if (isMethod) {
            if (!Array.isArray(node?.args)) {
              this.IRB.emitError(
                "TypeError",
                `method '${currentField}' must be called with '()'`,
                node,
              );
            }

            const fn = this.IRB.getFunction(possibleMethod);

            if (fn?.isPrivate && !(object?.isTHIS && i === 0)) {
              this.IRB.emitError(
                "SemanticError",
                `Cannot access private method '${currentField}' in struct '${structName}'`,
                node,
              );
            }

            const args = [];
            const callArgs = [];

            const finalArgs = [...(node.args || [])];

            for (let i = finalArgs.length; i < fn.params.length; i++) {
              const param = fn.params[i];

              if (param.default) {
                finalArgs.push(param.default);
              }
            }

            // implicit this
            args.push(`ptr ${basePtr}`);

            // method args
            for (let i = 0; i < finalArgs.length; i++) {
              const argNode = finalArgs[i];

              let arg;

              if (argNode.type === "FUNCTION_DECLARATION") {
                if (!this.IRB.stdlibMode) {
                  const stdlibSet = new Set([...RESERVED_FUNCTIONS]);

                  if (stdlibSet.has(argNode.name)) {
                    this.IRB.emitError(
                      "ReservedFunctionError",
                      `${argNode.name} is a reserved function name`,
                      argNode,
                    );
                  }
                }

                const returnType =
                  argNode.returnType === "void"
                    ? "void"
                    : argNode.returnType.type;

                const retGeneric =
                  returnType === "List"
                    ? this.IRB.getDeepestGeneric(argNode.returnType.generic)
                    : returnType;

                const generic =
                  returnType === "List" ? argNode.returnType : null;

                const data = {
                  name: argNode.name,
                  returnType,
                  params: argNode.params,
                  retGeneric,
                  generic,
                  isInline: true,
                  hasVarArgs: argNode.params.some((p) => p.isRest),
                  nativeReturnABI: BUILTIN_STRUCT_ABI.includes(returnType),
                  isThread: false,
                  isDeclaration: false,
                  isExtern: false,
                };

                this.IRB.anonymFunctions.set(argNode.name, data);

                arg = this.func.handleFunction(argNode, true);
              } else if (argNode.type === "STRUCT_LITERAL") {
                const sType = fn.params[i]?.type?.type || fn.params[i]?.type;
                arg = {
                  ...this.IRB.emitStructLiteral(sType, argNode),
                  type: sType,
                  isStruct: true,
                  isTemp: true,
                };
                this.IRB.emitExpr(arg);
              } else if (argNode.type === "ARRAY") {
                const param = fn.params[i];
                const wrapped = param?.type;

                const listGeneric = {
                  generic: wrapped?.generic,
                  type: this.IRB.getDeepestGeneric(wrapped),
                  depth: this.IRB.getListDepth(wrapped),
                };

                arg = this.handleExpression(argNode, false, listGeneric);
                this.IRB.emitExpr(arg);
              } else {
                arg = this.handleExpression(argNode);
                this.IRB.emitExpr(arg);
              }

              callArgs.push(arg);

              const expectedType = fn.params[i]?.type?.type || fn.params?.type;

              if (arg?.isStruct && BUILTIN_STRUCT_ABI.includes(arg.type)) {
                let value = arg.ptr;

                if (arg.needsLoad) {
                  const tmp = this.IRB.newTemp();
                  local.push(`${tmp} = load ptr, ptr ${arg.ptr}`);
                  value = tmp;
                }

                args.push(`ptr ${value}`);
              } else if (arg?.isStruct && BUILTIN_STRUCTS.includes(arg.type)) {
                let value = arg.ptr;

                if (arg.needsLoad) {
                  const tmp = this.IRB.newTemp();
                  local.push(`${tmp} = load ptr, ptr ${arg.ptr}`);
                  value = tmp;
                }

                args.push(`ptr ${value}`);
              } else if (arg?.isStruct) {
                args.push(`ptr ${arg.ptr}`);
              } else if (arg?.needsLoad) {
                const tmp = this.IRB.newTemp();

                local.push(`${tmp} = load ${arg.llvmType}, ptr ${arg.ptr}`);

                args.push(`${arg.llvmType} ${tmp}`);
              } else {
                let llvmType = arg.llvmType;

                args.push(`${llvmType} ${arg.ptr}`);
              }
            }

            const hasRest = fn.params.some((p) => p.isRest);
            let restListPtr = null;
            let restIsString = false;
            let restIndex = -1;

            if (hasRest) {
              restIndex = fn.params.findIndex((p) => p.isRest);

              this.IRB.declareOneTime(
                "zen_list_new",
                "declare ptr @_zen_list_new(i64)",
              );

              this.IRB.declareOneTime(
                "zen_list_push",
                "declare void @_zen_list_push(ptr, ptr)",
              );

              this.IRB.declareOneTime(
                "ZenList",
                `%ZenList = type { ptr, i32, i32, i64, i32, i32 }`,
              );

              // args contains implicit `this` at index 0,
              // so restIndex refers to node.args
              const restArgs = node.args.slice(restIndex);

              const restParam = fn.params[restIndex];

              const expectedType = restParam?.type?.type || restParam?.type;

              const first = restArgs[0];

              if (!first) {
                this.IRB.emitError(
                  "TypeError",
                  `Rest parameter expects at least 1 argument`,
                  node,
                );
              }

              // Validate rest argument types
              const firstArg = callArgs[restIndex];
              const inferredType = firstArg?.type;

              if (
                expectedType &&
                inferredType &&
                expectedType !== inferredType
              ) {
                this.IRB.emitError(
                  "TypeError",
                  `Rest parameter expects ${expectedType} but got ${inferredType}`,
                  node,
                );
              }

              for (let i = 0; i < restArgs.length; i++) {
                const arg = callArgs[restIndex + i];

                if (expectedType && arg.type !== expectedType) {
                  this.IRB.emitError(
                    "TypeError",
                    `Rest parameter expects ${expectedType} but got ${arg.type}`,
                    node,
                  );
                }
              }

              const elementSize = this.IRB.sizeOf(inferredType);

              const llvmType = this.IRB.getLLVMType(inferredType);

              const listPtr = this.IRB.newTemp();

              local.push(
                `${listPtr} = call ptr @_zen_list_new(i64 ${elementSize})`,
              );
              this.IRB.declareOneTime(
                "zen_list_set_meta",
                "declare void @_zen_list_set_meta(ptr, i32, i32)",
              );
              if (inferredType === "string") {
                local.push(
                  `call void @_zen_list_set_meta(ptr ${listPtr}, i32 1, i32 ${this.IRB.getListTypeCode("string")})`,
                );
              }
              restListPtr = listPtr;
              restIsString = inferredType === "string";

              for (const restNode of restArgs) {
                const arg = callArgs[restIndex + restArgs.indexOf(restNode)];

                if (arg.isList) {
                  args.push(`ptr ${arg.ptr}`);
                  continue;
                }

                let value = arg.ptr;

                if (arg.needsLoad) {
                  const tmp = this.IRB.newTemp();

                  local.push(`${tmp} = load ${arg.llvmType}, ptr ${arg.ptr}`);

                  value = tmp;
                }

                const tmp = this.IRB.newTemp();

                this.IRB.emitAlloca(tmp, llvmType);

                local.push(`store ${llvmType} ${value}, ptr ${tmp}`);

                local.push(
                  `call void @_zen_list_push(ptr ${listPtr}, ptr ${tmp})`,
                );

                if (inferredType === "string") {
                  if (arg.isTemp || arg.kind === "literal") {
                    arg.isTemp = false;
                    arg.kind = "moved";
                  } else {
                    this.IRB.declareOneTime(
                      "zen_retain",
                      "declare void @zen_retain(ptr)",
                    );
                    local.push(`call void @zen_retain(ptr ${value})`);
                  }
                }
              }

              args.splice(1 + restIndex, restArgs.length);

              args.push(`ptr ${listPtr}`);
            }

            this.IRB.validateCallArgs(fn, callArgs, hasRest, restIndex, node);

            // void method
            if (fn.returnType.type === "void") {
              if (fn.isThread) {
                this.IRB.declareOneTime(
                  "_zen_thread",
                  "declare void @_zen_thread(ptr, ptr)",
                );

                const { ctx, trampolineName } = this.IRB.createThreadArgContext(
                  possibleMethod,
                  fn,
                  callArgs,
                  args,
                  local,
                );

                local.push(
                  `call void @_zen_thread(ptr @${trampolineName}, ptr ${ctx})`,
                );
              } else {
                local.push(`call void @${possibleMethod}(${args.join(", ")})`);
                this.IRB.freeTempStringArgs(callArgs, local);
                if (restIsString) {
                  this.IRB.declareOneTime(
                    "zen_release",
                    "declare void @zen_release(ptr)",
                  );
                  local.push(`call void @zen_release(ptr ${restListPtr})`);
                }
                if (fn?.isMethod) this.IRB.releaseTempListArgs(callArgs, local);
              }

              this.IRB.releaseTempBase(
                object,
                basePtr,
                structName,
                fields,
                local,
              );

              return {
                ptr: null,
                type: "void",
                llvmType: "void",
                local,
                global: [],
                isVarRef: false,
              };
            }

            const retType = this.IRB.getLLVMType(fn.returnType.type);

            const isStruct = this.IRB.hasStruct(fn.returnType.type);

            const structInfo = isStruct
              ? this.IRB.getStruct(fn.returnType.type)
              : null;

            const isOpaqueStruct =
              structInfo?.isBuiltin ||
              BUILTIN_STRUCT_ABI.includes(fn.returnType.type);

            // opaque builtin struct returned as a plain ptr handle, no sret
            if (isOpaqueStruct) {
              const tmp = this.IRB.newTemp();

              local.push(
                `${tmp} = call ptr @${possibleMethod}(${args.join(", ")})`,
              );
              this.IRB.freeTempStringArgs(callArgs, local);
              if (restIsString) {
                this.IRB.declareOneTime(
                  "zen_release",
                  "declare void @zen_release(ptr)",
                );
                local.push(`call void @zen_release(ptr ${restListPtr})`);
              }
              this.IRB.releaseTempBase(
                object,
                basePtr,
                structName,
                fields,
                local,
              );

              return {
                ptr: tmp,
                type: fn.returnType.type,
                llvmType: "ptr",
                isStruct: true,
                isVarRef: false,
                isTemp: true,
                local,
                global: [],
              };
            }

            // sret
            if (isStruct) {
              const tmp = this.IRB.newTemp();

              this.IRB.emitAlloca(tmp, `${retType}`);

              const sretArgs = [`ptr sret(${retType}) ${tmp}`, ...args];

              local.push(
                `call void @${possibleMethod}(${sretArgs.join(", ")})`,
              );
              this.IRB.freeTempStringArgs(callArgs, local);
              if (restIsString) {
                this.IRB.declareOneTime(
                  "zen_release",
                  "declare void @zen_release(ptr)",
                );
                local.push(`call void @zen_release(ptr ${restListPtr})`);
              }
              if (fn?.isMethod) this.IRB.releaseTempListArgs(callArgs, local);

              this.IRB.releaseTempBase(
                object,
                basePtr,
                structName,
                fields,
                local,
              );

              return {
                ptr: tmp,
                type: fn.returnType.type,
                llvmType: retType,
                isStruct: true,
                isVarRef: false,
                isTemp: true,
                isUserMethod: true,
                local,
                global: [],
              };
            }

            // primitive / list-returning method
            const tmp = this.IRB.newTemp();

            local.push(
              `${tmp} = call ${retType} @${possibleMethod}(${args.join(", ")})`,
            );
            this.IRB.freeTempStringArgs(callArgs, local);
            if (restIsString) {
              this.IRB.declareOneTime(
                "zen_release",
                "declare void @zen_release(ptr)",
              );
              local.push(`call void @zen_release(ptr ${restListPtr})`);
            }
            if (fn?.isMethod) this.IRB.releaseTempListArgs(callArgs, local);

            this.IRB.releaseTempBase(
              object,
              basePtr,
              structName,
              fields,
              local,
            );

            const isList = fn.returnType.type === "List";

            return {
              ptr: tmp,
              type: isList ? fn.retGeneric : fn.returnType.type,
              llvmType: retType,
              local,
              retGeneric: fn.retGeneric,
              generic: fn.generic,
              isList,
              isStruct: false,
              global: [],
              isVarRef: false,
              needsLoad: false,
              isDirectCall: true,
              isUserMethod: true,
              isTemp: !isList && fn.returnType.type === "string",
            };
          }

          // FIELD USED AS METHOD CHECK
          const isLastField = i === fields.length - 1;

          if (isLastField && node?.args) {
            const fieldIndex = structInfo.fieldMap[currentField];

            if (fieldIndex !== undefined) {
              this.IRB.emitError(
                "TypeError",
                `field '${currentField}' is not callable`,
                node,
              );
            }
          }

          // FIELD LOOKUP

          const fieldIndex = structInfo.fieldMap[currentField];

          if (fieldIndex === undefined) {
            const isCall = isLastField && node?.args;
            this.IRB.emitError(
              "ReferenceError",
              isCall
                ? `Unknown method '${currentField}' in struct '${structName}'`
                : `Unknown field '${currentField}' in struct '${structName}'`,
              node,
            );
          }

          fieldInfo = structInfo.layout[fieldIndex];

          if (fieldInfo?.isPrivate && !(object?.isTHIS && i === 0)) {
            this.IRB.emitError(
              "SemanticError",
              `Cannot access private field '${currentField}' in struct '${structName}'`,
              node,
            );
          }

          const isList = fieldInfo.isList;
          const ptr = this.IRB.newTemp();

          this.IRB.emit(
            `${ptr} = getelementptr %${structName}, %${structName}* ${basePtr}, i32 0, i32 ${fieldIndex}`,
          );
          basePtr = ptr;
          fieldAddr = ptr;

          structName = fieldInfo.type;

          if (
            !isList &&
            this.IRB.hasStruct(structName) &&
            i !== fields.length - 1
          ) {
            const nextStructInfo = this.IRB.getStruct(structName);
            if (
              nextStructInfo?.isBuiltin &&
              nextStructInfo?.isOpaque &&
              structName !== "Ptr"
            ) {
              const loaded = this.IRB.newTemp();
              this.IRB.emit(`${loaded} = load ptr, ptr ${basePtr}`);
              basePtr = loaded;
            }
          }
        }

        // STRUCT FIELD TYPES

        const isList = fieldInfo.isList;

        // LIST RETURN

        if (isList) {
          this.IRB.declareOneTime(
            "ZenList",
            "%ZenList = type { ptr, i32, i32, i64, i32, i32 }",
          );

          if (object?.isTemp && object?.isStruct && !object?.fromParam) {
            const lv = this.IRB.newTemp();
            this.IRB.emit(`${lv} = load ptr, ptr ${basePtr}`);
            this.IRB.declareOneTime(
              "zen_retain",
              "declare void @zen_retain(ptr)",
            );
            this.IRB.emit(`call void @zen_retain(ptr ${lv})`);
            this.IRB.releaseStructFields(object.ptr, object.type);
            return {
              ptr: lv,
              type: fieldInfo.type,
              llvmType: "ptr",
              local: [],
              global: [],
              isList: true,
              isTemp: true,
              isVarRef: false,
              generic: fieldInfo.generic,
              needsLoad: false,
            };
          }

          return {
            ptr: basePtr,
            type: fieldInfo.type,
            llvmType: "ptr",
            local: [],
            global: [],
            isList: true,
            isVarRef: true,
            generic: fieldInfo.generic,
            needsLoad: true,
          };
        }

        const finalType = fieldInfo.llvmType;

        const isArray = finalType?.startsWith("[") || finalType?.isArray;
        const isStructField = this.IRB.hasStruct(structName);
        const fieldStructInfo = isStructField
          ? this.IRB.getStruct(structName, node)
          : null;
        const isOpaqueField =
          fieldStructInfo?.isBuiltin && fieldStructInfo?.isOpaque;

        if (isArray || (isStructField && !isOpaqueField)) {
          // inline struct — GEP address is the value, no load
          return {
            ptr: basePtr,
            addr: basePtr,
            type: structName,
            llvmType: finalType,
            local,
            isStruct: isStructField,
            global: [],
            isVarRef: false,
          };
        }

        if (isOpaqueField) {
          // opaque built-in struct field (HttpRequest, Map, ...) — field stores a ptr, must load it
          const val = this.IRB.newTemp();
          local.push(`${val} = load ptr, ptr ${basePtr}`);

          return {
            ptr: val,
            addr: basePtr,
            type: structName,
            llvmType: "ptr",
            local,
            isStruct: true,
            global: [],
            isVarRef: false,
            needsLoad: false,
          };
        }

        //  normal scalar load
        const val = this.IRB.newTemp();
        local.push(`${val} = load ${finalType}, ptr ${basePtr}`);

        // field of a temporary struct: hand out an owned string, drop the temp's references
        if (object?.isTemp && object?.isStruct && !object?.fromParam) {
          if (structName === "string") {
            this.IRB.declareOneTime(
              "zen_retain",
              "declare void @zen_retain(ptr)",
            );
            local.push(`call void @zen_retain(ptr ${val})`);
          }
          this.IRB.releaseStructFields(object.ptr, object.type, local);
          return {
            ptr: val,
            addr: basePtr,
            type: structName,
            llvmType: finalType,
            local,
            global: [],
            isVarRef: false,
            isTemp: structName === "string",
          };
        }

        return {
          ptr: val,
          addr: basePtr,
          type: structName,
          llvmType: finalType,
          local,
          global: [],
          isVarRef: true,
        };
      }

      // list  / struct

      let structName = object.type;
      let basePtr = object.ptr;
      const isList = object?.isList;

      if (isList) {
        const o = object;

        let listPtr = this.IRB.newTemp();

        if (!o.fromParam && o.needsLoad) {
          this.IRB.emit(`${listPtr} = load ptr, ptr ${o.ptr}`);
        } else {
          listPtr = o.ptr;
        }

        const field = node.field;

        o.name = base?.array?.o?.name;

        return this.IRB.handleListProperty(listPtr, o, field, node);
      }

      let fieldInfo;

      // walk struct
      for (let i = 0; i < fields.length; i++) {
        const structInfo = this.IRB.getStruct(structName, node);

        const fieldIndex = structInfo.fieldMap[fields[i]];

        fieldInfo = structInfo.layout[fieldIndex];

        const ptr = this.IRB.newTemp();

        const useOpaquePtr = object?.isRet || object?.fromParam;

        this.IRB.emit(
          useOpaquePtr
            ? `${ptr} = getelementptr inbounds %${structName}, ptr ${basePtr}, i32 0, i32 ${fieldIndex}`
            : `${ptr} = getelementptr %${structName}, %${structName}* ${basePtr}, i32 0, i32 ${fieldIndex}`,
        );

        basePtr = ptr;

        structName = fieldInfo.type;
      }

      const finalType = fieldInfo.llvmType;

      const isArray = finalType?.startsWith("[") || finalType?.isArray;
      const isStruct = this.IRB.hasStruct(structName);
      const fieldStructInfo = isStruct
        ? this.IRB.getStruct(structName, node)
        : null;
      const isOpaqueField =
        fieldStructInfo?.isBuiltin && fieldStructInfo?.isOpaque;

      if (isArray || (isStruct && !isOpaqueField)) {
        // inline struct — GEP address is the value, no load
        return {
          ptr: basePtr,
          addr: basePtr,
          type: structName,
          llvmType: finalType,
          local,
          isStruct: isStruct,
          global: [],
          isVarRef: false,
        };
      }

      if (isOpaqueField) {
        // opaque built-in struct field (HttpRequest, Map, ...) — field stores a ptr, must load it
        const val = this.IRB.newTemp();
        local.push(`${val} = load ptr, ptr ${basePtr}`);

        return {
          ptr: val,
          addr: basePtr,
          type: structName,
          llvmType: "ptr",
          local,
          isStruct: true,
          global: [],
          isVarRef: false,
        };
      }

      //  normal scalar load
      const val = this.IRB.newTemp();
      local.push(`${val} = load ${finalType}, ptr ${basePtr}`);

      // field of a temporary struct: hand out an owned string, drop the temp's references
      if (object?.isTemp && object?.isStruct && !object?.fromParam) {
        if (structName === "string") {
          this.IRB.declareOneTime(
            "zen_retain",
            "declare void @zen_retain(ptr)",
          );
          local.push(`call void @zen_retain(ptr ${val})`);
        }
        this.IRB.releaseStructFields(object.ptr, object.type, local);
        return {
          ptr: val,
          addr: basePtr,
          type: structName,
          llvmType: finalType,
          local,
          global: [],
          isVarRef: false,
          isTemp: structName === "string",
        };
      }

      return {
        ptr: val,
        addr: basePtr,
        type: structName,
        llvmType: finalType,
        local,
        global: [],
        isVarRef: true,
      };
    }

    if (node.type === "ARRAY_ACCESS") {
      const buildAccess = (n) => {
        if (n.type !== "ARRAY_ACCESS") {
          return this.handleExpression(n);
        }

        const base = buildAccess(n.array);

        if (base?.internalType === "char") {
          this.IRB.emitError(
            "TypeError",
            "Cannot index into a character value",
            n,
          );
        }

        if (base.local?.length) {
          local.push(...base.local);
        }

        if (base.global?.length) global.push(...base.global);

        if (n.index.type === "UNARY_EXPRESSION" && n.index.operator === "-") {
          this.IRB.emitError(
            "ArrayError",
            `Array index must be a non-negative integer`,
            n.index,
          );
        }
        const index = this.handleExpression(n.index);

        this.IRB.emitExpr(index);

        const ptr = this.IRB.newTemp();

        if (base.isVarArg) {
          local.push(
            `${ptr} = getelementptr ptr, ptr %varargs, i32 ${index.ptr}`,
          );
          return {
            ptr,
            type: base.type,
            addr: ptr,
            isList: false,
            llvmType: this.IRB.getLLVMType(base.type),
            endLabel: null,
            postOrPrefix: false,
            isArray: false,
            isVarArg: true,
          };
        }

        if (base.isList) {
          let listTemp = this.IRB.newTemp();

          if (
            base.isMapValue ||
            base.fromParam ||
            base?.isDirectCall ||
            base?.isListLiteral
          ) {
            listTemp = base.ptr;
          } else {
            local.push(`${listTemp} = load ptr, ptr ${base.ptr}`);
          }

          this.IRB.declareOneTime(
            "zen_list_get",
            "declare ptr @_zen_list_get(ptr, i32)",
          );

          const elemPtr = this.IRB.newTemp();

          local.push(
            `${elemPtr} = call ptr @_zen_list_get(ptr ${listTemp}, i32 ${index.ptr})`,
          );

          const nextGeneric = base.generic?.generic;

          const normalizedGeneric = this.IRB.normalizeGeneric(nextGeneric);

          const isNested = normalizedGeneric?.type === "List";

          const isStruct = !isNested && this.IRB.hasStruct(base.type);
          const isOpaque =
            isStruct &&
            this.IRB.getStruct(base.type)?.isBuiltin &&
            this.IRB.getStruct(base.type)?.isOpaque;

          if (base.isDirectCall && !isStruct) {
            const ll = isNested ? "ptr" : this.IRB.getLLVMType(base.type);
            const elem = this.IRB.newTemp();
            local.push(`${elem} = load ${ll}, ptr ${elemPtr}`);
            if (ll === "ptr") {
              this.IRB.declareOneTime(
                "zen_retain",
                "declare void @zen_retain(ptr)",
              );
              local.push(`call void @zen_retain(ptr ${elem})`);
            }
            this.IRB.declareOneTime(
              "zen_release",
              "declare void @zen_release(ptr)",
            );
            local.push(`call void @zen_release(ptr ${listTemp})`);
            return {
              ptr: elem,
              type: base.type,
              isList: isNested,
              isTemp: ll === "ptr",
              generic: normalizedGeneric,
              llvmType: ll,
              endLabel: null,
              postOrPrefix: false,
              isArray: false,
              isStruct: false,
              needsLoad: false,
            };
          }

          return {
            ptr: elemPtr,
            type: base.type,
            addr: elemPtr,
            isList: isNested,
            isListAccess: true,
            generic: normalizedGeneric,
            llvmType: isNested ? "ptr" : this.IRB.getLLVMType(base.type),
            endLabel: null,
            postOrPrefix: false,
            isArray: false,
            isStruct,
            needsLoad: !isStruct || isOpaque,
          };
        }

        // string index access

        if (base.type === "string") {
          let strPtr = base.ptr ?? base.addr;

          if (base.needsLoad) {
            const loaded = this.IRB.newTemp();
            local.push(`${loaded} = load ptr, ptr ${strPtr}`);
            strPtr = loaded;
          }

          this.IRB.declareOneTime(
            "zen_str_check",
            "declare void @_zen_str_check(ptr, i32)",
          );
          local.push(
            `call void @_zen_str_check(ptr ${strPtr}, i32 ${index.ptr})`,
          );

          local.push(
            `${ptr} = getelementptr i8, ptr ${strPtr}, i32 ${index.ptr}`,
          );

          const t = this.IRB.newTemp();
          local.push(`${t} = load i8, ptr ${ptr}`);
          this.IRB.declareOneTime(
            "zen_char_to_string",
            "declare ptr @_zen_char_to_string(i8)",
          );
          const tem = this.IRB.newTemp();
          local.push(`${tem} = call ptr @_zen_char_to_string(i8 ${t})`);

          return {
            addr: tem,
            ptr: tem,
            llvmType: "ptr",
            type: "string",
            internalType: "char", // only for internal use,
            needsLoad: false,
            local: base.local || [],
            global: [],
            isTemp: true,
          };
        }

        if (!base.isArray && !base.llvmType?.startsWith("[")) {
          this.IRB.emitError(
            "TypeError",
            `cannot index into type '${base.type}'`,
            n,
          );
        }

        // fixed size array
        const basePtr = base.addr ?? base.ptr;

        const elemPtr = this.IRB.newTemp();

        local.push(
          `${elemPtr} = getelementptr ${base.llvmType}, ptr ${basePtr}, i32 0, i32 ${index.ptr}`,
        );

        const elemType = this.IRB.getElementType(base.llvmType);

        return {
          ptr: elemPtr,
          addr: elemPtr,
          llvmType: elemType,
          type: base.type,
          local: base.local || [],
          global: [],
          needsLoad: true,
          isArrayAccess: true,
        };
      };

      const final = buildAccess(node);

      const val = this.IRB.newTemp();

      const isStruct = final?.isStruct;

      let resultPtr = final.ptr;
      let resultAddr = final?.addr;
      const needsLoad = final?.needsLoad;

      if (!isStruct && needsLoad) {
        local.push(`${val} = load ${final.llvmType}, ptr ${final.addr}`);
        final.needsLoad = false;

        resultPtr = val;
      }

      return {
        ptr: resultPtr,
        raw: resultAddr,
        addr: resultAddr,
        type: final.type,
        llvmType: final.llvmType,
        local,
        isList: final.isList,
        global: [],
        endLabel: null,
        postOrPrefix: false,
        isArray: final.isArray,
        isStruct,
        internalType: final?.internalType,
        generic: final?.generic,
        needsLoad: final.needsLoad,
        isListAccess: final?.isListAccess,
        isTemp: final?.isTemp,
      };
    }

    if (node.type === "CALL") {
      return this.call.handleCall(node, true, globalScope);
    }

    if (node.type === "UNARY_EXPRESSION") {
      const val = this.handleExpression(node.argument, globalScope);

      if (val.isList || this.IRB.hasStruct(val.type)) {
        const displayType = val.isList ? "List" : val.type;

        this.IRB.emitError(
          "TypeError",
          `unary operators cannot be applied to type '${displayType}'`,
          node,
        );
      }

      const local = this.IRB.makeSink();
      const global = [...(val.global || [])];

      const v = val.ptr;

      if (node.argument.type === "string") {
        this.IRB.emitError(
          "TypeError",
          "unary operators cannot be applied to type 'string'",
          node,
        );
      }

      // LOGICAL NOT (!)

      if (node.operator === "!") {
        let boolVal;

        if (val.type === "byte") {
          const promoted = this.IRB.newTemp();

          local.push(`${promoted} = sext i8 ${v} to i32`);

          const t = this.IRB.newTemp();

          local.push(`${t} = icmp ne i32 ${promoted}, 0`);

          boolVal = t;
        } else if (val.type === "int") {
          const t = this.IRB.newTemp();

          local.push(`${t} = icmp ne i32 ${v}, 0`);

          boolVal = t;
        } else if (val.type === "long") {
          const t = this.IRB.newTemp();

          local.push(`${t} = icmp ne i64 ${v}, 0`);

          boolVal = t;
        } else if (val.type === "double") {
          const t = this.IRB.newTemp();

          local.push(`${t} = fcmp une double ${v}, 0.0`);

          boolVal = t;
        } else if (val.type === "bool") {
          boolVal = v;
        } else {
          this.IRB.emitError(
            "TypeError",
            `Cannot apply ! to ${val.type}`,
            node,
          );
        }

        const res = this.IRB.newTemp();

        local.push(`${res} = xor i1 ${boolVal}, true`);

        return {
          ptr: res,
          type: "bool",
          llvmType: "i1",
          local,
          global,
          endLabel: val.endLabel || null,
          postOrPrefix: false,
          isVarRef: false,
        };
      }

      // BITWISE NOT (~)
      // byte -> int

      if (node.operator === "~") {
        if (!["byte", "int", "long"].includes(val.type)) {
          this.IRB.emitError(
            "TypeError",
            `Cannot apply ~ to ${val.type}`,
            node,
          );
        }

        let operand = v;
        let llvmType = val.llvmType;
        let resultType = val.type;

        // byte promotes to int
        if (val.type === "byte") {
          const promoted = this.IRB.newTemp();

          local.push(`${promoted} = sext i8 ${v} to i32`);

          operand = promoted;
          llvmType = "i32";
          resultType = "int";
        }

        const result = this.IRB.newTemp();

        local.push(`${result} = xor ${llvmType} ${operand}, -1`);

        return {
          ptr: result,
          type: resultType,
          llvmType,
          local,
          global,
          endLabel: null,
          postOrPrefix: false,
          isVarRef: false,
        };
      }

      // NEGATION (-)

      if (node.operator === "-") {
        // Literal

        if (val.kind === "literal") {
          // byte literal promotes to int
          if (val.type === "byte") {
            return {
              ptr: `-${v}`,
              type: "byte",
              llvmType: "i8",
              local,
              global,
              postOrPrefix: false,
              endLabel: null,
              isVarRef: false,
            };
          }

          if (val.type === "int") {
            return {
              ptr: `-${v}`,
              type: "int",
              llvmType: "i32",
              local,
              global,
              postOrPrefix: false,
              endLabel: null,
              isVarRef: false,
            };
          }

          if (val.type === "long") {
            return {
              ptr: `-${v}`,
              type: "long",
              llvmType: "i64",
              local,
              global,
              postOrPrefix: false,
              endLabel: null,
              isVarRef: false,
            };
          }

          if (val.type === "double") {
            return {
              ptr: `-${v}`,
              type: "double",
              llvmType: "double",
              local,
              global,
              postOrPrefix: false,
              endLabel: null,
              isVarRef: false,
            };
          }
        }

        if (val.type === "byte") {
          const tm = this.IRB.newTemp();

          local.push(`${tm} = sub i8 0, ${v}`);

          return {
            ptr: tm,
            type: "byte",
            llvmType: "i8",
            local,
            global,
            postOrPrefix: false,
            endLabel: null,
            isVarRef: false,
          };
        }

        // int

        if (val.type === "int") {
          const tm = this.IRB.newTemp();

          local.push(`${tm} = sub i32 0, ${v}`);

          return {
            ptr: tm,
            type: "int",
            llvmType: "i32",
            local,
            global,
            postOrPrefix: false,
            endLabel: null,
            isVarRef: false,
          };
        }

        // long

        if (val.type === "long") {
          const tm = this.IRB.newTemp();

          local.push(`${tm} = sub i64 0, ${v}`);

          return {
            ptr: tm,
            type: "long",
            llvmType: "i64",
            local,
            global,
            postOrPrefix: false,
            endLabel: null,
            isVarRef: false,
          };
        }

        // double

        if (val.type === "double") {
          const tm = this.IRB.newTemp();

          local.push(`${tm} = fsub double 0.0, ${v}`);

          return {
            ptr: tm,
            type: "double",
            llvmType: "double",
            local,
            global,
            postOrPrefix: false,
            endLabel: null,
            isVarRef: false,
          };
        }

        this.IRB.emitError("TypeError", `Cannot apply - to ${val.type}`, node);
      }

      // UNARY PLUS (+)
      // byte -> int

      if (node.operator === "+") {
        if (val.type === "byte") {
          const promoted = this.IRB.newTemp();

          local.push(`${promoted} = sext i8 ${v} to i32`);

          return {
            ptr: promoted,
            type: "int",
            llvmType: "i32",
            local,
            global,
            endLabel: null,
            postOrPrefix: false,
            isVarRef: false,
          };
        }

        if (
          val.type === "int" ||
          val.type === "long" ||
          val.type === "double"
        ) {
          return {
            ptr: v,
            type: val.type,
            llvmType: val.llvmType,
            local,
            global,
            endLabel: null,
            postOrPrefix: false,
            isVarRef: false,
          };
        }

        this.IRB.emitError("TypeError", `Cannot apply + to ${val.type}`, node);
      }

      // INCREMENT / DECREMENT

      if (node.operator === "++" || node.operator === "--") {
        const isByte = val.type === "byte";
        const isInt = val.type === "int";
        const isLong = val.type === "long";
        const isDouble = val.type === "double";

        if (!isByte && !isInt && !isLong && !isDouble) {
          this.IRB.emitError(
            "TypeError",
            `Expected numeric type 'byte', 'int', 'long' or 'double', got '${val.type}'`,
            node,
          );
        }

        if (!val.isVarRef) {
          this.IRB.emitError(
            "SemanticError",
            `Invalid assignment target — expected a variable reference`,
            node,
          );
        }

        const llvmType = isDouble
          ? "double"
          : isLong
            ? "i64"
            : isInt
              ? "i32"
              : "i8";

        const op = node.operator === "++" ? "add" : "sub";

        const one = isDouble ? "1.0" : "1";

        const old = val.ptr;

        const newVal = this.IRB.newTemp();

        local.push(
          `${newVal} = ${isDouble ? "f" : ""}${op} ${llvmType} ${old}, ${one}`,
        );

        local.push(`store ${val.llvmType} ${newVal}, ptr ${val.addr}`);

        return {
          ptr: node.isPostfix ? old : newVal,
          newVal,
          type: val.type,
          llvmType,
          local,
          global,
          isVarRef: false,
          endLabel: null,
          isPostfix: node.isPostfix,
          postOrPrefix: true,
        };
      }

      // UNKNOWN UNARY OPERATOR

      this.IRB.emitError(
        "TypeError",
        `Unsupported unary operator ${node.operator}`,
        node,
      );
    }

    // this reference
    if (node.type === "THIS") {
      return {
        ptr: "%this",
        type: this.IRB.currentStruct,
        llvmType: `%${this.IRB.currentStruct}*`,
        local: [],
        global: [],
        isStruct: true,
        isVarRef: false,
      };
    }

    //   RECURSIVE RESOLVE

    const resolve = (n) => {
      if (!n) this.IRB.emitError("InternalError", "resolve node is empty");
      if (n.type === "BINARY_EXPRESSION" || n.type === "UNARY_EXPRESSION") {
        this.IRB.containsUnary(n);
      }
      const r =
        n.type === "CALL"
          ? this.call.handleCall(n, false, globalScope)
          : this.handleExpression(n, globalScope);
      this.IRB.emitExpr(r);
      return r;
    };

    let lPtr = null;
    let rPtr = null;

    let lType = null;
    let rType = null;

    let lLLVMtype = null;
    let rLLVMtype = null;
    let lKind = null;
    let rKind = null;

    let lIsTemp = null;
    let rIsTemp = null;

    if (node.type === "ASSIGNMENT") {
      this.IRB.emitError(
        "SemanticError",
        `'${node.name}' cannot be used in an expression context`,
        node,
      );
    }

    if (!LOGICAL_OPS.includes(op)) {
      let LNode = resolve(node.left);
      let RNode = resolve(node.right);

      if (LNode?.isList) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on lists are not supported",
          node?.left,
        );
      }

      if (LNode?.isStruct) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on structs are not supported",
          node?.left,
        );
      }

      if (RNode?.isList) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on lists are not supported",
          node?.right,
        );
      }

      if (RNode?.isStruct) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on structs are not supported",
          node?.right,
        );
      }

      if (!LNode || !RNode)
        this.IRB.emitError(
          "TypeError",
          "Invalid binary operation: left or right operand is missing or invalid",
          node?.left?.line || node?.right?.line,
        );

      lPtr = LNode.ptr;
      rPtr = RNode.ptr;
      lIsTemp = LNode?.kind === "literal" || LNode?.isTemp;
      rIsTemp = RNode?.kind === "literal" || RNode?.isTemp;
      lKind = LNode?.kind;
      rKind = RNode?.kind;
      lType = LNode.type;
      rType = RNode.type;

      lLLVMtype = LNode.llvmType;
      rLLVMtype = RNode.llvmType;
    }

    if (lType === "string" || rType === "string") {
      const LNode = {
        ptr: lPtr,
        type: lType,
        llvmType: lLLVMtype,
        isTemp: lIsTemp,
      };

      const RNode = {
        ptr: rPtr,
        type: rType,
        llvmType: rLLVMtype,
        isTemp: rIsTemp,
      };

      let leftPtr = lPtr;
      let rightPtr = rPtr;

      if (lType !== "string") {
        switch (lType) {
          case "int":
          case "bool":
          case "double":
          case "long":
          case "byte":
            const cExpr = this.IRB.castExpression(
              LNode,
              "string",
              null,
              null,
              true,
            );

            leftPtr = cExpr.ptr;

            LNode.ptr = cExpr.ptr;
            LNode.type = "string";
            LNode.llvmType = "ptr";
            LNode.isTemp = true;
            break;

          default:
            this.IRB.emitError(
              "TypeError",
              `Cannot cast ${lType} to string`,
              node,
            );
        }
      }

      if (rType !== "string") {
        switch (rType) {
          case "int":
          case "bool":
          case "double":
          case "long":
          case "byte":
            const cExpr = this.IRB.castExpression(
              RNode,
              "string",
              null,
              null,
              true,
            );

            rightPtr = cExpr.ptr;

            RNode.ptr = cExpr.ptr;
            RNode.type = "string";
            RNode.llvmType = "ptr";
            RNode.isTemp = true;
            break;

          default:
            this.IRB.emitError(
              "TypeError",
              `Cannot cast ${rType} to string`,
              node,
            );
        }
      }

      if (["-", "/", "*", "%", "^"].includes(op)) {
        this.IRB.emitError(
          "TypeError",
          `invalid string operator '${op}', expected '+'`,
          node,
        );
      }

      if (op === "+") {
        this.IRB.declareOneTime(
          "str_concat",
          "declare ptr @_str_concat(ptr, ptr)",
        );

        const resultPtr = this.IRB.newTemp();

        // CONCAT
        local.push(
          `${resultPtr} = call ptr @_str_concat(ptr ${leftPtr}, ptr ${rightPtr})`,
        );

        if (LNode.isTemp && LNode.type === "string") {
          this.IRB.declareOneTime(
            "_zen_string_free",
            "declare void @_zen_string_free(ptr)",
          );

          local.push(`call void @_zen_string_free(ptr ${LNode.ptr})`);
        }

        if (RNode.isTemp && RNode.type === "string") {
          this.IRB.declareOneTime(
            "_zen_string_free",
            "declare void @_zen_string_free(ptr)",
          );

          local.push(`call void @_zen_string_free(ptr ${RNode.ptr})`);
        }

        return {
          ptr: resultPtr,
          type: "string",
          llvmType: "ptr",
          local: local,
          global: global,
          endLabel: null,
          postOrPrefix: false,
          isTemp: true,
        };
      }

      if (COMPARISON_OPS.includes(op)) {
        this.IRB.declareOneTime("str_cmp", "declare i32 @strcmp(ptr, ptr)");

        const l = lPtr;
        const r = rPtr;

        const cmp = this.IRB.newTemp();
        local.push(`${cmp} = call i32 @strcmp(ptr ${l}, ptr ${r})`);

        if (lIsTemp || rIsTemp) {
          this.IRB.declareOneTime(
            "_zen_string_free",
            "declare void @_zen_string_free(ptr)",
          );
          if (lIsTemp) local.push(`call void @_zen_string_free(ptr ${l})`);
          if (rIsTemp) local.push(`call void @_zen_string_free(ptr ${r})`);
        }

        // convert strcmp result boolean
        const boolPtr = this.IRB.newTemp();

        if (op === "==") {
          local.push(`${boolPtr} = icmp eq i32 ${cmp}, 0`);
        } else if (op === "!=") {
          local.push(`${boolPtr} = icmp ne i32 ${cmp}, 0`);
        } else if (op === ">") {
          local.push(`${boolPtr} = icmp sgt i32 ${cmp}, 0`);
        } else if (op === "<") {
          local.push(`${boolPtr} = icmp slt i32 ${cmp}, 0`);
        } else if (op === ">=") {
          local.push(`${boolPtr} = icmp sge i32 ${cmp}, 0`);
        } else if (op === "<=") {
          local.push(`${boolPtr} = icmp sle i32 ${cmp}, 0`);
        }

        return {
          ptr: boolPtr,
          type: "bool",
          llvmType: "i1",
          local,
          global,
          postOrPrefix: false,
          endLabel: null,
        };
      }
    } else if (
      (lType === "string" && rType !== "string") ||
      (rType === "string" && lType !== "string")
    ) {
      this.IRB.emitError(
        "TypeError",
        `cannot apply '${op}' to ${lType} and ${rType}`,
        node,
      );
    }

    const normalize = (type, val, k) => {
      if (type === "void") {
        this.IRB.emitError(
          "TypeError",
          "void value cannot be used in an expression",
          node,
        );
      }
      if (type === "bool") {
        const t = this.IRB.newTemp();
        local.push(`${t} = zext i1 ${val} to i32`);
        return { type: "int", llvmType: "i32", value: t, kind: k };
      }

      if (type === "int") {
        return { type, llvmType: "i32", value: val, kind: k };
      }

      if (type === "long") {
        return { type, llvmType: "i64", value: val, kind: k };
      }

      if (type === "byte") {
        return { type, llvmType: "i8", value: val, kind: k };
      }

      if (type === "double") {
        return { type, llvmType: "double", value: val, kind: k };
      }
    };

    if (LOGICAL_OPS.includes(op)) {
      const result = this.IRB.newTemp();
      const rhsLabel = this.IRB.newLabel("rhs");
      const skipLabel = this.IRB.newLabel("skip");
      const endLabel = this.IRB.newLabel("end");

      const LNode = resolve(node.left);

      if (LNode?.isList) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on lists are not supported",
          node?.left,
        );
      }

      if (LNode?.isStruct) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on structs are not supported",
          node?.left,
        );
      }

      this.IRB.emitExpr(LNode);
      const lBool = this.IRB.toBool(LNode.ptr, LNode.type, node);

      this.IRB.emit(
        op === "&&"
          ? `br i1 ${lBool}, label %${rhsLabel}, label %${skipLabel}`
          : `br i1 ${lBool}, label %${skipLabel}, label %${rhsLabel}`,
      );

      this.IRB.emit(`${rhsLabel}:`);
      const RNode = resolve(node.right);

      if (RNode?.isList) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on lists are not supported",
          node?.right,
        );
      }

      if (RNode?.isStruct) {
        this.IRB.emitError(
          "TypeError",
          "Binary operations on structs are not supported",
          node?.right,
        );
      }

      this.IRB.emitExpr(RNode);
      const rBool = this.IRB.toBool(RNode.ptr, RNode.type, node);
      const rEndLabel = this.IRB.newLabel("rhs_end");
      this.IRB.emit(`br label %${rEndLabel}`);
      this.IRB.emit(`${rEndLabel}:`);
      this.IRB.emit(`br label %${endLabel}`);

      this.IRB.emit(`${skipLabel}:`);
      this.IRB.emit(`br label %${endLabel}`);

      this.IRB.emit(`${endLabel}:`);
      const skipValue = op === "&&" ? "false" : "true";
      this.IRB.emit(
        `${result} = phi i1 [ ${skipValue}, %${skipLabel} ], [ ${rBool}, %${rEndLabel} ]`,
      );

      return {
        ptr: result,
        type: "bool",
        llvmType: "i1",
        local: [],
        global: [],
        postOrPrefix: false,
        endLabel,
      };
    }

    const L = normalize(lType, lPtr, lKind);
    const R = normalize(rType, rPtr, rKind);

    if (COMPARISON_OPS.includes(op)) {
      const result = this.IRB.newTemp();

      const isDouble = L.type === "double" || R.type === "double";
      const isLong = L.type === "long" || R.type === "long";

      const llvmOp = isDouble ? `fcmp ${fcmpMap[op]}` : `icmp ${cmpMap[op]}`;

      const type = isDouble ? "double" : isLong ? "long" : "int";

      if (type === "double") {
        if (L.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i8 ${L.value} to double`);
          L.value = t;
        } else if (L.type === "int") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i32 ${L.value} to double`);
          L.value = t;
        } else if (L.type === "long") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i64 ${L.value} to double`);
          L.value = t;
        }

        if (R.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i8 ${R.value} to double`);
          R.value = t;
        } else if (R.type === "int") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i32 ${R.value} to double`);
          R.value = t;
        } else if (R.type === "long") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sitofp i64 ${R.value} to double`);
          R.value = t;
        }
      } else if (type === "long") {
        if (L.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i8 ${L.value} to i64`);
          L.value = t;
        } else if (L.type === "int") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i32 ${L.value} to i64`);
          L.value = t;
        }

        if (R.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i8 ${R.value} to i64`);
          R.value = t;
        } else if (R.type === "int") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i32 ${R.value} to i64`);
          R.value = t;
        }
      } else if (type === "int") {
        if (L.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i8 ${L.value} to i32`);
          L.value = t;
        }

        if (R.type === "byte") {
          const t = this.IRB.newTemp();
          local.push(`${t} = sext i8 ${R.value} to i32`);
          R.value = t;
        }
      }

      local.push(
        `${result} = ${llvmOp} ${this.IRB.getLLVMType(type)} ${L.value}, ${R.value}`,
      );

      return {
        ptr: result,
        type: "bool",
        llvmType: "i1",
        local: local,
        global: global,
        endLabel: null,
        postOrPrefix: false,
      };
    }

    let resultType = LOOKUP[L.type] > LOOKUP[R.type] ? L.type : R.type;

    const leftType = L.type;
    const rightType = R.type;

    if (resultType === "double") {
      if (L.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i8 ${L.value} to double`);
        L.value = t;
      } else if (L.type === "int") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i32 ${L.value} to double`);
        L.value = t;
      } else if (L.type === "long") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i64 ${L.value} to double`);
        L.value = t;
      }

      if (R.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i8 ${R.value} to double`);
        R.value = t;
      } else if (R.type === "int") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i32 ${R.value} to double`);
        R.value = t;
      } else if (R.type === "long") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sitofp i64 ${R.value} to double`);
        R.value = t;
      }
    }

    if (resultType === "long") {
      if (L.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${L.value} to i64`);
        L.value = t;
      } else if (L.type === "int") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i32 ${L.value} to i64`);
        L.value = t;
      }

      if (R.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${R.value} to i64`);
        R.value = t;
      } else if (R.type === "int") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i32 ${R.value} to i64`);
        R.value = t;
      }
    }

    if (resultType === "int") {
      if (L.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${L.value} to i32`);
        L.value = t;
      }

      if (R.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${R.value} to i32`);
        R.value = t;
      }
    }

    const BITWISE_OPS = ["&", "|", "^", "<<", ">>"];

    if (
      BITWISE_OPS.includes(op) &&
      (!["byte", "int", "long"].includes(leftType) ||
        !["byte", "int", "long"].includes(rightType))
    ) {
      this.IRB.emitError(
        "TypeError",
        `cannot apply '${op}' to ${leftType} and ${rightType}`,
        node,
      );
    }

    if (BITWISE_OPS.includes(op) && resultType === "byte") {
      resultType = "int";

      if (L.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${L.value} to i32`);
        L.value = t;
        L.type = "int";
      }

      if (R.type === "byte") {
        const t = this.IRB.newTemp();
        local.push(`${t} = sext i8 ${R.value} to i32`);
        R.value = t;
        R.type = "int";
      }
    }

    const opcode = OP_CODES[resultType][op];

    if (!opcode) {
      this.IRB.emitError(
        "TypeError",
        `cannot apply '${op}' to ${leftType} and ${rightType}`,
        node,
      );
    }

    const result = this.IRB.newTemp();

    local.push(
      `${result} = ${opcode} ${this.IRB.getLLVMType(resultType)} ${L.value}, ${R.value}`,
    );

    return {
      ptr: result,
      type: resultType,
      llvmType: this.IRB.getLLVMType(resultType),
      local,
      global,
      endLabel: null,
      postOrPrefix: false,
    };
  }
}
