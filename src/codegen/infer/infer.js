import {
  NAMESPACE_REG,
  BUILTIN_MAP,
  STD_FUNCTIONS,
  STD_FUNCTIONS_SCHEMA,
  ZEN_TYPES_MAP,
  LOOKUP,
  BUILTIN_STRUCT_METHODS,
  BUILTIN_STRUCT_PROPS,
} from "../../config/config.js";

export class InferType {
  constructor(IRB, expr) {
    this.IRB = IRB;
    this.expr = expr;
    this.IRB.inferer = this;

    this.numericTypes = ["byte", "int", "long", "double"];

    this.inferableTypes = new Set([
      "string",
      "double",
      "bool",
      "long",
      "byte",
      "int",
    ]);
  }

  infer(node, context = "normal") {
    if (!node) {
      this.IRB.emitError("InternalError", "Invalid AST node", node);
    }

    switch (node.type) {
      case "int":
        return this.setInferredType(node, "int", context);

      case "double":
        return this.setInferredType(node, "double", context);

      case "bool":
        return this.setInferredType(node, "bool", context);

      case "string":
        return this.setInferredType(node, "string", context);

      case "byte":
        return this.setInferredType(node, "byte", context);

      case "long":
        return this.setInferredType(node, "long", context);

      case "variable": {
        const data = this.IRB.getVar(node.name, node);

        if (!data || !data.type) {
          this.IRB.emitError(
            "ReferenceError",
            `Undefined variable '${node.name}'`,
            node,
          );
        }

        const type = this.extractVariableType(data);

        if (context === "fnret" || context === "auto") {
          this.ensureInferable(type, data, node);
        }

        node.inferredType = type;
        return type;
      }

      case "FUNCTION_DECLARATION": {
        const returnStmt = node.body.body.find(
          (stmt) => stmt.type === "RETURN",
        );

        if (!returnStmt) {
          node.returnType = {
            type: "void",
            dimensions: [],
          };

          return {
            type: "void",
          };
        }

        if (node.returnType.type === "auto") {
          const inferred = this.infer(returnStmt.value, "fnret");

          node.returnType = {
            type: inferred,
            dimensions: [],
          };

          return {
            type: inferred,
          };
        }

        return {
          type: node.returnType.type,
        };
      }

      case "ARRAY_ACCESS": {
        const data = this.IRB.getVar(node.array.name, node);

        if (!data || !data.type) {
          this.IRB.emitError(
            "ReferenceError",
            `Undefined variable '${node.array.name}'`,
            node,
          );
        }

        const type = this.extractVariableType(data);

        if (context === "fnret" || context === "auto") {
          this.ensureInferable(type, data, node);
        }

        node.inferredType = type;
        return type;
      }

      case "MEMBER_ACCESS":
        return this.inferMemberAccess(node, context);

      case "CALL": {
        if (node.callee && node.callee.type === "MEMBER_ACCESS") {
          const member = node.callee;

          const { base, fields } = this.IRB.resolveMemberChain(member);

          if (base && base.type === "variable") {
            const namespace = this.IRB.getVar(base.name, member);

            if (namespace && namespace.type === "namespace") {
              const entry = this.resolveNamespaceFunction(
                namespace,
                fields,
                member,
              );

              const returnType = this.normalizeReturnType(entry[1]);

              this.checkFnRetType(returnType, context, node);

              node.inferredType = returnType;

              return returnType;
            }
          }

          const objectType =
            member.object.type === "THIS"
              ? this.IRB.currentStruct
              : this.infer(member.object);

          const methodName = member.field;

          const builtin = BUILTIN_STRUCT_METHODS[objectType]?.[methodName];

          if (builtin) {
            const returnType = this.normalizeReturnType(builtin.returnType);

            this.checkFnRetType(returnType, context, node);

            node.inferredType = returnType;

            return returnType;
          }

          if (BUILTIN_STRUCT_METHODS[objectType] && !builtin) {
            this.IRB.emitError(
              "ReferenceError",
              `'${objectType}' has no method '${methodName}()'`,
              node,
            );
          }

          const fullMethodName = `${objectType}_${methodName}`;

          const fn = this.IRB.getFunction(fullMethodName, node);

          if (!fn) {
            this.IRB.emitError(
              "ReferenceError",
              `Unknown method '${methodName}' for type '${objectType}'`,
              node,
            );
          }

          const returnType = this.normalizeReturnType(fn.returnType);

          this.checkFnRetType(returnType, context, node);

          node.inferredType = returnType;

          return returnType;
        }

        if (node.name) {
          let fn;

          if (STD_FUNCTIONS.includes(node.name)) {
            const schema = STD_FUNCTIONS_SCHEMA[node.name];

            if (!schema) {
              this.IRB.emitError(
                "InternalError",
                `Missing schema for standard function '${node.name}'`,
                node,
              );
            }

            const listInner = schema.zenRet?.match(/^List<(.+)>$/)?.[1];
            fn = listInner
              ? {
                  returnType: "List",
                  generic: { type: "List", generic: { type: listInner } },
                  retGeneric: listInner,
                }
              : {
                  returnType: ZEN_TYPES_MAP[schema.ret],
                };
          } else if (BUILTIN_MAP[node.name]) {
            fn = BUILTIN_MAP[node.name];
          } else {
            fn = this.IRB.resolveFunction(node.name);
          }

          if (!fn) {
            this.IRB.emitError(
              "ReferenceError",
              `Unknown function '${node.name}'`,
              node,
            );
          }

          const returnType = this.normalizeReturnType(fn.returnType);

          this.checkFnRetType(returnType, context, node);

          node.inferredType = returnType;

          return returnType;
        }

        this.IRB.emitError(
          "InferError",
          "Cannot determine function being called",
          node,
        );
      }

      case "ARRAY": {
        if (!node.elements || node.elements.length === 0) {
          this.IRB.emitError(
            "TypeError",
            "cannot infer 'auto' return type for empty List literal. specify an explicit return type",
            node,
          );
        }

        const firstType = this.infer(node.elements[0]);

        for (const element of node.elements) {
          const currentType = this.infer(element);

          if (currentType !== firstType) {
            this.IRB.emitError(
              "TypeError",
              `Array element type mismatch — expected '${firstType}', got '${currentType}'`,
              node,
            );
          }
        }

        if (context === "fnret" || context === "auto") {
          this.IRB.emitError(
            "TypeError",
            "cannot infer 'auto' type for 'List<T>'. specify an explicit type",
            node,
          );
        }

        node.inferredType = firstType;
        return firstType;
      }

      case "STRUCT_LITERAL":
        this.IRB.emitError(
          "TypeError",
          "cannot infer 'auto' type from a struct literal. specify an explicit type",
          node,
        );

      case "THIS":
        return this.IRB.currentStruct;

      case "BINARY_EXPRESSION": {
        const leftType = this.infer(node.left);

        const rightType = this.infer(node.right);

        const op = node.operator;

        if (["+", "-", "*", "/", "%"].includes(op)) {
          if (leftType === "string" || rightType === "string") {
            node.inferredType = "string";
            return "string";
          }

          const lType = leftType === "bool" ? "int" : leftType;

          const rType = rightType === "bool" ? "int" : rightType;

          if (
            !this.numericTypes.includes(lType) ||
            !this.numericTypes.includes(rType)
          ) {
            this.IRB.emitError(
              "TypeError",
              `Cannot apply '${op}' to '${leftType}' and '${rightType}'`,
              node,
            );
          }

          const result = LOOKUP[lType] >= LOOKUP[rType] ? lType : rType;

          node.inferredType = result;
          return result;
        }

        if (["&", "|", "^", "<<", ">>"].includes(op)) {
          let lType = leftType;
          let rType = rightType;

          if (lType === "bool" || lType === "byte") {
            lType = "int";
          }

          if (rType === "bool" || rType === "byte") {
            rType = "int";
          }

          if (
            !["int", "long"].includes(lType) ||
            !["int", "long"].includes(rType)
          ) {
            this.IRB.emitError(
              "TypeError",
              `Cannot apply bitwise operator '${op}' to '${leftType}' and '${rightType}'`,
              node,
            );
          }

          const result = LOOKUP[lType] >= LOOKUP[rType] ? lType : rType;

          node.inferredType = result;
          return result;
        }

        if (["==", "!=", ">", "<", ">=", "<="].includes(op)) {
          node.inferredType = "bool";
          return "bool";
        }

        if (["&&", "||"].includes(op)) {
          const valid = (type) =>
            type === "bool" ||
            type === "byte" ||
            type === "int" ||
            type === "long" ||
            type === "double";

          if (!valid(leftType)) {
            this.IRB.emitError(
              "TypeError",
              `Logical operator '${op}' cannot be applied to '${leftType}'`,
              node,
            );
          }

          if (!valid(rightType)) {
            this.IRB.emitError(
              "TypeError",
              `Logical operator '${op}' cannot be applied to '${rightType}'`,
              node,
            );
          }

          node.inferredType = "bool";
          return "bool";
        }

        this.IRB.emitError("SyntaxError", `Unknown operator '${op}'`, node);
      }

      case "UNARY_EXPRESSION": {
        const valueType = this.infer(node.argument);

        if (node.operator === "!") {
          node.inferredType = "bool";
          return "bool";
        }

        if (node.operator === "+" || node.operator === "-") {
          this.ensureNumeric(valueType, node.operator, node);

          const result =
            node.operator === "-" && valueType === "byte"
              ? "byte"
              : valueType === "byte"
                ? "int"
                : valueType;

          node.inferredType = result;
          return result;
        }

        if (node.operator === "~") {
          if (!["byte", "int", "long"].includes(valueType)) {
            this.IRB.emitError(
              "TypeError",
              `Bitwise NOT '~' requires integer types. Got '${valueType}'`,
              node,
            );
          }

          const result = valueType === "byte" ? "int" : valueType;

          node.inferredType = result;
          return result;
        }

        if (node.operator === "++" || node.operator === "--") {
          this.ensureNumeric(valueType, node.operator, node);

          node.inferredType = valueType;
          return valueType;
        }

        this.IRB.emitError(
          "SyntaxError",
          `Unknown unary operator '${node.operator}'`,
          node,
        );
      }

      case "TERNARY": {
        const conditionType = this.infer(node.condition);

        if (conditionType !== "bool") {
          this.IRB.emitError(
            "TypeError",
            "Ternary condition must be bool",
            node,
          );
        }

        const leftType = this.infer(node.trueExpr);

        const rightType = this.infer(node.falseExpr);

        if (leftType !== rightType) {
          this.IRB.emitError(
            "TypeError",
            `Ternary type mismatch '${leftType}' != '${rightType}'`,
            node,
          );
        }

        node.inferredType = leftType;
        return leftType;
      }

      case "VARIABLE_DECLARATION": {
        let finalType;

        if (node.dataType === "auto") {
          finalType = this.infer(node.value, "auto");
        } else {
          finalType = node.dataType;

          const valueType = this.infer(node.value);

          if (valueType !== finalType) {
            this.IRB.emitError(
              "TypeError",
              `Cannot assign '${valueType}' to '${finalType}'`,
              node,
            );
          }
        }

        node.inferredType = finalType;
        return finalType;
      }

      default:
        this.IRB.emitError(
          "InferError",
          `Cannot infer node type '${node.type}'`,
          node,
        );
    }
  }

