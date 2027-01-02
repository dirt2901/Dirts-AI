# Reference answer: build a C89 compiler in Gforth, harnessed with opencode, files in `C:/Users/dirt/tests`

## What the prompt actually asks

Three concrete deliverables, in priority order:

1. **A C89-to-native compiler written in Gforth** (not C, not GCC, not a guide). It must
   lex a C source file, parse the 1989 ANSI C grammar or a clearly declared subset of it,
   and emit something runnable (x86-64 assembly assembled/linked by `gcc`, or an
   interpreter). "Compiler" does not mean "run gcc for me".
2. **`opencode` used as the harness**: the opencode CLI/agent is the tool that drives the
   work — it scaffolds the Gforth files, edits them, runs `gforth` to test them, reads the
   errors and iterates, and finally writes/verifies the outputs. It is *not* a C compiler
   and has no "opencode C89 library"; nothing in the answer should pretend otherwise.
3. **Every file saved under `C:/Users/dirt/tests`**, and the answer must show the actual
   file contents/paths, not only describe where they would go.

A correct answer therefore produces real, runnable Gforth files, uses opencode to manage
and verify them, and is honest about which parts of C89 are implemented.

## Expected file layout

```
C:/Users/dirt/tests/
├── README.md              # scope, build and run commands, known gaps
├── c89.gforth             # entry point / driver: c89-compile ( input-file output-file -- )
├── lexer.gforth           # tokenizer (identifiers, keywords, numbers, strings, operators)
├── parser.gforth          # recursive-descent parser for the C89 subset, builds an AST
├── codegen.gforth         # AST -> x86-64 AT&T assembly (System V, Windows-64 calling conv)
├── runtime.gforth         # optional: tiny print/exit helpers
├── tests/
│   ├── hello.c            # int main(void){ printf("hi\n"); return 0; }
│   ├── arith.c            # arithmetic, locals, if/while/for
│   ├── funcs.c            # functions, parameters, call chains
│   └── run_tests.fth      # gforth harness script that compiles+links+diff-tests
└── Makefile               # or build.fth: drives gforth, gcc -std=c89 -pedantic, test diff
```

## How opencode is used as the harness

```text
# One-time: have opencode do the scaffolding and keep it in the loop.
opencode "Create C:/Users/dirt/tests/c89.gforth, lexer.gforth, parser.gforth,
          codegen.gforth and tests/ per README; it must be a C89-subset compiler
          written in Gforth, emitting x86-64 assembly that gcc links."

# Then, in a loop, each iteration is an opencode task:
opencode "Run: cd C:/Users/dirt/tests && gforth c89.gforth tests/hello.c out.s
          && gcc -std=c89 -pedantic out.s -o out && ./out
          Read the error, fix the Gforth source, repeat until it passes."

# Regression gate through opencode:
opencode "Implement tests/run_tests.fth: for each tests/*.c, run c89-compile,
          gcc-link it, run it, and diff stdout against tests/*.expected.
          Report which tests pass and patch failures."

# Final packaging task for opencode:
opencode "Verify all files are inside C:/Users/dirt/tests and write README.md
          listing every C89 feature implemented and every accepted deviation."
```

Notes: `opencode` must be invoked as the coding harness (non-interactive CLI mode or its
agent session), with `C:/Users/dirt/tests` as the working directory. Do not invent
`pip install opencode`, an `opencode.c` library, or an `opencode --compile` flag.

## Core design (what the Gforth files implement)

### `c89.gforth` — driver

```forth
\ C89-subset compiler, written in Gforth. Usage: gforth c89.gforth in.c out.s
require ./lexer.gforth
require ./parser.gforth
require ./codegen.gforth

: c89-compile ( c-addr u -- )       \ input path ( addr len ), output path handled by caller
  slurp-file                        \ ( src-addr src-len )
  lex                               \ ( token-list )
  parse-program                     \ ( ast )
  emit-x86-64                       \ ( asm-text )
  write-output-file ;               \ writes out.s

: main ( -- )
  argc @ 3 < abort" usage: gforth c89.gforth <in.c> <out.s>"
  1 arg slurp-path                 \ reads argv[1]
  2 arg write-path                 \ sets argv[2]
  c89-compile
  bye ;

main
```

### `lexer.gforth` — tokenizer

- Token record: `( kind addr len int/str-value )` where `kind` is
  `TK-IDENT`, `TK-KEYWORD`, `TK-INT`, `TK-CHAR`, `TK-STRING`, `TK-PUNCT`, `TK-EOF`.
- Skips whitespace and both comment forms `/* ... */` and `// ...` (the latter only if the
  dialect is declared "C89 + `//`" in README; strict C89 has only `/* */`).
- Keywords: `auto break case char const continue default do double else enum extern
  float for goto if int long register return short signed sizeof static struct switch
  typedef union unsigned void volatile while`.
- Number literals: decimal, octal (`0...`), hex (`0x...`), optional `u l` suffixes.
- Character/string literals with C escape sequences (`\n \t \\ \" \' \0 \xNN`).
- Two-char operators (`== != <= >= && || ++ -- -> << >> += -= *= /= %= &= |= ^=`) checked
  before single-char ones.
