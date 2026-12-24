import fs from "fs";
import path from "path";
import { execSync, spawnSync } from "child_process";
import { fileURLToPath, pathToFileURL } from "url";
import { performance } from "node:perf_hooks";
import { ModuleFiles } from "../src/codegen/lib/moduleFiles.js";
import readline from "readline";
import crypto from "crypto";
import {
  fetchRemoteSync,
  remoteModuleName,
} from "../src/codegen/lib/remote.js";

export class Compiler {
  constructor(args, optFlag) {
    this.args = args;
    this.optFlag = optFlag;
    this.source = null;
    this.moduleName = null;
    this.PROJECT_ROOT = null;
    this.COMPILER_ROOT = null;
    this.IRB = null;
    this.moduleFiles = new ModuleFiles();
    this.isWindows = process.platform === "win32";
  }

  async repl() {
    const rl = readline.createInterface({
      input: process.stdin,
      output: process.stdout,
      prompt: ">>> ",
    });
    let exitingWithCommand = false;
    const declarations = []; // persisted forever — decls only, no side effects on replay
    const replDir = path.join(process.cwd(), ".zen", "repl");
    const replFile = path.join(replDir, "repl.zen");

    fs.mkdirSync(replDir, { recursive: true });

    console.log("Zen REPL");
    console.log("Type exit() or press Ctrl+D to exit.");

    rl.prompt();

    rl.on("line", (line) => {
      const input = line.trim();

      if (input === "exit()") {
        exitingWithCommand = true;
        rl.close();
        return;
      }

      if (!input) {
        rl.prompt();
        return;
      }

      const isDecl = this.isDeclaration(input);
      const program = [...declarations, input].join("\n") + "\n";

      fs.writeFileSync(replFile, program);

      const result = spawnSync(
        process.execPath,
        [process.argv[1], "run", replFile],
        { stdio: "inherit" },
      );

      if (result.error) {
        console.error(`error: ${result.error.message}`);
      } else if (isDecl && result.status === 0) {
        declarations.push(input);
      }

      rl.prompt();
    });

    rl.on("close", () => {
      if (!exitingWithCommand) console.log();
      console.log("Bye!");
      try {
        fs.rmSync(replDir, { recursive: true, force: true });
      } catch {}

      process.exit(0);
    });
  }

  ensureRuntimeArchive(runtimeDir, names) {
    const lib = path.join(runtimeDir, "libzenrt.a");
    const srcs = names.map((n) =>
      path.join(
        runtimeDir,
        `${this.isWindows && n === "runtime" ? "w_runtime" : n}.c`,
      ),
    );

    const stale =
      !fs.existsSync(lib) ||
      srcs.some((s) => fs.statSync(s).mtimeMs > fs.statSync(lib).mtimeMs);

    if (stale) {
      const objs = names.map((n) => path.join(runtimeDir, `${n}.o`));
      names.forEach((n, i) => {
        this.run(`clang -O2 -fPIC -c "${srcs[i]}" -o "${objs[i]}"`);
      });
      this.run(`ar rcs "${lib}" ${objs.map((o) => `"${o}"`).join(" ")}`);
    }

    return lib;
  }

  isDeclaration(line) {
    const DECL_STARTERS = [
      "int",
      "double",
      "bool",
      "string",
      "byte",
      "long", // PRIMITIVE_TYPES
      "List",
      "Map",
      "struct",
      "fn",
      "const",
      "enum",
      "extern",
      "auto",
    ];

    return (
      new RegExp(`^(${DECL_STARTERS.join("|")})\\b`).test(line) ||
      /^import\b/.test(line)
    );
  }

  setCompilerRoot() {
    const __filename = fileURLToPath(import.meta.url);
    const __dirname = path.dirname(__filename);
    this.COMPILER_ROOT = path.resolve(__dirname, "..");
  }

  isURL(input) {
    return /^https?:\/\//.test(input);
  }

  getSourceFiles(inputs, recursive = false) {
    const SKIP_DIRS = new Set(["node_modules", "build", ".git", ".zen"]);
    const isFmtable = (name) =>
      name.endsWith(".zen") && !name.includes(".formatted.");

    const files = [];

    const walk = (dir) => {
      for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
        const full = path.join(dir, e.name);
        if (e.isDirectory()) {
          if (recursive && !SKIP_DIRS.has(e.name)) walk(full);
        } else if (e.isFile() && isFmtable(e.name)) {
          files.push(full);
        }
      }
    };

    for (const input of inputs) {
      if (!fs.existsSync(input)) {
        console.error(`error: Path not found: ${input}`);
        process.exit(1);
      }
      if (fs.statSync(input).isDirectory()) {
        walk(input);
      } else if (isFmtable(path.basename(input))) {
        files.push(input);
      }
    }