  inferMemberAccess(node, context) {
    const { base, fields } = this.IRB.resolveMemberChain(node);

    if (!base) {
      this.IRB.emitError("ReferenceError", "Cannot resolve member base", node);
    }

    // Namespace function
    if (base.type === "variable") {
      const namespace = this.IRB.getVar(base.name, node);

      if (namespace && namespace.type === "namespace") {
        const entry = this.resolveNamespaceFunction(namespace, fields, node);

        const returnType = this.normalizeReturnType(entry[1]);

        this.checkFnRetType(returnType, context, node);

        node.inferredType = returnType;

        return returnType;
      }
    }

    if (base.type === "THIS" && !this.IRB.currentStruct) {
      this.IRB.emitError(
        "ReferenceError",
        "'this' used outside a struct method",
        node,
      );
    }

    let currentType =
      base.type === "THIS"
        ? this.IRB.currentStruct
        : this.infer(base, context);
    let currentGeneric = null;

    for (const fieldName of fields) {
      const prop = BUILTIN_STRUCT_PROPS[currentType]?.[fieldName];

      if (prop) {
        currentType = this.normalizeReturnType(prop.returnType);
        currentGeneric = null;
        continue;
      }

      const structInfo = this.IRB.getStruct(currentType);

      if (!structInfo) {
        this.IRB.emitError(
          "ReferenceError",
          `Cannot access field '${fieldName}' on non-struct type '${currentType}'`,
          node,
        );
      }

      const fieldIndex = structInfo.fieldMap[fieldName];

      if (fieldIndex === undefined) {
        const methodName = `${currentType}_${fieldName}`;
        const fn = this.IRB.getFunction(methodName);

        if (!fn) {
          this.IRB.emitError(
            "ReferenceError",
            `Unknown field '${fieldName}' in struct '${currentType}'`,
            node,
          );
        }

        const returnType = this.normalizeReturnType(fn.returnType);

        currentType = returnType;
        currentGeneric = fn.generic || null;

        continue;
      }

      const fieldInfo = structInfo.layout[fieldIndex];

      if (!fieldInfo) {
        this.IRB.emitError(
          "InternalError",
          `Unknown field index '${fieldIndex}' in struct '${currentType}'`,
          node,
        );
      }

      if (fieldInfo.isList) {
        currentType = "List";
        currentGeneric = fieldInfo.generic || null;
      } else {
        currentType = fieldInfo.type;
        currentGeneric = null;
      }
    }

    this.checkFnRetType(currentType, context, node);

    node.inferredType = currentType;

    if (currentGeneric) {
      node.inferredGeneric = currentGeneric;
    }

    return currentType;
  }