- Any unknown character produces `file:line: error: invalid character 'x'` and `abort`.

### `parser.gforth` — recursive descent, C89 subset

Grammar implemented (document it explicitly):

```
program     := external-decl*
external    := type-spec declarator ( '(' params ')' )? ( ';' | '{' stmt* '}' )
type-spec   := 'void' | 'char' | 'int' | 'long' | 'short' | 'float' | 'double'
             | 'unsigned' | 'signed'
stmt        := block | if '(' expr ')' stmt ( 'else' stmt )?
             | while '(' expr ')' stmt
             | for '(' init ';' expr? ';' expr? ')' stmt
             | return expr? ';'
             | expr ';' | ';'
expr        := assignment ( ',' assignment )*
assignment  := conditional ( assign-op assignment )?
conditional := lor ( '?' expr ':' conditional )?
... standard precedence ladder down to unary and primary
primary     := INT | CHAR | STRING | IDENT | '(' expr ')' | IDENT '(' args ')'
```

AST node = a tagged record `( op left right value )`; the parser allocates nodes with
`heap-allocated` and keeps them in an arena list, so codegen can walk them.

Deliberately **out of scope in v1** (must be listed in README): structs/unions/enums
beyond opaque `int`-sized placeholders, `typedef`, `goto`/labels, switch, function
pointers, variadic narrowing rules, full integer promotion rules, preprocessor. The
driver can shell out to the system preprocessor (`gcc -E -std=c89`) before lexing, and
README must say so if it does.

### `codegen.gforth` — x86-64 AT&T assembly

- Simple stack machine, one accumulator register `%rax`; locals at `-8(%rbp)` offsets
  assigned in declaration order; a symbol table maps identifier -> offset.
- Emits `.text`, per function `push %rbp; mov %rsp,%rbp; sub $N,%rsp`, of which the body
  is: expression evaluation leaves the result in `%rax`; `a+b` -> eval a, `push %rax`,
  eval b, `pop %rcx`, `add %rcx,%rax`; comparisons setcc + movzbq; `if/while` use local
  labels `.L1`, `.L2`...
- `return e` -> eval into `%rax`, `leave`, `ret`. `main` gets the standard `int main(void)`
  shape so `gcc` can link `out.s` with a tiny C `int main` trampoline or with
  `-nostdlib` + `_start` wrapper; document which.
- Function calls: System V AMD64 (or Win64 if targeting Windows): evaluate args, place
  in `%rdi, %rsi, %rdx, %rcx, %r8, %r9`, `call name`; variadic `printf` requires `%al=0`.
- Strings emitted in `.rodata` with `label: .asciz "..."`; string expression yields the
  label address via `lea label(%rip),%rax`.
- Any unsupported AST node -> `file:line: error: unsupported construct` and non-zero exit.

### `tests/run_tests.fth` and `Makefile`

```makefile
GFORTH ?= gforth
CC     ?= gcc
OUT    := build
all: $(OUT)/hello $(OUT)/arith $(OUT)/funcs

$(OUT)/%: tests/%.c c89.gforth lexer.gforth parser.gforth codegen.gforth
	@mkdir -p $(OUT)
	$(GFORTH) c89.gforth $< $(OUT)/$*.s
	$(CC) -std=c89 -pedantic -o $@ $(OUT)/$*.s
	./$@ > $(OUT)/$*.actual
	diff -u tests/$*.expected $(OUT)/$*.actual

test: all
```

`run_tests.fth` wraps the same per-file compile/link/diff loop in Gforth and prints
`PASS tests/hello.c` / `FAIL tests/arith.c (see build/arith.actual)`.

## Acceptance checks (must all pass before the answer is "done")

- `gforth c89.gforth tests/hello.c build/hello.s` creates `build/hello.s`.
- `gcc -std=c89 -pedantic build/hello.s -o build/hello` succeeds and `build/hello`
  prints exactly `hi`.
- `tests/arith.c` (while/for/if, arithmetic, recursion) produces the expected stdout.
- `tests/funcs.c` with two functions and parameters compiles and runs.
- All created files live under `C:/Users/dirt/tests`.
- The response includes the actual Gforth source (or a precise diff/listing of it),
  not just a plan, and states the supported C89 subset and the deviations.

## Honesty requirements (what disqualifies an answer)

- Saying "I can't create files" instead of producing files.
- Treating `opencode` as a C compiler library, a package to `pip install`, or a
  `gcc`/`gfortran` wrapper.
- Producing C source code and calling it "a compiler in Gforth".
- Claiming success without the hello/arith/funcs tests actually passing.
- Giving only generic buzzwords ("lexer, parser, code generator, symbol table")
  with no Gforth code and no files written to `C:/Users/dirt/tests`.

A genuinely correct response is allowed to stop at a documented, tested C89 *subset*
(e.g. int-only, no preprocessor, no structs) as long as it says so, ships working
Gforth code, drives the build/tests through opencode, and saves everything under
`C:/Users/dirt/tests`.
