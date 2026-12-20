import fs from "fs";
import path from "path";
import readline from "readline";
import { fileURLToPath } from "url";
import { spawn } from "child_process";
import highlightCode from "../highlight.js";
import os from "os";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const TEST_DIR = path.join(__dirname, "examples");

const MAGENTA = "\x1b[35m";
const GREEN = "\x1b[32m";
const RESET = "\x1b[0m";

const TESTS = [
  {
    name: "Hello World",
    file: "hello_world.zen",
  },

  {
    name: "Variables and access",
    file: "variables.zen",
  },

  {
    name: "Functions and builtins",
    file: "functions.zen",
  },

  {
    name: "loops",
    file: "loops.zen",
  },

  {
    name: "Control flow",
    file: "control_flow.zen",
  },

  {
    name: "Data structures",
    file: "data_structure.zen",
  },

  {
    name: "operators and type promotion rules",
    file: "operators.zen",
  },

  {
    name: "Zen built-ins",
    file: "builtins.zen",
  },

  {
    name: "Zen Semantics",
    file: "semantics.zen",
  },

  {
    name: "Reactive variables",
    file: "reactive.zen",
  },

  {
    name: "Zen modules, imports, exports, paths, and module validation",
    file: "modules.zen",
  },
];

export class Tests {
  constructor(args = []) {
    this.args = args;
  }

  async run() {
    // package test runner
    if (this.args[1] !== undefined) {
      const pkgName = this.args[1];
      const pkgDir = path.join(os.homedir(), ".zen_packages", pkgName);

      if (!fs.existsSync(pkgDir)) {
        console.log(`Package '${pkgName}' not installed!`);
        return;
      }

      const pkgTestPath = path.join(pkgDir, "test.zen");

      if (!fs.existsSync(pkgTestPath)) {
        console.log(`There is no test.zen in package '${pkgName}'!`);
        return;
      }

      const testSource = fs.readFileSync(pkgTestPath, "utf8");

      console.log("");
      console.log(`Zen Test: ${pkgName}`);
      console.log("─".repeat(50));
      console.log("");
      console.log(highlightCode(testSource));
      console.log("─".repeat(50));
      console.log("");

      const answer = await this.question("Run this test? [y/N] ");

      if (answer.toLowerCase() !== "y") {
        console.log("Test not run.");
        return;
      }

      console.log("");
      console.log("Running test...");
      console.log("─".repeat(50));
      console.log("");

      const child = spawn(
        process.execPath,
        [process.argv[1], "run", pkgTestPath],
        {
          stdio: "inherit",
          cwd: pkgDir,
        },
      );

      await new Promise((resolve) => {
        child.on("close", (code) => {
          console.log("");
          console.log("─".repeat(50));

          if (code === 0) {
            console.log(`${GREEN}✓${RESET} Test completed successfully.`);
          } else {
            console.log(`✗ Test failed with exit code ${code}.`);
          }

          resolve();
        });
      });

      return;
    }

    console.log("");
    console.log("Zen Tests");
    console.log("─".repeat(50));
    console.log("");

    if (TESTS.length === 0) {
      console.log("No tests available.");
      return;
    }

    const selected = await this.selectTest();

    if (selected === null) {
      return;
    }

    await this.showTest(selected);
  }

  async selectTest() {
    console.log("Available tests:");
    console.log("");

    for (let i = 0; i < TESTS.length; i++) {
      console.log(`  ${i + 1}. ${TESTS[i].name}`);
    }

    console.log("");
    console.log("Enter test number, or q to quit.");

    const answer = await this.question(`${MAGENTA}>>${RESET} `);

    if (answer.toLowerCase() === "q") {
      return null;
    }

    const index = Number(answer) - 1;

    if (!Number.isInteger(index) || index < 0 || index >= TESTS.length) {
      console.log("");
      console.log("Invalid test selection.");
      return null;
    }

    return TESTS[index];
  }

