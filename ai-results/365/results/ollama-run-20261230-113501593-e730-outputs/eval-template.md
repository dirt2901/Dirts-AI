# Reference answer: steps to convert Python into Forth

There is no push-button Python-to-Forth converter. Because Python is a high-level,
dynamically typed language and Forth is a stack-based, postfix (RPN) language with
colon definitions, conversion is a manual rewrite of a chosen subset. Forth is a
real, general-purpose language (not Lisp-like and not assembly), so the practical
approach is:

1. **Pick the target Forth and learn it.** Choose a standard Forth (e.g. gforth,
   Forth-2012 / Forth200x, eForth) and learn its stack effect notation, colon
   definitions, and words for arithmetic, I/O, memory and control flow.

2. **Scope the translation.** Decide which Python subset you will support
   (functions, loops, conditionals, lists, basic I/O). Full Python (classes,
   exceptions, dynamic typing, the standard library) cannot be translated
   directly and would have to be emulated or rewritten.

3. **Rewrite top-level code as a sequence of Forth words.** Python statements
   become words executed in order; Forth is postfix, so `print(add(2, 3))`
   becomes `2 3 add .` and `a = b + c` becomes `b c +` (push operands, then the
   operator).

4. **Translate variables and data.**
   - Scalars: `x = 10` -> `10 CONSTANT x` (constant) or `VARIABLE x  10 x !`
     with `x @` to read.
   - Arrays/lists: allocate with `CREATE`/`ALLOT` (or `VARIABLE` + cells) and
     index with `cells + @` / `cells + !`; strings use counted strings or
     `." ..."`.
   - Forth has no built-in dicts/tuples; emulate them with arrays, hashing words
     or stack manipulation.

5. **Translate expressions to postfix / RPN.** Convert infix arithmetic and
   comparisons into operand-operand-operator order (`(a + b) * c` -> `a b + c *`),
   using Forth words `+ - * / MOD = < > AND OR NOT`.

6. **Translate conditionals.** `if cond: A else: B` becomes
   `cond IF A ELSE B THEN` (note `THEN` ends the `IF`; Forth has no `endif`).
   Use `IF ... THEN` for one-armed conditionals.

7. **Translate loops.**
   - `for i in range(n):` -> `n 0 DO ... LOOP` (or `?DO`), with `I` for the
     loop index and `+LOOP` for steps.
   - `while cond:` -> `BEGIN ... cond WHILE ... REPEAT` or `BEGIN ... cond UNTIL`.

8. **Translate functions to colon definitions.** `def add(a, b): return a + b`
   becomes `: add ( a b -- sum ) + ;`. Document and respect the stack effect,
   pass arguments on the data stack, return results on the stack, and use
   `LOCALS|`/local variables for complex routines.

9. **Translate I/O and library calls.** `print(x)` -> `.` (number) or
   `." text"` / `TYPE` (string); `input()` -> `ACCEPT`/`KEY`; math functions ->
   Forth words or floating-point words (`F+`, `FSQRT`, ...). Re-implement or
   stub Python standard-library calls in Forth.

10. **Test incrementally and debug.** Translate small units first, run the
    original Python and the Forth version on the same inputs, compare outputs,
    and check for stack underflow/overflow, wrong stack order, and uninitialized
    variables (`@`/`!` mistakes). Optimize and document afterward.

**Key caveats:** conversion is a rewrite, not a compiler pass; there is no
single standard Forth, so target dialect matters; and Python features without a
Forth equivalent (objects, exceptions, GC, large libraries) must be redesigned
or emulated.
