# Memory and Ownership

**Zen Programming Language: v4 Specification**

| | |
|---|---|
| Status | Final draft |
| Target version | 4.0.0 |
| Baseline | 3.1.1 |
| Memory model | Automatic Reference Counting (ARC) |

---

## Table of contents

1. [Introduction](#1-introduction)
2. [Terminology](#2-terminology)
3. [Type categories](#3-type-categories)
4. [Reference counting model](#4-reference-counting-model)
5. [Strings](#5-strings)
6. [Assignment](#6-assignment)
7. [Temporaries](#7-temporaries)
8. [Scope and lifetime](#8-scope-and-lifetime)
9. [Functions](#9-functions)
10. [User structs](#10-user-structs)
11. [Collections](#11-collections)
12. [Built-in structs](#12-built-in-structs)
13. [No explicit free](#13-no-explicit-free)
14. [Native code contract](#14-native-code-contract)
15. [Threads](#15-threads)
16. [Reference cycles](#16-reference-cycles)
17. [Runtime requirements](#17-runtime-requirements)
18. [Compiler responsibilities](#18-compiler-responsibilities)
19. [Testing requirements](#19-testing-requirements)
20. [Migration from v3](#20-migration-from-v3)
21. [Design principles](#21-design-principles)
22. [Implementation status](#22-implementation-status)

---

## 1. Introduction

Zen v4 manages the lifetime of heap-allocated objects with **Automatic Reference Counting (ARC)**.

There are exactly three kinds of heap object in Zen:

- `string`
- `List<T>`
- Built-in structs such as `Map` and `Json`

The compiler inserts the reference-counting operations. The runtime keeps the counts and destroys objects when the last reference goes away. Programs never release memory by hand.

### Goals

- Automatic memory management with no `free()`.
- Deterministic destruction: an object is destroyed at the moment its last reference is released.
- No double free and no use after free in correct programs, by construction.
- Clear, uniform rules for strings, lists, built-ins, and user structs.
- A small runtime and a simple language.

### Non-goals

- Cycle collection (see [section 16](#16-reference-cycles)).
- Thread-safe mutation of object contents (see [section 15](#15-threads)).

---

## 2. Terminology

| Term | Meaning |
|---|---|
| **Heap object** | A `string`, `List`, or built-in struct allocation that carries a reference count. |
| **Strong reference** | A reference that keeps its object alive. Every reference in Zen is strong. |
| **Storage location** | A place that holds a reference: a variable, a struct field, a list element, or a map or JSON entry. |
| **Owning** | A storage location owns exactly one strong reference to the object it holds. |
| **Temporary** | A heap object produced by an expression and not yet stored anywhere. It carries one strong reference (`+1`) that belongs to the expression. |
| **Retain** | Increment an object's count. |
| **Release** | Decrement an object's count and destroy the object at zero. |
| **Borrowed** | Used for a bounded time without taking a strong reference of its own. |

---

## 3. Type categories

### 3.1 Value types

Primitives are stored and copied by value and never use reference counting.

`int`, `long`, `double`, `bool`, `byte`

```zen
int a = 10
int b = a

b = 20

print(a) // 10
print(b) // 20
```

### 3.2 Reference types

`string`, `List<T>`, and built-in structs such as `Map` and `Json` have reference semantics. Assigning one to another variable creates a second reference to the **same object**. Nothing is deep-copied.

```zen
List<string> first
first.push("Zen")

List<string> second = first
second.push("Language")

print(first)  // ["Zen", "Language"]
print(second) // ["Zen", "Language"]
```

### 3.3 User structs

User-defined structs have **value semantics**. Copying a struct copies its fields. Fields that hold heap objects are copied as references (the objects are shared and retained, not deep-copied). See [section 10](#10-user-structs).

---

## 4. Reference counting model

### 4.1 Allocation

A newly created heap object has a reference count of `1`. That reference belongs to the expression that created it (a temporary, see [section 7](#7-temporaries)).

```zen
List<string> names
```

```text
names ──> List   (count 1)
```

### 4.2 Retain

Storing an existing object into another storage location retains it.

```zen
List<string> first
List<string> second = first
```

```text
first  ──┐
         ├──> List   (count 2)
second ──┘
```

### 4.3 Release

When a storage location stops holding an object (it is reassigned, removed, or its lifetime ends), the object is released. At zero the runtime:

1. runs the object's destroy behavior, which releases every reference the object itself owns;
2. frees the allocation.

Destruction is recursive: destroying a `List<List<string>>` releases each inner list, which may in turn be destroyed.

### 4.4 Guarantees

1. An object is destroyed only when its last strong reference is released.
2. Releasing one reference never invalidates the other references.
3. Every owning storage location releases its reference exactly once.

---

## 5. Strings

Strings are **always heap objects** and are **immutable**.

- Every string value has a reference count, including the result of a literal.
- There are no special static or immortal strings. A single representation is the single source of truth.
- Because strings are immutable, sharing them is always safe. Any operation that appears to change a string (concatenation, slicing, case conversion, replace, and so on) produces a **new** string.

```zen
string a = "hello"
string b = a          // same object, count 2
string c = a + " zen" // new object, count 1; a is untouched
```

A string literal evaluates to a heap string, which is a temporary like any other. An implementation may allocate a literal once and hand out retained references to it, since strings are immutable. This is an optimization and must not change any rule in this document.

---

## 6. Assignment

### 6.1 Storing into a storage location

When a reference is stored into a storage location, the compiler:

1. takes a strong reference to the new object (retain, unless the value is a temporary whose reference is moved in);
2. stores it;
3. releases the object previously held by the location.

The order matters. Retaining the new value **before** releasing the old one makes self-assignment safe.

```zen
second = first
```

```text
retain(first)
old = second
second = first
release(old)
```

### 6.2 Moves

A temporary already carries a `+1` reference. Storing it into a location **moves** that reference in, with no extra retain.

```zen
string s = a + "x" // concat result (+1) is moved into s
```

The compiler may remove any retain and release pair that cancels out, provided the rules in this document still hold.

### 6.3 Reading a reference

Reading a variable, field, or element into another location is a store and follows [section 6.1](#61-storing-into-a-storage-location).

---

## 7. Temporaries

An expression that produces a heap object and does not store it leaves a temporary holding one strong reference. The compiler releases every temporary **at the end of the full statement** that created it.

```zen
print(a + b)         // the concat result is released after print returns
names.push(a + "x")  // push retains it; the temporary is then released
```

If a temporary is stored, its reference is moved into the new location (see [section 6.2](#62-moves)) and it is not released separately. A temporary is never released twice and never leaked.

Intermediate temporaries inside a longer expression are released as soon as they are no longer needed, and no later than the end of the statement.

```zen
string s = a + b + c
// a + b  -> temporary 1
// t1 + c -> temporary 2, moved into s
// temporary 1 is released at the end of the statement
```

---

## 8. Scope and lifetime

A local variable owns one reference. It releases that reference when its lifetime ends.

### 8.1 Blocks

```zen
fn test() void {
    List<string> first

    {
        List<string> second = first
    } // second releases its reference here

    print(first) // still valid
}
```

### 8.2 Every exit path

The compiler releases all live locals on every path out of a scope:

- normal fall-through,
- `return` (including early returns),
- `break` and `continue` out of loops.

```zen
fn process(bool stop) void {
    List<string> names

    if (stop) {
        return // names is released here
    }

    print(names)
} // and here
```

### 8.3 Loops

A variable declared inside a loop body is created and released once per iteration.

### 8.4 Panics

A panic terminates the process. No cleanup is required on that path.

---

## 9. Functions

### 9.1 Arguments are borrowed

Passing a reference-type value to a function does **not** retain it. The caller keeps its reference for the duration of the call, so the object is guaranteed alive while the callee runs. No copy is made.

```zen
fn process(List<string> names) void {
    print(names)
}

List<string> values
process(values)
```

If the callee **stores** the value (into a variable that outlives the call, a field, a list, and so on), the store retains it as described in [section 6.1](#61-storing-into-a-storage-location). Storing is the only point where an argument gains a reference of its own.

### 9.2 Returns transfer ownership

A returned reference-type value is a temporary in the caller (`+1`).

- Returning a **local variable** moves its reference out. The local does not release it.
- Returning a **field, element, or parameter** retains it, because the function does not own that reference.

```zen
fn create() List<string> {
    List<string> names
    names.push("Zen")
    return names // moved out; the caller receives count 1
}
```

### 9.3 Nested calls

Arguments that are themselves calls produce temporaries, which are released at the end of the statement (section 7).

---

## 10. User structs

User structs are **value types**. A struct variable owns its fields.

### 10.1 Copy

Copying a struct (assignment, passing to a function that stores it, returning it) copies each field:

- value fields are copied by value;
- reference fields (`string`, `List`, built-ins) are **retained and shared**, not deep-copied.

```zen
struct User {
    string name
    List<string> tags
}

User a
a.name = "Zen"
a.tags.push("lang")

User b = a             // copies fields; a.tags and b.tags are the same List
b.name = "Other"       // rebinds b.name only; a.name is still "Zen"
b.tags.push("fast")    // visible through a.tags as well
```

### 10.1.1 Storing a struct in a collection

Storing a struct into a collection (`push`, `insert`, `set`, `list[i] = value`) copies the struct into the element slot and **retains every reference field**, exactly like any other struct copy. If the source is a temporary, its references are moved in and no retain is emitted.

`set` and `list[i] = value` retain the new fields first, then release the reference fields of the element being replaced, then overwrite the slot. The order makes `list[i] = list[i]` safe.

### 10.2 Destruction

When a struct variable's lifetime ends, each reference field is released. The compiler generates this automatically. Packages do not write destructors for plain data.

### 10.3 Nested structs

A struct field of struct type is part of its parent and follows the same rules recursively.

---

## 11. Collections

A collection **owns one strong reference to each element it holds**. This is true for every element type: strings, lists, maps, JSON values, and structs containing heap fields.

| Operation | Effect on counts |
|---|---|
| `push`, `insert`, `set`, `put` | retain the new element; `set` and `put` also release the replaced element |
| `pop`, `remove`, `delete` | the element's reference moves out to the caller as a temporary |
| `clear` | release every element; the collection itself stays alive |
| destruction of the collection | release every element, recursively |

```zen
List<List<string>> groups

List<string> row
row.push("a")

groups.push(row) // row is now referenced by the variable and by groups (count 2)
```

### 11.0 Struct elements

For `List<Struct>`, the element's owned references are the struct's reference fields.

- `push`, `insert`, `set`, `list[i] = value`: retain the fields of the stored copy (section 10.1.1).
- `pop`, `remove`: the fields' references move out to the caller as a temporary. A moved-out struct must not be retained again by its destination.
- `clear`, `remove` and destruction of the list: release the fields of each removed element.

The compiler generates one destroy function per struct that has reference fields (`_zen_destroy_<Struct>`) and attaches it to every list whose element type is that struct, at the point the list is created. The list runtime calls it once per element.

### 11.1 Aliasing

An element can be referenced from several places at once. It stays alive until every reference is released.

### 11.2 Maps and JSON

Keys and values are both owned by the container. Replacing a value releases the old one. Removing an entry releases (or moves out) its value and releases its key.

---

## 12. Built-in structs

Built-in structs such as `Map` and `Json` use reference semantics and the same count as every other heap object.

```zen
Map first
Map second = first // same Map, count 2
```

Each built-in type defines a **destroy function** in the runtime. It releases every reference the object owns (map keys and values, JSON children, and so on) and frees any internal buffers. Built-ins that hold native resources, such as a connection or handle, close them in the destroy function.

---

## 13. No explicit free

`free()` does not exist in Zen v4. It is removed from the language, the standard library, and package code.

- Ordinary lifetimes are fully automatic.
- Native resources (files, sockets, database connections) are released when the object that owns them is destroyed. A package that needs an earlier, deterministic close may offer an ordinary method such as `close()`. That is a library method and has nothing to do with memory.
- The v3 ownership analysis that tracked `free()` is removed along with `free()`.

---

## 14. Native code contract

Runtime and binding code in C (`listRuntime.c`, `curlRuntime.c`, and every other native module) follows the same rules as compiled Zen code.

1. **Arguments are borrowed.** A native function does not release arguments it receives.
2. **Natives that store a Zen value retain it.** If a native keeps a reference beyond the call (in a handle, a callback table, a queue, and so on), it calls `zen_retain` and later `zen_release`.
3. **Return values are `+1`.** A native that returns a string, list, or built-in returns a new strong reference. The compiler treats it as a temporary.
4. **Destroy functions release owned references.** Every native type registers a destroy function that releases every Zen value it holds.
5. **Never free a heap object directly.** Native code uses `zen_release` and never calls `free` on a Zen object.

---

## 15. Threads

Reference counts are **atomic**. Retain and release are safe to call concurrently from different threads on the same object.

- Arguments passed to a `thread fn` are retained for the lifetime of the thread and released when it finishes. The objects stay alive as long as the thread can use them.
- Atomic counts protect **lifetime only**. They do not make an object's contents thread-safe. Two threads mutating the same `List` or `Map` at the same time is a data race that the program must prevent (for example with a lock).

---

## 16. Reference cycles

A **reference cycle** is a group of objects that hold references to each other, directly or through a chain. Their counts never reach zero, so they are never destroyed.

```zen
Json a
Json b

a.set("peer", b) // a holds b
b.set("peer", a) // b holds a: a cycle

// When the variables a and b go out of scope, each object is still held
// by the other, so neither count reaches zero.
```

(The `set` call is illustrative.)

Zen v4 policy:

- Cycles are **unsupported**. Objects in a cycle are never reclaimed, which is a leak and nothing worse.
- Programs built from strings, lists, maps, and JSON documents do not form cycles in practice. Cycles require a container to be stored inside itself or inside something it contains.
- Weak references may be added in a later version as the way to break cycles. They are out of scope for v4

---

## 17. Runtime requirements

### 17.1 Operations

```c
void *zen_alloc(size_t size, uint32_t type); // new object, count = 1
void  zen_retain(void *object);              // count++
void  zen_release(void *object);             // count--; destroy at 0
```

### 17.2 Header

Every heap object has a header immediately before its payload. The layout below is illustrative; the actual layout is an implementation detail shared by the compiler and runtime.

```c
typedef struct ZenHeader {
    atomic_uint_fast32_t ref_count;
    uint32_t             type;      // selects the destroy function
} ZenHeader;
```

### 17.3 zen_retain

- Increments the count atomically.
- Operates only on a live object.

### 17.4 zen_release

- Decrements the count atomically.
- When the count reaches zero, calls the object's destroy function (which releases everything the object owns), then frees the allocation.
- Must never let the count underflow. Debug builds check this and panic on a release of an object whose count is already zero.

### 17.5 Destroy functions

Every heap type (`string`, `List`, each built-in) provides one destroy function.

- `string`: frees its buffer.
- `List`: releases each element, then frees its buffer.
- `List<Struct>`: calls the struct's generated destroy function on each element (releasing its reference fields), then frees its buffer.
- `Map`, `Json`, and other built-ins: release owned keys, values, and children, then free their buffers.

### 17.6 Debug and instrumentation

Debug builds should provide:

- underflow and double-release detection;
- a live-allocation counter, so tests can assert that every allocation was released;
- a leak report at exit that lists any allocations still alive.

### 17.7 Allocation cache

A runtime may keep a per-thread cache of freed small blocks (currently up to 64 bytes) and reuse them. This is an optimization only and must not change any rule in this document.

A cache hides use after free, because a freed block is reused immediately instead of being returned to the system allocator. Builds made with a memory sanitizer (for example AddressSanitizer) must bypass the cache so that every freed block reaches `free`.

---

## 18. Compiler responsibilities

The compiler inserts every reference-counting operation. It must handle:

- allocation and temporaries;
- assignment and reassignment;
- moves and elision of cancelling retain and release pairs;
- function arguments and return values;
- scope exit on every path (fall-through, `return`, `break`, `continue`);
- loops and conditional branches;
- collection insertion, replacement, and removal;
- struct copy and struct destruction;
- thread arguments;
- calls into native code, following [section 14](#14-native-code-contract).

### Correctness requirements

1. Every owning storage location releases its reference exactly once.
2. No live reference is released early.
3. No object is destroyed while a strong reference to it exists.
4. No retain or release is applied to an invalid object.
5. Every temporary is released, or moved into a location, exactly once.
6. Optimizations preserve all of the above.

---

## 19. Testing requirements

The memory system must be tested before the v4 release. Each milestone has its own tests, written before the implementation.

### 19.1 Leak tests

Allocate and drop objects in a loop and verify that process memory stays flat.

```zen
// warm up, then measure
long before = os.processMemory()

int i = 0
while (i < 100000) {
    string s = "hello" + "x"
    i = i + 1
}

long after = os.processMemory()
// after - before must stay small and must not grow with the loop count
```

Run each test at several loop sizes. Growth that scales with the count is a leak. Keep a control test that deliberately retains objects and confirm it does grow, to prove the test can detect leaks.

### 19.2 Coverage

**Counting**
- allocation, single reference, multiple references;
- assignment, reassignment, self-assignment;
- final release.

**Scope**
- locals, nested scopes, loops;
- early `return`, `break`, `continue`;
- conditional branches.

**Functions**
- borrowed arguments;
- stored arguments;
- returned locals, fields, elements, and parameters;
- nested calls;
- temporaries in long expressions.

**Collections**
- `List<string>`, `List<List<string>>`, `List<Map>`, `List<Json>`;
- insert, replace, remove, clear;
- nested destruction.

**Built-ins**
- `Map`, `Json`, and any other built-in, including ones that hold other heap objects or native handles.

**User structs**
- copy semantics and shared heap fields;
- destruction;
- nested structs.

**Threads**
- arguments retained until the thread ends;
- concurrent retain and release on a shared object.

**Natives**
- each native module follows the contract in [section 14](#14-native-code-contract).

**Safety**
- underflow and double-release detection (debug build);
- cyclic references leak and nothing worse.

### 19.3 Test methods

- **Differential tests.** Run the same program under a trusted reference and the new build and compare output. Allocate and free short strings (churn) between creating an object and using it, so a dangling reference is overwritten and shows up as wrong output.
- **Leak growth tests.** Run the operation in a loop at two sizes and compare the memory growth reported by `os.processMemory()`. Growth that scales with the loop count is a leak. Page-sized noise (multiples of 4096 bytes) that does not scale is not.
- **Sanitizer runs** (section 17.7) for use after free and double free.
- **Regression tests for every ownership path:** struct push, `list[i] = struct`, struct `pop`, struct assignment, returning a struct field or list element, list aliasing, and handle aliasing.

---

## 20. Migration from v3

Zen 3.1.1 is the stable baseline. v4 is a major release with these source-level changes:

1. **`free()` is removed.** Delete every call. Hand-written `free()` methods on structs are no longer needed.
2. **The v3 ownership and free-tracking errors no longer exist.** Code that existed only to satisfy them can be simplified.
3. **Struct semantics are unchanged in spirit:** structs are values, and heap fields are shared on copy.
4. **Natives must be updated** to the contract in [section 14](#14-native-code-contract).
5. **Cycles leak** instead of being a compile-time concern.

The migration guide shipped with v4 should show each of these with before and after examples.

---

## 21. Design principles

1. **Automatic by default.** Developers do not manage object lifetimes.
2. **One representation.** Every string is a heap string. There are no special cases.
3. **Uniform ownership.** Variables, fields, and collection elements each own one strong reference.
4. **Predictable cleanup.** An object is destroyed exactly when its last reference is released.
5. **Compiler responsibility.** The compiler generates every retain and release.
6. **Runtime simplicity.** A small header, three operations, and one destroy function per type.
7. **Safety.** No early destruction, no double release, no invalid access.

**Developers manage their data. Zen manages its memory.**

---

## 22. Implementation status

This section tracks the compiler and runtime against this specification. It is expected to shrink as items are closed.

### Verified

Checked with differential tests (with allocation churn) and, where noted, leak growth tests:

- struct pushed into a list from a variable and from JSON fields;
- `List<Struct>` returned from a method;
- `list[i] = struct` (leak checked);
- struct `pop`, including a discarded result (leak checked);
- struct assignment, and struct return of a local or a list element;
- list aliasing and JSON handle aliasing;
- `break` and `continue` out of nested loops with struct and string locals (leak checked);
- `flat` on `List<List<Struct>>` (output checked, see below).

### Open items

- `flat`, slice and list copy of struct lists copy element bytes without retaining fields (violates section 11). The `flat` output test passes, but it does not prove the references are owned. A fix is designed (a generated per-struct retain function attached to each list next to the destroy function) and is not yet applied.
- A discarded `pop()` of a nested list probably leaks the popped list. A discarded struct `pop()` is handled.
- Retain of arguments passed to a `thread fn` (section 15) is not yet tested.
- The compiler emits `_zen_string_free` for temporary key strings. Confirm it follows section 14.5 or replace it with `zen_release`.
- Reference cycles are unsupported by design (section 16) and are not tested for.

---

*Zen Programming Language: Memory and Ownership Specification, v4.0.0-beta*