  resolveNamespaceFunction(namespace, fields, node) {
    const namespaceName = namespace.name;

    const map = namespace.members || NAMESPACE_REG[namespaceName];

    if (!map) {
      this.IRB.emitError(
        "InternalError",
        `Namespace '${namespaceName}' has no member registry`,
        node,
      );
    }

    const functionName = fields.join("_");

    const entry = this.findNamespaceFunction(map, functionName);

    if (!entry) {
      this.IRB.emitError(
        "ReferenceError",
        `Unknown function '${namespaceName}.${functionName}'`,
        node,
      );
    }

    return entry;
  }

  findNamespaceFunction(map, name) {
    if (!map) {
      return null;
    }

    for (const key of Object.keys(map)) {
      const entry = map[key];

      if (!entry) {
        continue;
      }

      const generatedName = entry[0];

      if (
        key === name ||
        generatedName === name ||
        generatedName === `_${name}` ||
        generatedName.endsWith(`_${name}`)
      ) {
        return entry;
      }
    }

    return null;
  }

  extractVariableType(data) {
    if (!data) {
      return null;
    }

    return data.type;
  }

  ensureInferable(type, data, node) {
    if (this.inferableTypes.has(type)) {
      return;
    }

    if (
      data?.isList ||
      data?.generic?.generic?.type === "List" ||
      type === "List"
    ) {
      this.IRB.emitError(
        "TypeError",
        "cannot infer 'auto' type for 'List<T>'. specify an explicit type",
        node,
      );
    }

    if (data?.isStruct || this.IRB.hasStruct(type)) {
      this.IRB.emitError(
        "TypeError",
        "cannot infer 'auto' type for 'struct'. specify an explicit type",
        node,
      );
    }

    if (
      data?.isArray ||
      data?.array ||
      data?.isFixedArray ||
      data?.fixedArray ||
      data?.dimensions?.length > 0
    ) {
      this.IRB.emitError(
        "TypeError",
        "cannot infer 'auto' type for fixed-size arrays. specify an explicit type",
        node,
      );
    }

    this.IRB.emitError(
      "TypeError",
      `cannot infer 'auto' type '${type}'. specify an explicit type`,
      node,
    );
  }

