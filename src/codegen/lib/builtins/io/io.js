export class IO {
  constructor(IRB, expr) {
    this.IRB = IRB;
    this.expr = expr;
  }

  resolveValue(arg, node) {
    let expr = null,
      type,
      valuePtr;

    const isFunction =
      arg?.type === "variable" && this.IRB.functions.has(arg.name);

    if (isFunction) {
      type = "string";
      valuePtr = this.IRB.newGlobalStringEmit(`Function<${arg.name}>`).name;
    } else {
      arg.line = node?.line;
      arg.column = node?.column;
      expr = this.expr.handleExpression(arg, false);
      this.IRB.emitExpr(expr);
      type = expr.type;
      valuePtr = expr.ptr;
    }

    if (expr) {
      if (expr.isArray) {
        valuePtr = this.IRB.newGlobalStringEmit("<array>").name;
        type = "string";
      }
      if (expr.isStruct) {
        valuePtr = this.IRB.newGlobalStringEmit(`struct<${expr.type}>`).name;
        type = "string";
      }
      if (expr.isList && typeof expr.generic === "object") {
        valuePtr = this.IRB.newGlobalStringEmit(
          `${this.IRB.getExpressionTypeString(expr)}`,
        ).name;
        type = "string";
      }
    }

    return { expr, type, valuePtr };
  }

  screen(node) {
    const args = node.args;

    if (!args) {
      this.IRB.emitError(
        "SyntaxError",
        "'screen()' must be called as a function",
        node,
      );
    }

    this.IRB.declareOneTime("printf", "declare i32 @printf(ptr, ...)");
    this.IRB.declareOneTime("fflush", "declare i32 @fflush(ptr)");

    if (args.length > 2) {
      this.IRB.emitError(
        "ArgumentError",
        "screen() takes at most 2 arguments",
        node,
      );
    }

    let format = null;
    let arg = args[0];

    // format override
    if (args.length === 2) {
      if (args[1].type !== "string") {
        this.IRB.emitError(
          "ArgumentError",
          "screen() second parameter must be string",
          node,
        );
      }

      format = args[1].value;
    }

    let { expr, type, valuePtr } = this.resolveValue(arg, node);

    const allowed = {
      int: /^[diuxXoc]$/,
      byte: /^[diuxXoc]$/,
      long: /^ll[diuxXo]$/,
      double: /^l?[fFeEgGaA]$/,
      string: /^s$/,
    };

    if (format && allowed[type]) {
      const specs = [];
      const rest = format.replace(
        /%%|%[-+ #0]*\d*(?:\.\d+)?(hh|h|ll|l|L|z|j|t)?([a-zA-Z])/g,
        (m, len, conv) => {
          if (m !== "%%") specs.push((len || "") + conv);
          return "";
        },
      );

      const ok =
        !rest.includes("%") &&
        ((specs.length === 1 && allowed[type].test(specs[0])) ||
          (type === "string" && specs.length === 0));

      if (!ok) {
        this.IRB.emitError(
          "ArgumentError",
          `invalid screen() format for type '${type}'`,
          node,
        );
      }
    }

    switch (type) {
      case "int": {
        this.IRB.emitScreenInt(valuePtr, format || "%d\n");
        break;
      }

      case "double": {
        this.IRB.emitScreenDouble(valuePtr, format || "%lf\n");
        break;
      }

      case "byte": {
        this.IRB.emitScreenByte(valuePtr, format || "%d\n");
        break;
      }

      case "bool": {
        if (format !== null) {
          this.IRB.emitError(
            "ArgumentError",
            "screen() format string is not supported for bool",
            node,
          );
        }
        this.IRB.emitScreenBool(valuePtr);
        break;
      }

      case "long": {
        this.IRB.emitScreenLong(valuePtr, format || "%lld\n");
        break;
      }

      case "string": {
        let strFormat = format || "%s\n";

        if (!/%[-+0-9.#]*s/.test(strFormat)) {
          strFormat += "%s";
        }

        this.IRB.emitScreenString(valuePtr, strFormat);
        if (expr) this.IRB.cleanupBuiltinStringTemps([expr]);

        break;
      }

      default:
        this.IRB.emitError(
          "TypeError",
          `screen() unsupported type: ${type}`,
          node,
        );
    }
  }

  print(node) {
    const args = node.args;

    if (!args) {
      this.IRB.emitError(
        "SyntaxError",
        "'print()' must be called as a function",
        node,
      );
    }

    this.IRB.declareOneTime("printf", "declare i32 @printf(ptr, ...)");
    this.IRB.declareOneTime("fflush", "declare i32 @fflush(ptr)");

    if (args.length === 0) {
      const empty = this.IRB.newGlobalStringEmit("").name;
      this.IRB.emitScreenString(empty, "%s\n");
      return;
    }

    args.forEach((arg, i) => {
      const sep = i === args.length - 1 ? "\n" : " ";
      const { expr, type, valuePtr } = this.resolveValue(arg, node);

      switch (type) {
        case "int":
          this.IRB.emitScreenInt(valuePtr, `%d${sep}`);
          break;
        case "double":
          this.IRB.emitScreenDouble(valuePtr, `%lf${sep}`);
          break;
        case "byte":
          this.IRB.emitScreenByte(valuePtr, `%d${sep}`);
          break;
        case "long":
          this.IRB.emitScreenLong(valuePtr, `%lld${sep}`);
          break;
        case "bool":
          this.IRB.emitScreenBool(valuePtr, sep);
          break;
        case "string":
          this.IRB.emitScreenString(valuePtr, `%s${sep}`);
          if (expr) this.IRB.cleanupBuiltinStringTemps([expr]);
          break;
        default:
          this.IRB.emitError(
            "TypeError",
            `print() unsupported type: ${type}`,
            node,
          );
      }
    });
  }

  input(node) {
    this.IRB.declareOneTime("sys_input", "declare ptr @_sys_input(ptr)");

    const args = node?.value?.args || node?.args;

    const ptr = this.IRB.newTemp();

    let promptPtr = "null";

    if (args.length !== 0) {
      if (args.length > 1) {
        this.IRB.emitError(
          "ArgumentError",
          `input() expects 0 or 1 argument, but got ${args.length}`,
          node,
        );
      }

      const expr = this.expr.handleExpression(args[0]);

      const displayType = expr?.isList ? "List" : expr.type;

      if (expr.type !== "string" || expr.isList) {
        this.IRB.emitError(
          "TypeError",
          `input() prompt must be string, got ${displayType}`,
          args[0],
        );
      }
      this.IRB.emitExpr(expr);

      promptPtr = expr.ptr;

      this.IRB.emit(`${ptr} = call ptr @_sys_input(ptr ${promptPtr})`);
      this.IRB.cleanupBuiltinStringTemps([expr]);
    } else {
      this.IRB.emit(`${ptr} = call ptr @_sys_input(ptr ${promptPtr})`);
    }

    return {
      ptr,
      type: "string",
      llvmType: "ptr",
      needsLoad: false,
      local: [],
      global: [],
      isTemp: true,
    };
  }
}
