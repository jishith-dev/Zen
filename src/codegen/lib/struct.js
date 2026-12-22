import { PRIMITIVE_TYPES } from "../../config/config.js";

export class Struct {
  constructor(IRB, expr, fn) {
    this.IRB = IRB;
    this.expr = expr;
    this.fn = fn;
  }

  registerStructMethods(structNode, deps) {
    const structName = structNode.name;
    this.IRB.currentStruct = structName;

    for (const method of structNode.methods) {
      const fnName = `${structName}_${method.name}`;

      const returnType =
        method.returnType === "void" ? "void" : method.returnType.type;

      const isArrayRet =
        returnType === "void"
          ? false
          : returnType === "List"
            ? false
            : method.returnType?.dimensions.length > 0;
      const retGeneric =
        returnType === "List"
          ? this.IRB.getDeepestGeneric(method.returnType.generic)
          : returnType;
      const generic = returnType === "List" ? method.returnType : null;

      this.collectDep(
        returnType === "List" ? retGeneric : returnType,
        structName,
        deps,
      );

      for (const p of method.params || []) {
        const t = p.type?.type ?? p.type;
        this.collectDep(
          t === "List" ? this.IRB.getDeepestGeneric(p.type.generic) : t,
          structName,
          deps,
        );
      }

      if (isArrayRet)
        this.IRB.emitError(
          "SemanticError",
          `function ${method.name} cannot return array`,
          method,
        );

      this.IRB.setFunction(fnName, {
        name: fnName,
        params: method.params,
        returnType: method.returnType,
        isMethod: true,
        retGeneric,
        generic: generic,
        struct: structName,
        isAsync: method.isAsync,
        isThread: method.isThread,
        isPrivate: method.isPrivate,
      });
    }
  }

  generateMethods(node) {
    const name = node.name;

    for (const method of node.methods) {
      method.structName = name;
      this.fn.handleFunction(method);
    }
  }

  collectDep(typeName, selfName, deps) {
    if (!typeName || typeName === selfName) return;
    if (!this.IRB.hasStruct(typeName)) return;
    const dep = this.IRB.getStruct(typeName);
    if (dep.isBuiltin) return;
    deps.add(typeName);
    (dep.deps || []).forEach((d) => deps.add(d));
  }

  struct(node, globalScope) {
    const name = node.name;
    const fields = node.fields;
    const isMethod = node?.methods?.length > 0;

    const prev = this.IRB.hasStruct(name) ? this.IRB.getStruct(name) : null;
    if (prev?.hidden) {
      this.IRB.emitError(
        "NameError",
        `struct '${name}' conflicts with '${name}' used by imported struct '${prev.via}'`,
        node,
      );
    }

    const layout = [];
    const fieldMap = {};
    const llvmFields = [];
    const deps = new Set();

    for (let i = 0; i < fields.length; i++) {
      const f = fields[i];

      if (this.IRB.usesThis(f.value)) {
        this.IRB.emitError(
          "ReferenceError",
          `'this' cannot be used in a field initializer of struct '${name}'`,
          f.value,
        );
      }

      const fieldType =
        f.type === "List" ? this.IRB.getDeepestGeneric(f.generic) : f.type;

      if (
        fieldType &&
        !PRIMITIVE_TYPES.includes(fieldType) &&
        fieldType !== "Map" &&
        fieldType !== name &&
        !this.IRB.hasStruct(fieldType)
      ) {
        this.IRB.emitError(
          "ReferenceError",
          `Struct '${fieldType}' is not defined`,
          f,
        );
      }

      let llvmType;

      // ARRAY FIELD
      if (f.dimensions && f.dimensions.length > 0) {
        const dims = f.dimensions.map((d) => d.value ?? d);

        const { full } = this.IRB.buildArrayType(
          this.IRB.getLLVMType(f.type),
          dims,
        );

        llvmType = full;
      }

      // NORMAL FIELD
      else {
        llvmType = this.IRB.getLLVMType(f.type);
      }

      let type;
      if (f.type === "List") {
        type = this.IRB.getDeepestGeneric(f.generic);
      } else {
        type = f.type;
      }

      this.collectDep(type, name, deps);

      layout.push({
        name: f.name,
        type: type,
        isList: f.type === "List",
        generic:
          f.type === "List"
            ? {
                type: "List",
                generic: f.generic,
              }
            : null,
        llvmType,
        index: i,
        isPrivate: f.isPrivate,
        dimensions: f.dimensions || [],
        value: f.value,
      });

      fieldMap[f.name] = i;
      llvmFields.push(llvmType);
    }

    this.IRB.globals.push(`%${name} = type { ${llvmFields.join(", ")} }`);

