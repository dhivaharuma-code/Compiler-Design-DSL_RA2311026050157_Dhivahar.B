# MathScript DSL Compiler

**End-to-End Compiler: Custom DSL → LLVM IR → Native Executable**

> Compiler Design Assignment | BTECH CSE AIML

---

## Project Description

MathScript is a custom Domain-Specific Language (DSL) compiled with a full pipeline:
**Lexer (Flex) → Parser (Bison) → AST (C) → Semantic Analysis → LLVM IR → Native Binary**

The DSL supports integer variables, arithmetic (`+`, `-`, `*`), `print`, and `if > then` conditionals.

---

## Tools Used

| Tool | Version | Role |
|------|---------|------|
| Flex | 2.6+ | Lexical analysis — tokenizes DSL source |
| Bison | 3.8+ | LALR(1) parser — validates grammar |
| C / GCC | any | AST, semantics, codegen, linking |
| LLVM / llc | 14+ | Compiles `.ll` IR → assembly |
| Git / GitHub | — | Version control & hosting |

---

## Folder Structure

```
Compiler-Design-DSL/
├── src/
│   ├── lexer.l         # Flex lexer rules
│   ├── parser.y        # Bison LALR(1) grammar
│   ├── ast.h / ast.c   # AST node types and constructors
│   ├── semantic.h/.c   # Symbol table + scope checking
│   ├── codegen.h/.c    # LLVM IR emitter
│   └── main.c          # Entry point
├── test/
│   ├── input1.dsl      # Basic arithmetic test
│   ├── input2.dsl      # Operators + if-then test
│   └── input3_error.dsl# Undeclared variable error test
├── output/
│   ├── output.ll       # Generated LLVM IR
│   ├── output.s        # Assembly (after llc)
│   └── program         # Native executable
├── docs/
│   └── report.pdf      # Architecture + module report
├── Makefile
└── README.md
```

---

## DSL Language Specification

```
let x = 10          # variable declaration
let z = x + y       # arithmetic: +, -, *
print z             # print to stdout
if x > 5 then       # conditional block
    print x
end
```

---

## Steps to Run

```bash
# 1. Install dependencies (Ubuntu/Debian)
sudo apt install flex bison gcc llvm

# 2. Build the compiler
make

# 3. Run test 1 (basic arithmetic)
make run1

# 4. Run test 2 (all operators + if)
make run2

# 5. Run test 3 (error detection)
make run3

# Or manually:
./compiler test/input1.dsl
llc output/output.ll -o output/output.s
gcc output/output.s -o output/program
./output/program
```

---

## Sample Input / Output

**Input (`test/input1.dsl`)**
```
let x = 10
let y = 5
let z = x + y
print x
print y
print z
```

**Compiler output**
```
=== MathScript DSL Compiler ===
Parsing...
Semantic: Variable 'x' declared.
Semantic: Variable 'y' declared.
Semantic: Variable 'z' declared.
Parsing complete.
Generating LLVM IR → output/output.ll
Done!
```

**Program output**
```
10
5
15
```

---

## Team Details

| Field | Details |
|-------|---------|
| Name | [Your Name] |
| Reg No | [Your Reg No] |
| Class | BTECH CSE AIML |
| Subject | Compiler Design |