  normalizeReturnType(type) {
    if (!type) {
      return "void";
    }

    if (typeof type === "object") {
      type = type.type;
      if (!type) {
        return "void";
      }
    }

    if (ZEN_TYPES_MAP[type]) {
      return ZEN_TYPES_MAP[type];
    }

    return type;
  }

  checkFnRetType(type, context, node) {
    if (context !== "fnret" && context !== "auto") {
      return;
    }

    if (this.inferableTypes.has(type)) {
      return;
    }

    if (type === "List") {
      this.IRB.emitError(
        "TypeError",
        "cannot infer 'auto' type for 'List<T>'. specify an explicit type",
        node,
      );
    }

    if (this.IRB.hasStruct(type)) {
      this.IRB.emitError(
        "TypeError",
        "cannot infer 'auto' type for 'struct'. specify an explicit type",
        node,
      );
    }

    this.IRB.emitError(
      "TypeError",
      `cannot infer 'auto' type '${type}'. specify an explicit type`,
      node,
    );
  }

  setInferredType(node, type, context) {
    if (context === "fnret" || context === "auto") {
      this.ensureInferable(type, null, node);
    }

    node.inferredType = type;
    return type;
  }

  ensureNumeric(type, op, node) {
    if (!this.numericTypes.includes(type)) {
      this.IRB.emitError(
        "TypeError",
        `Operator '${op}' requires numeric types. Got '${type}'`,
        node,
      );
    }

    return type;
  }