    this.IRB.setStruct(
      name,
      {
        isGlobal: globalScope,
        layout,
        isBuiltin: false,
        isOpaque: false,
        fieldMap,
        size: fields.length,
      },
      node,
    );

    this.IRB.getStruct(name).byteSize = this.IRB.sizeOf(name);
    this.IRB.getStruct(name).align = this.IRB.alignOf(name);

    if (isMethod) {
      this.registerStructMethods(node, deps);
      if (!this.IRB.hasVar("this")) {
        this.IRB.setVar(
          "this",
          this.IRB.createData({
            ptr: "%this",
            type: name,
            llvmType: `%${name}*`,
            isStruct: true,
          }),
        );
      }

      this.generateMethods(node);
    }

    this.IRB.getStruct(name).deps = [...deps];

    return;
  }

  structRef(node, globalScope) {
    const structName = node.struct_ref;
    const varName = node.name;
    const value = node.value;

    const structInfo = this.IRB.getStruct(structName);

    // anonymous dep structs imported implicitly in module analyser
    if (structInfo?.hidden) {
      this.IRB.emitError(
        "ReferenceError",
        `struct '${structName}' is only reachable through '${structInfo.via}'; import it to use it by name`,
        node,
      );
    }

    const isOpaque = structInfo.isBuiltin && structInfo.isOpaque;
    const llvmType = isOpaque ? "ptr" : `%${structName}`;

    let ptr;
    let isRet = false;

    if (value?.type === "STRUCT_LITERAL") {
      this.IRB.guardStackOp(`STRUCT_INSTANCE - ${structName}`, node);

      if (structName === "Map") {
        const result = this.IRB.emitStructLiteral(
          structName,
          value,
          globalScope,
        );
        ptr = result.ptr;
        if (!globalScope) this.IRB.ownString(ptr);
      } else {
        ptr = this.IRB.allocStructStorage(
          node,
          structInfo,
          structName,
          globalScope,
        );
        this.IRB.applyFieldInitializers(ptr, structName, structInfo);
        this.IRB.emitStructLiteral(structName, value, globalScope, ptr);
      }
    } else if (value === null) {
      ptr = this.IRB.allocStructStorage(
        node,
        structInfo,
        structName,
        globalScope,
      );
      this.IRB.applyFieldInitializers(ptr, structName, structInfo);
      if (isOpaque && this.IRB.isArcHandle(structName) && !globalScope)
        this.IRB.ownString(ptr);
    } else {
      this.IRB.guardStackOp(`STRUCT_INSTANCE - ${structName}`, node);
      const expr = this.expr.handleExpression(value);

      if (expr.isList || expr.type !== structName) {
        this.IRB.emitError(
          "TypeError",
          `cannot assign ${expr.isList ? "List" : "'" + expr.type + "'"} to struct '${structName}' variable '${varName}'`,
          node,
        );
      }

      this.IRB.emitExpr(expr);

      const needAllocate = expr.type !== "Map";

      ptr = this.IRB.allocStructStorage(
        node,
        structInfo,
        structName,
        globalScope,
        needAllocate,
      );

      if (isOpaque) {
        let valuePtr = expr.ptr;

        if (expr.needsLoad) {
          const loaded = this.IRB.newTemp();
          this.IRB.emit(`${loaded} = load ptr, ptr ${expr.ptr}`);
          valuePtr = loaded;
        }

        if (structName !== "Ptr" && !expr.isTemp) {
          this.IRB.declareOneTime(
            "zen_retain",
            "declare void @zen_retain(ptr)",
          );
          this.IRB.emit(`call void @zen_retain(ptr ${valuePtr})`);
        }

        this.IRB.emit(`store ptr ${valuePtr}, ptr ${ptr}`);
      } else {
        this.IRB.declareOneTime(
          "llvm.memcpy.p0.p0.i64",
          "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
        );
        this.IRB.emit(
          `call void @llvm.memcpy.p0.p0.i64(` +
            `ptr ${ptr}, ptr ${expr.ptr}, i64 ${structInfo.byteSize}, i1 false)`,
        );
        if (!expr.isTemp) this.IRB.retainStructFields(ptr, structName);
      }

      if (isOpaque && structName !== "Ptr" && !globalScope) {
        this.IRB.ownString(ptr);
      }
    }

    if (!isOpaque && !structInfo.isBuiltin && !globalScope) {
      this.IRB.ownStruct(ptr, structName);
    }

    this.IRB.setVar(
      varName,
      this.IRB.createData({
        ptr,
        type: structName,
        llvmType,
        isConstant: node.isConstant,
        isStruct: true,
        isGlobal: globalScope,
        isVarRef: true,
        needsLoad: true,
        isRet,
      }),
    );
  }

