export class Block {
  constructor(IRB, codegen) {
    this.IRB = IRB;
    this.codegen = codegen;
  }

  block(blockNode, globalScope) {
    if (!blockNode) return;

    if (blockNode.type === "BLOCK") {
      this.IRB.enterScope();

      for (const stmt of blockNode.body || []) {
        this.codegen.dispatch(stmt, false, true); // third param: flag for if its inside any block to prevent double function hoisting
      }
      this.IRB.releaseTopScope();
      this.IRB.exitScope();
      return;
    }

    // SINGLE STATEMENT
    this.IRB.enterScope();
    this.codegen.dispatch(blockNode, globalScope);
    this.IRB.releaseTopScope();
    this.IRB.exitScope();
  }
}