  unifyTypes(a, b, node) {
    if (this.IRB.diffType(a, b))
      this.IRB.emitError(
        "TypeError",
        `List literal elements disagree: ${a} vs ${b}`,
        node,
      );
    return a.includes("?") ? b : a; // "?" = unknown element type of []
  }

  inferFull(node) {
    // pure; returns canonical type string or null
    switch (node?.type) {
      case "variable":
        return this.IRB.typeOf(this.IRB.getVar(node.name, node));

      case "THIS":
        return this.IRB.currentStruct;

      case "TERNARY": {
        const t = this.inferFull(node.trueExpr);
        return t != null ? t : this.infer(node);
      }

      case "ARRAY": {
        if (!node.elements?.length) return "List<?>";
        let elem = null;
        for (const el of node.elements) {
          if (el?.type === "STRUCT_LITERAL") {
            elem = elem ?? "?";
            continue;
          }
          const t = this.inferFull(el);
          if (t == null) return null;
          elem = elem == null ? t : this.unifyTypes(elem, t, node);
        }
        return `List<${elem}>`;
      }

      case "ARRAY_ACCESS": {
        const base = this.inferFull(node.array);
        if (base == null) return null;
        if (base.startsWith("List<")) return base.slice(5, -1);
        const root = this.IRB.getBaseArray(node.array);
        const rd =
          root?.type === "variable" ? this.IRB.getVar(root.name, root) : null;
        if (rd?.isList)
          this.IRB.emitError(
            "TypeError",
            `too many indexes for list '${root.name}' (cannot index '${base}')`,
            node,
          );
        return this.infer(node);
      }

      case "CALL": {
        if (node.callee?.type === "MEMBER_ACCESS") {
          const f = node.callee.field;
          if (f === "getList" && node.generic)
            return this.IRB.typeOf(node.generic);
          if (f === "pop") {
            const o = this.inferFull(node.callee.object);
            if (o?.startsWith("List<")) return o.slice(5, -1);
          }

          const { base } = this.IRB.resolveMemberChain(node.callee);
          const nsv =
            base?.type === "variable"
              ? this.IRB.getVar(base.name, node.callee)
              : null;
          if (!(nsv && nsv.type === "namespace")) {
            const ot = this.inferFull(node.callee.object);
            if (
              ot &&
              this.IRB.hasStruct(ot) &&
              !this.IRB.getStruct(ot).isBuiltin
            ) {
              const mfn = this.IRB.getFunction(`${ot}_${f}`, node);
              if (mfn?.generic) return this.IRB.typeOf(mfn.generic);
            }
          }
          return this.infer(node);
        }
        if (
          node.name &&
          !STD_FUNCTIONS.includes(node.name) &&
          !BUILTIN_MAP[node.name]
        ) {
          const fn = this.IRB.resolveFunction(node.name);
          if (fn?.generic) return this.IRB.typeOf(fn.generic);
        }
        if (node.name && STD_FUNCTIONS.includes(node.name)) {
          const z = STD_FUNCTIONS_SCHEMA[node.name]?.zenRet;
          const m = z && /^List<(.+)>$/.exec(z);
          if (m)
            return this.IRB.typeOf({ type: "List", generic: { type: m[1] } });
        }
        return this.infer(node);
      }

      case "MEMBER_ACCESS": {
        const t = this.infer(node);
        return t === "List" && node.inferredGeneric
          ? this.IRB.typeOf(node.inferredGeneric)
          : t;
      }

      case "STRUCT_LITERAL":
        return null; // needs the expected type; pass {lenient:true}
      default:
        return this.infer(node);
    }
  }
}
