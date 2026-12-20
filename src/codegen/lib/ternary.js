export class Ternary {
  constructor(IRB, expr) {
    this.IRB = IRB;
    this.expr = expr;
  }

  ternary(node) {
    const cond = this.expr.handleExpression(node.condition);
    this.IRB.emitExpr(cond);

    const trueLabel = this.IRB.newLabel("ternary_true");
    const falseLabel = this.IRB.newLabel("ternary_false");
    const trueEnd = this.IRB.newLabel("ternary_true_end");
    const falseEnd = this.IRB.newLabel("ternary_false_end");
    const mergeLabel = this.IRB.newLabel("ternary_merge");

    const boolPtr = this.IRB.toBool(cond.ptr, cond.type);
    this.IRB.emit(
      `br i1 ${boolPtr}, label %${trueLabel}, label %${falseLabel}`,
    );

    const branch = (label, endLabel, exprNode) => {
      this.IRB.emit(`${label}:`);
      const v = this.expr.handleExpression(exprNode);
      this.IRB.emitExpr(v);

      let ptr = v.ptr;

      // strings: result must be owned, so dup a borrowed one
      if (v.type === "string" && !v.isList && !(v.isTemp || v.isLiteral)) {
        this.IRB.declareOneTime("_str_dup", "declare ptr @_str_dup(ptr)");
        const d = this.IRB.newTemp();
        this.IRB.emit(`${d} = call ptr @_str_dup(ptr ${ptr})`);
        ptr = d;
      }

      if (v.isList) {
        if (!(v.fromParam || v.isListLiteral || v.needsLoad === false)) {
          const l = this.IRB.newTemp();
          this.IRB.emit(`${l} = load ptr, ptr ${ptr}`);
          ptr = l;
        }
        if (v.isVarRef || v.fromParam || v.isListAccess) {
          this.IRB.declareOneTime(
            "zen_retain",
            "declare void @zen_retain(ptr)",
          );
          this.IRB.emit(`call void @zen_retain(ptr ${ptr})`);
        }
      }

      this.IRB.emit(`br label %${endLabel}`);
      this.IRB.emit(`${endLabel}:`);
      this.IRB.emit(`br label %${mergeLabel}`);

      return { v, ptr };
    };

    const T = branch(trueLabel, trueEnd, node.trueExpr);
    const F = branch(falseLabel, falseEnd, node.falseExpr);
    const t = T.v;
    const f = F.v;

    if (t.isList || f.isList) {
      if (t.isList !== f.isList) {
        this.IRB.emitError(
          "TypeError",
          `ternary expression requires matching types, got '${t.isList ? "List" : t.type}' and '${f.isList ? "List" : f.type}'`,
          node,
        );
      }
    } else if (t.type !== f.type) {
      this.IRB.emitError(
        "TypeError",
        `ternary expression requires matching types, got '${t.type}' and '${f.type}'`,
        node,
      );
    }

    let resultType = t.llvmType;
    const isStruct = this.IRB.hasStruct(t.type);
    if (isStruct) resultType = "ptr";

    this.IRB.emit(`${mergeLabel}:`);

    const result = this.IRB.newTemp();
    this.IRB.emit(
      `${result} = phi ${resultType} ` +
        `[ ${T.ptr}, %${trueEnd} ], [ ${F.ptr}, %${falseEnd} ]`,
    );

    return {
      ptr: result,
      type: t.type || f.type,
      llvmType: resultType,
      local: [],
      global: [],
      isVarRef: false,
      isStruct,
      isList: t.isList || f.isList,
      isTemp: t.type === "string" && !t.isList,
      ...(t.isList || f.isList
        ? {
            needsLoad: false,
            isDirectCall: true,
            generic: t.generic ?? f.generic,
          }
        : {}),
      endLabel: mergeLabel,
    };
  }
}