    return [...new Set(files.map((f) => path.resolve(f)))];
  }

  pathType(input) {
    if (this.isURL(input)) return "remote";

    if (input.endsWith(".zen") && fs.existsSync(input)) return "local";
    if (fs.existsSync(path.join(input, "zen.json"))) return "project";

    return "unknown";
  }

  setProjectRoot(input) {
    const type = this.pathType(input);

    if (type === "local") {
      this.PROJECT_ROOT = path.dirname(path.resolve(input));
    } else if (type === "project") {
      this.PROJECT_ROOT = path.resolve(input);
    } else {
      this.PROJECT_ROOT = process.cwd();
    }
  }

  async fetchRemote(url) {
    try {
      const res = await fetch(url);
      if (!res.ok) {
        throw new Error(`HTTP ${res.status}`);
      }
      return await res.text();
    } catch (err) {
      console.error(`error: Failed to fetch remote: ${err.message}`);
      process.exit(1);
    }
  }

  async setSource(input, IRB) {
    const type = this.pathType(input);

    if (type === "local") {
      try {
        this.source = IRB.safeReadFile(input);
      } catch (err) {
        console.error(`error: Failed to read file: ${err.message}`);
        process.exit(1);
      }
    } else if (type === "project") {
      const configPath = path.join(input, "zen.json");

      try {
        const configText = fs.readFileSync(configPath, "utf8");
        const config = JSON.parse(configText);

        if (!config.main) {
          console.error("error: zen.json missing 'main' entry point");
          process.exit(1);
        }

        const entryPath = path.join(input, config.main);
        if (!fs.existsSync(entryPath)) {
          console.error(`error: Entry point not found: ${config.main}`);
          process.exit(1);
        }

        this.source = IRB.safeReadFile(entryPath);
      } catch (err) {
        if (err instanceof SyntaxError) {
          console.error("error: Invalid zen.json format");
        } else {
          console.error(`error: Failed to read project: ${err.message}`);
        }
        process.exit(1);
      }
    } else if (type === "remote") {
      this.source = await this.fetchRemote(input);
    } else {
      console.error(`error: file not found: ${input}`);
      process.exit(1);
    }
  }

  extractModuleName(input) {
    if (this.isURL(input)) {
      this.moduleName = remoteModuleName(input);
    } else {
      this.moduleName = path.basename(input, path.extname(input));
    }
  }

  run(cmd) {
    try {
      execSync(cmd, { stdio: "inherit" });
    } catch {
      process.exit(1);
    }
  }

  getLibDirs(prefix) {
    const dirs = [path.join(prefix, "lib")];

    try {
      const entries = fs.readdirSync(path.join(prefix, "lib"), {
        withFileTypes: true,
      });
      for (const entry of entries) {
        if (entry.isDirectory()) {
          dirs.push(path.join(prefix, "lib", entry.name));
        }
      }
    } catch {
      // $PREFIX/lib doesn't exist or isn't readable — fall back to just the base dir
    }

    return dirs;
  }

  async compile(command) {
    this.setCompilerRoot();

    let file = this.args[1];

    if (!file) {
      console.error("error: missing input file");
      process.exit(1);
    }

    const entryUrl = this.isURL(file) ? file : null;
    if (entryUrl) {
      try {
        file = fetchRemoteSync(entryUrl);
      } catch (err) {
        console.error(`error: Failed to fetch remote: ${err.message}`);
        process.exit(1);
      }
    }
    
    let outArg = null;
    const outIndex = this.args.indexOf("-o");
    if (command === "build" && outIndex !== -1) {
      outArg = this.args[outIndex + 1];
      if (!outArg) {
        console.error("error: -o expects a name or directory");
        process.exit(1);
      }
      this.args.splice(outIndex, 2);
    }

    const linkIndex = this.args.indexOf("--link");
    const flagsIndex = this.args.indexOf("--flags");

    let extraLinkObjs = [];
    let extraFlags = [];

    if (linkIndex !== -1) {
      const end =
        flagsIndex !== -1 && flagsIndex > linkIndex
          ? flagsIndex
          : this.args.length;

      extraLinkObjs = this.args.slice(linkIndex + 1, end);

      for (const obj of extraLinkObjs) {
        if (!obj.endsWith(".o") && !obj.endsWith(".c")) {
          console.error(`error: --link expects .o or .c file, got '${obj}'`);
          process.exit(1);
        }

        if (!fs.existsSync(obj)) {
          console.error(`error: Link object not found: ${obj}`);
          process.exit(1);
        }
      }
    }

    if (flagsIndex !== -1) {
      extraFlags = this.args.slice(flagsIndex + 1);

      for (const flag of extraFlags) {
        if (!flag.trim()) {
          console.error("error: --flags expects linker flags");
          process.exit(1);
        }
      }
    }

    this.extractModuleName(entryUrl ?? file);
    this.setProjectRoot(file);
    if (entryUrl && command === "build") this.PROJECT_ROOT = process.cwd();

    let packageNativeObjs = [];

    if (this.pathType(file) === "project") {
      const configPath = path.join(this.PROJECT_ROOT, "zen.json");

      if (!fs.existsSync(configPath)) {
        console.error(`error: Package configuration not found: ${configPath}`);
        process.exit(1);
      }

      let config;

      try {
        config = JSON.parse(fs.readFileSync(configPath, "utf8"));
      } catch (err) {
        console.error(`error: Invalid zen.json: ${err.message}`);
        process.exit(1);
      }

      if (config.native !== undefined) {
        if (!Array.isArray(config.native)) {
          console.error("error: 'native' in zen.json must be an array");
          process.exit(1);
        }

        for (const nativeFile of config.native) {
          if (typeof nativeFile !== "string" || !nativeFile.trim()) {
            console.error(
              "error: each native dependency must be a non-empty string",
            );
            process.exit(1);
          }

          const nativePath = path.resolve(this.PROJECT_ROOT, nativeFile);

          if (!fs.existsSync(nativePath)) {
            console.error(`error: Native object not found: ${nativeFile}`);
            process.exit(1);
          }

          if (!fs.statSync(nativePath).isFile()) {
            console.error(
              `error: Native dependency is not a file: ${nativeFile}`,
            );
            process.exit(1);
          }

          if (!nativePath.endsWith(".o") && !nativePath.endsWith(".c")) {
            console.error(
              `error: Native dependency must be a .o or .c file: ${nativeFile}`,
            );
            process.exit(1);
          }

          packageNativeObjs.push(nativePath);
        }
      }
    }

    let IRBuilder;
    try {
      IRBuilder = (
        await import(
          pathToFileURL(
            path.join(this.COMPILER_ROOT, "src/codegen/helper/helper.js"),
          ).href
        )
      ).IRBuilder;
    } catch (err) {
      console.error("error: Failed to load IRBuilder" + err);
      process.exit(1);
    }

    const IRB = new IRBuilder(this.moduleName);
    this.IRB = IRB;

    let Lexer;
    try {
      Lexer = (
        await import(
          pathToFileURL(path.join(this.COMPILER_ROOT, "src/lexer/lexer.js"))
            .href
        )
      ).Lexer;
    } catch (err) {
      console.error("error: Failed to load Lexer");
      process.exit(1);
    }

    let Parser;
    try {
      Parser = (
        await import(
          pathToFileURL(path.join(this.COMPILER_ROOT, "src/parser/parser.js"))
            .href
        )
      ).Parser;
    } catch (err) {
      console.error("error: Failed to load Parser");
      process.exit(1);
    }

    if (command === "fmt") {
      let Fmt;

      try {
        Fmt = (
          await import(
            pathToFileURL(path.join(this.COMPILER_ROOT, "tooling/fmt/fmt.js"))
              .href
          )
        ).Fmt;
      } catch (e) {
        console.error("error: Failed to load formatter");
        console.log(e);
        process.exit(1);
      }

      const formatFile = (filePath) => {
        const start = performance.now();

        const fmtIRB = new IRBuilder(path.basename(filePath, ".zen"));

        const source = fmtIRB.safeReadFile(filePath);

        const preserveComments = !process.argv.includes("--no-comments");

        const lexer = new Lexer(source, fmtIRB, 1, 1, { preserveComments });
        const tokens = lexer.tokenize();

        const parser = new Parser(tokens, fmtIRB, { preserveComments });
        const ast = parser.parse();

        const fmt = new Fmt(ast);
        const formatted = fmt.format();

        if (!formatted.trim()) {
          console.error(`error: failed to format '${filePath}'`);
          process.exit(1);
        }

        const ext = path.extname(filePath);
        const outPath = filePath.slice(0, -ext.length) + ".formatted" + ext;

        fs.writeFileSync(outPath, formatted);

        const end = performance.now();

        console.log(
          `Formatted ${filePath} -> ${outPath} (${(end - start).toFixed(2)} ms)`,
        );
      };

      const fmtArgs = this.args.slice(1);
      const recursive =
        fmtArgs.includes("-r") || fmtArgs.includes("--recursive");
      const inputs = fmtArgs.filter((a) => !a.startsWith("-"));

      if (inputs.length === 0) {
        console.error("error: missing input path");
        process.exit(1);
      }

      const files = this.getSourceFiles(inputs, recursive);

      if (files.length === 0) {
        console.error("error: No .zen files found");
        process.exit(1);
      }

      for (const filePath of files) {
        formatFile(filePath);
      }

      process.exit(0);
    }

    await this.setSource(file, IRB);

    const lexer = new Lexer(this.source, IRB);
    const tokens = lexer.tokenize();

    if (command === "tokens") {
      console.log(JSON.stringify(tokens, null, 2));
      process.exit(0);
    }

    const parser = new Parser(tokens, IRB, {}, this.source);
    const ast = parser.parse();

    if (command === "ast") {
      console.log(JSON.stringify(ast, null, 2));
      process.exit(0);
    }

    if (command === "lint") {
      const lintIRB = new IRBuilder(this.moduleName);

      const lintLexer = new Lexer(this.source, lintIRB);
      const lintTokens = lintLexer.tokenize();

      const lintParser = new Parser(lintTokens, lintIRB);
      const lintAst = lintParser.parse();

      let Lint;
      try {
        Lint = (
          await import(
            pathToFileURL(
              path.join(this.COMPILER_ROOT, "/tooling/lint/lint.js"),
            ).href
          )
        ).Lint;
      } catch (err) {
        console.error("error: Failed to load Lint" + err);
        process.exit(1);
      }

      const lint = new Lint(lintAst);
      const { errors, warnings } = lint.run();

      for (const w of warnings) {
        console.warn(
          `warning: ${w.message}${w.line ? ` (line ${w.line}, col ${w.column})` : ""}`,
        );
      }

      for (const e of errors) {
        console.error(
          `error: ${e.message}${e.line ? ` (line ${e.line}, col ${e.column})` : ""}`,
        );
      }

      process.exit(errors.length > 0 ? 1 : 0);
    }

    let CodeGen;
    try {
      CodeGen = (
        await import(
          pathToFileURL(path.join(this.COMPILER_ROOT, "src/codegen/codegen.js"))
            .href
        )
      ).CodeGen;
    } catch (err) {
      console.error("error: Failed to load CodeGen");
      console.log(err);
      process.exit(1);
    }

    this.moduleFiles.baseDir = entryUrl
      ? path.dirname(file)
      : this.PROJECT_ROOT;
    this.moduleFiles.projectRoot = this.PROJECT_ROOT;
    this.moduleFiles.baseUrl = entryUrl;
    this.moduleFiles.startCompiling(file, this.source);

    const codegen = new CodeGen(ast, this.moduleFiles);
    const llvm = codegen.generateLLVM();

    if (codegen.IRB.exported && command === "run") {
      IRB.emitError("ModuleError", "exported modules cannot be run directly");
    }

    for (const [name, node] of this.moduleFiles.declFunctions) {
      if (!this.moduleFiles.defFunctions.has(name)) {
        IRB.emitError(
          "DeclarationError",
          `function '${name}' was declared but never defined`,
        );
      }
    }

    this.moduleFiles.finishCompiling(file);

    if (!llvm) {
      console.error("error: Code generation failed");
      process.exit(1);
    }

    if (command === "ir") {
      console.log(llvm.ir);
      process.exit(0);
    }

    const moduleFiles = this.moduleFiles.moduleFiles;
    const tmp = IRB.getTmpDir();

    const outLL = path.join(tmp, "main.ll");
    const outOptLL = path.join(tmp, "main_opt.ll");
    const outO = path.join(tmp, "main.o");

    try {
      fs.writeFileSync(outLL, llvm.ir);
    } catch (err) {
      console.error(`error: Failed to write IR: ${err.message}`);
      process.exit(1);
    }

    this.run(`opt ${this.optFlag} "${outLL}" -S -o "${outOptLL}"`);
    this.run(`llc -filetype=obj -relocation-model=pic "${outOptLL}" -o "${outO}"`);

    const moduleObjs = [];

    for (const ll of moduleFiles) {
      try {
        const absLL = path.isAbsolute(ll)
          ? ll
          : path.resolve(this.PROJECT_ROOT, ll);
        const obj = absLL.replace(".ll", ".o");
        this.run(`llc -filetype=obj -relocation-model=pic "${absLL}" -o "${obj}"`);
        moduleObjs.push(obj);
      } catch (err) {
        console.error(`error: Failed to compile module: ${err.message}`);
        process.exit(1);
      }
    }

    const runtimeDir = path.join(this.COMPILER_ROOT, "src/codegen/runtime");

    const runtimeFiles = [
      "runtime",
      "listRuntime",
      "mapRuntime",
      "curlRuntime",
      "httpRuntime",
      "jsonRuntime",
      "tcp",
      "zenArc",
    ];

    const runtimeObjs = [this.ensureRuntimeArchive(runtimeDir, runtimeFiles)];

    const stdlibDir = path.join(this.COMPILER_ROOT, "src/zen_stdlib");

    const stdlibObjs = [
      fs.existsSync(path.join(stdlibDir, "constants.o"))
        ? path.join(stdlibDir, "constants.o")
        : path.join(stdlibDir, "constants.ll"),

      fs.existsSync(path.join(stdlibDir, "zen_stdlib_opt.o"))
        ? path.join(stdlibDir, "zen_stdlib_opt.o")
        : path.join(stdlibDir, "zen_stdlib_opt.ll"),
    ];

    let name = this.moduleName;
    if (!name || name === "." || name === "..") name = path.basename(this.PROJECT_ROOT);

    let outputExe = path.join(IRB.getTmpDir(), name);
    if (command === "build") {
      outputExe = path.resolve(outArg ?? name);
      const isDir = fs.existsSync(outputExe) && fs.statSync(outputExe).isDirectory();
      if (outArg && (isDir || /[\\/]$/.test(outArg))) outputExe = path.join(outputExe, name);
    }

    if (outputExe.endsWith(".zen")) {
      console.error(`error: refusing to overwrite '${outputExe}'`);
      process.exit(1);
    }

    if (this.isWindows && !outputExe.toLowerCase().endsWith(".exe")) outputExe += ".exe";
    fs.mkdirSync(path.dirname(outputExe), { recursive: true });

    const allNativeFiles = [
      ...packageNativeObjs,
      ...this.moduleFiles.nativeFiles,
    ];

    const compiledNativeObjs = [];

    for (const nativeFile of allNativeFiles) {
      if (nativeFile.endsWith(".o")) {
        compiledNativeObjs.push(nativeFile);
        continue;
      }

      if (nativeFile.endsWith(".c")) {
        const id = crypto
          .createHash("sha1")
          .update(nativeFile)
          .digest("hex")
          .slice(0, 8);
        const obj = path.join(
          IRB.getTmpDir(),
          `${path.basename(nativeFile, ".c")}.${id}.native.o`,
        );

        this.run(`clang -fPIC -c "${nativeFile}" -o "${obj}"`);

        compiledNativeObjs.push(obj);
      }
    }

    const packageFlags = [...this.moduleFiles.flags];

    const linkArgs = [
      ...new Set([
        "clang",
        `"${outO}"`,
        ...moduleObjs.map((p) => `"${p}"`),
        ...stdlibObjs,
        ...compiledNativeObjs.map((p) => `"${p}"`),
        ...extraLinkObjs,
        ...runtimeObjs,
        ...packageFlags,
        ...extraFlags,
        this.optFlag,
      ]),
    ];

    if (!this.isWindows) {
      linkArgs.push("-Wno-override-module");
      linkArgs.push("-lm");
    }

    const prefix = process.env.PREFIX;

    if (!this.isWindows && prefix) {
      const rpath = this.getLibDirs(prefix).join(":");
      linkArgs.push(`-Wl,-rpath,${rpath}`);
    }

    if (process.platform === "darwin") {
      linkArgs.push("-Wl,-dead_strip_dylibs");
    } else {
      linkArgs.push("-Wl,--as-needed");
    }
    linkArgs.push("-lcurl");
    if (this.isWindows) {
      linkArgs.push(
        "-Wl,-Bstatic,-lcrypto,-Bdynamic",
        "-lws2_32",
        "-lgdi32",
        "-lcrypt32", "-lbcrypt",
      );
    } else {
      linkArgs.push("-lcrypto");
    }

    linkArgs.push("-o");
    linkArgs.push(`"${outputExe}"`);

    this.run(linkArgs.join(" "));

    if (command === "build") {
      console.log(`Build successful: ${outputExe}`);
      process.exit(0);
    }

    const userArgs =
      linkIndex !== -1 ? this.args.slice(2, linkIndex) : this.args.slice(2);

    const quotedArgs = userArgs
      .map((arg) => "'" + String(arg).replace(/'/g, "'\\''") + "'")
      .join(" ");

    const result = spawnSync(outputExe, userArgs, {
      stdio: "inherit",
    });

    if (result.error) {
      console.error(
        `error: Failed to execute program: ${result.error.message}`,
      );
      process.exit(1);
    }

    process.exit(result.status ?? 1);
  }
}