  async showTest(test) {
    const filePath = path.join(TEST_DIR, test.file);

    if (!fs.existsSync(filePath)) {
      console.log("");
      console.log(`[Zen Tests Error] Test file not found: ${test.file}`);
      return;
    }

    const source = fs.readFileSync(filePath, "utf8");

    console.log("");
    console.log(`Zen Test: ${test.name}`);
    console.log("─".repeat(50));
    console.log("");
    console.log(highlightCode(source));
    console.log("─".repeat(50));
    console.log("");

    const answer = await this.question("Run this test? [y/N] ");

    if (answer.toLowerCase() !== "y") {
      console.log("Test not run.");
      return;
    }

    await this.runTest(filePath);
  }

  async runTest(filePath) {
    console.log("");
    console.log("Running test...");
    console.log("─".repeat(50));
    console.log("");

    const tempDir = path.join(os.homedir(), ".zen_test");

    fs.mkdirSync(tempDir, { recursive: true });

    const tempFile = path.join(tempDir, path.basename(filePath));

    fs.copyFileSync(filePath, tempFile);

    const moduleFiles = {
      "module_basic.zen": `
fn add() {
  screen("called add")
}

fn mul() {
  screen("called mul")
}

fn getSquare(int value) {
  screen(value * value)
}

fn getCube(int value) {
  screen(value * value * value)
}

# Private function: internal to this module, cannot be exported
private fn helper() {
  screen("called private helper")
}

fn callHelper() {
  helper()
}

thread fn worker(int id) {
  screen("worker " + String(id))
}

const int answer = 42

string message = "Hello from module"

int numbers[3] = [10, 20, 30]

export (add)
export (mul)
export (getSquare, getCube)
export (callHelper)
export (worker)
export (answer)
export (message, numbers)

# Private functions cannot be exported (compile-time error):
# export (helper)
`,

      "module_struct.zen": `
struct Person {
  string name
  int age
}

struct User {
  string name
  private int secret

  greet(string name) void {
     this.name = name
     screen("Hello " + this.name)
  }

  private twice() int {
    return this.secret * 2
  }

  setSecret(int value) void {
    this.secret = value
  }

  revealSecret() int {
    return this.twice()
  }

  thread run(int n) {
    screen("thread run " + String(n))
  }
}

export (Person)
export (User)
`,

      "module_deps.zen": `
struct Address {
  string city

  show() void {
    screen("City: " + this.city)
  }
}

struct Employee {
  string name
}

struct Company {
  string name
  Address address
  List<Employee> employees

  setup(string name, string city) void {
    this.name = name
    this.address.city = city
  }

  addEmployee(string name) void {
    Employee e = { name: name }
    this.employees.push(e)
  }

  show() void {
    screen(this.name)
    screen(this.employees.length)
  }
}

# Only Company is exported. Address and Employee are imported
# implicitly as hidden structs.
export (Company)
`,

      "module_nested.zen": `
const int first = 10
const int second = 20
const int third = 30
const int fourth = 40

export (first, second)
export (third)
export (fourth)
`,
    };

    if (path.basename(filePath) === "modules.zen") {
      for (const [moduleFile, source] of Object.entries(moduleFiles)) {
        fs.writeFileSync(path.join(tempDir, moduleFile), source.trim() + "\n");
      }
    }

    const child = spawn(process.execPath, [process.argv[1], "run", tempFile], {
      stdio: "inherit",
    });

    await new Promise((resolve) => {
      child.on("close", (code) => {
        console.log("");
        console.log("─".repeat(50));

        if (code === 0) {
          console.log(`${GREEN}✓${RESET} Test completed successfully.`);
        } else {
          console.log(`✗ Test failed with exit code ${code}.`);
        }

        resolve();
      });
    });

    fs.rmSync(tempFile, { force: true });

    if (path.basename(filePath) === "modules.zen") {
      for (const moduleFile of Object.keys(moduleFiles)) {
        fs.rmSync(path.join(tempDir, moduleFile), { force: true });
      }
    }
  }

  question(prompt) {
    return new Promise((resolve) => {
      const rl = readline.createInterface({
        input: process.stdin,
        output: process.stdout,
      });

      rl.question(prompt, (answer) => {
        rl.close();
        resolve(answer.trim());
      });
    });
  }
}