  assignStruct(node) {
    const { base, fields } = this.IRB.resolveMemberChainAssign(node.object);
    const lastField = node.field;

    let variable;
    if (base === "this") {
      variable = this.IRB.getVar("this");
    } else if (typeof base === "object") {
      variable = this.expr.handleExpression(base);
      this.IRB.emitExpr(variable);
    } else {
      variable = this.IRB.getVar(base);
    }

    // struct assign

    if (!variable || !variable.isStruct) {
      this.IRB.emitError("ReferenceError", `'${base}' is not a struct`, node);
    }

    let structName = variable.type;
    let basePtr = variable.ptr;

    // WALK THROUGH CHAIN

    for (let i = 0; i < fields.length; i++) {
      const structInfo = this.IRB.getStruct(structName);
      const fieldIndex = structInfo.fieldMap[fields[i]];

      if (fieldIndex === undefined) {
        this.IRB.emitError(
          "ReferenceError",
          `Unknown field '${fields[i]}' in struct '${structName}'`,
          node,
        );
      }

      const ptr = this.IRB.newTemp();

      this.IRB.emit(
        `${ptr} = getelementptr %${structName}, %${structName}* ${basePtr}, i32 0, i32 ${fieldIndex}`,
      );

      const fieldMeta = structInfo.layout[fieldIndex];

      if (fieldMeta?.isPrivate && !(base === "this" && i === 0)) {
        this.IRB.emitError(
          "SemanticError",
          `Cannot access private field '${fields[i]}' in struct '${structName}'`,
          node,
        );
      }

      basePtr = ptr;
      structName = fieldMeta.type;

      if (!fieldMeta.isList && this.IRB.hasStruct(structName)) {
        const nextStructInfo = this.IRB.getStruct(structName);
        if (nextStructInfo?.isBuiltin && nextStructInfo?.isOpaque) {
          const loaded = this.IRB.newTemp();
          this.IRB.emit(`${loaded} = load ptr, ptr ${basePtr}`);
          basePtr = loaded;
        }
      }
    }

    // FINAL FIELD

    const structInfo = this.IRB.getStruct(structName);

    const fieldIndex = structInfo.fieldMap[lastField];
    const isList = structInfo.layout[fieldIndex]?.isList;
    const fieldMeta = structInfo.layout[fieldIndex];

    if (fieldIndex === undefined) {
      this.IRB.emitError(
        "ReferenceError",
        `Unknown field '${lastField}' in struct '${structName}'`,
        node,
      );
    }

    if (fieldMeta?.isPrivate && !(base === "this" && fields.length === 0)) {
      this.IRB.emitError(
        "SemanticError",
        `Cannot access private field '${lastField}' in struct '${structName}'`,
        node,
      );
    }

    const ctx = {};

    ctx.type = fieldMeta.type;
    ctx.generic = fieldMeta?.generic?.generic;
    if (fieldMeta?.isList) {
      ctx.depth = this.IRB.getListDepth(fieldMeta?.generic);
    }

    /* const value = this.expr.handleExpression(node.value, false, ctx);
     */

    const value =
      node.value.type === "STRUCT_LITERAL" && this.IRB.hasStruct(ctx.type)
        ? {
            ...this.IRB.emitStructLiteral(ctx.type, node.value),
            type: ctx.type,
            isStruct: true,
            isTemp: true,
          }
        : this.expr.handleExpression(node.value, false, ctx);

    const expected = fieldMeta?.type;
    const expectedIsList = fieldMeta?.isList;
    const fieldName = fieldMeta?.name;

    if (fieldMeta.llvmType?.startsWith("[")) {
      this.IRB.emitError(
        "SemanticError",
        `struct field '${structName}.${fieldName}' is a fixed-size array and cannot be assigned using an array literal; assign elements individually using index assignment`,
        node,
      );
    }

    // list mismatch
    if (expectedIsList !== !!value?.isList) {
      this.IRB.emitError(
        "TypeError",
        `cannot assign ${value?.isList ? "List" : value.type} to struct field '${structName}.${fieldName}' of type ${expectedIsList ? "List" : expected}`,
        node,
      );
    }

    // normal type mismatch
    if (!expectedIsList && expected !== value.type) {
      this.IRB.emitError(
        "TypeError",
        `cannot assign value of type '${value.type}' to struct field '${structName}.${fieldName}' of type '${expected}'`,
        node,
      );
    }

    if (expectedIsList) {
      const expDepth = this.IRB.getListDepth(fieldMeta.generic);
      const gotDepth = value.generic
        ? this.IRB.getListDepth(value.generic)
        : expDepth;
      if (expected !== value.type || expDepth !== gotDepth) {
        this.IRB.emitError(
          "TypeError",
          `cannot assign ${"List<".repeat(gotDepth)}${value.type}${">".repeat(gotDepth)} to struct field '${structName}.${fieldName}' of type ${"List<".repeat(expDepth)}${expected}${">".repeat(expDepth)}`,
          node,
        );
      }
    }

    this.IRB.emitExpr(value);

    const rhs = value;

    const finalPtr = this.IRB.newTemp();

    this.IRB.emit(
      `${finalPtr} = getelementptr %${structName}, %${structName}* ${basePtr}, i32 0, i32 ${fieldIndex}`,
    );

    // STRUCT COPY

    const rhsStruct = rhs.isStruct ? this.IRB.getStruct(rhs.type) : null;

    const isStructCopy =
      rhsStruct &&
      !(rhsStruct.isBuiltin && rhsStruct.isOpaque) &&
      rhs.type === structInfo.layout[fieldIndex].type;

    if (isStructCopy) {
      const dstPtr = finalPtr;
      const srcPtr = rhs.ptr;

      const struct = this.IRB.getStruct(rhs.type);
      const size = struct.byteSize;

      this.IRB.declareOneTime(
        "llvm.memcpy.p0.p0.i64",
        "declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)",
      );

      if (!rhs.isTemp) this.IRB.retainStructFields(srcPtr, rhs.type);
      this.IRB.releaseStructFields(dstPtr, rhs.type);
      this.IRB.emit(
        `call void @llvm.memcpy.p0.p0.i64(` +
          `ptr ${dstPtr}, ptr ${srcPtr}, i64 ${size}, i1 false)`,
      );

      return;
    }

    // NORMAL VALUE STORE

    const llvmType = this.IRB.getLLVMType(structInfo.layout[fieldIndex].type);

    if (llvmType === "ptr" || isList) {
      let ptrValue = value.ptr;

      if (value.needsLoad) {
        ptrValue = this.IRB.newTemp();
        this.IRB.emit(`${ptrValue} = load ptr, ptr ${value.ptr}`);
      }

      const fieldType = structInfo.layout[fieldIndex].type;

      if (!isList && this.IRB.isArcHandle(fieldType)) {
        if (!value.isTemp) this.IRB.retainPtr(ptrValue);
        this.IRB.storeHandle(finalPtr, ptrValue);
        return;
      }

      if (isList || fieldType === "string") {
        const needsRetain = isList
          ? !(value.isListLiteral || value.isDirectCall || value.isTemp)
          : value.isVarRef;
        if (needsRetain) {
          this.IRB.declareOneTime(
            "zen_retain",
            "declare void @zen_retain(ptr)",
          );
          this.IRB.emit(`call void @zen_retain(ptr ${ptrValue})`);
        }
        const oldVal = this.IRB.newTemp();
        this.IRB.emit(`${oldVal} = load ptr, ptr ${finalPtr}`);
        this.IRB.emit(`store ptr ${ptrValue}, ptr ${finalPtr}`);
        this.IRB.declareOneTime(
          "zen_release",
          "declare void @zen_release(ptr)",
        );
        this.IRB.emit(`call void @zen_release(ptr ${oldVal})`);
        return;
      }

      const freeFn = isList
        ? "_zen_list_free"
        : fieldType === "string"
          ? "_zen_string_free"
          : null;
      const freeKey = isList ? "zen_list_free" : "_zen_string_free";

      if (freeFn) {
        this.IRB.declareOneTime(freeKey, `declare void @${freeFn}(ptr)`);

        const oldVal = this.IRB.newTemp();
        this.IRB.emit(`${oldVal} = load ptr, ptr ${finalPtr}`);

        const same = this.IRB.newTemp();
        this.IRB.emit(`${same} = icmp eq ptr ${oldVal}, ${ptrValue}`);

        const freeLabel = this.IRB.newLabel("dofree");
        const endLabel = this.IRB.newLabel("skipfree");

        this.IRB.emit(`br i1 ${same}, label %${endLabel}, label %${freeLabel}`);
        this.IRB.emit(`${freeLabel}:`);
        this.IRB.emit(`call void @${freeFn}(ptr ${oldVal})`);
        this.IRB.emit(`br label %${endLabel}`);
        this.IRB.emit(`${endLabel}:`);
      }

      this.IRB.emit(`store ptr ${ptrValue}, ptr ${finalPtr}`);
    } else {
      this.IRB.emit(`store ${llvmType} ${value.ptr}, ptr ${finalPtr}`);
    }
  }
}
