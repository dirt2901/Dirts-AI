# Reference answer: steps to convert Python into Forth

There is no general push-button Python-to-Forth converter, so the practical route is a manual rewrite (or writing a small compiler). A good answer lays out these steps:

1. **Choose and install a Forth system** (e.g. gforth, SwiftForth, a Forth-83/ANS Forth). Learn the two-stack model (data stack and return stack), postfix (RPN) evaluation, and the `: name ... ;` colon-definition form.
2. **Understand the Python program** and plan the mapping of its data:
   - ints/floats -> cells on the stack or `VARIABLE`/`VALUE`/`CONSTANT`
   - strings -> `( address length )` pairs created with `S" ..."`
   - lists/tuples -> arrays in dictionary memory (`CREATE ... ALLOT`, `CELLS` indexing)
   - dicts/objects -> parallel arrays, lookup tables, or conventions over allocated structures
   - booleans -> flags (`0` = false, non-zero = true)
3. **Translate expressions to postfix**, respecting stack order, e.g. Python `a + b` becomes `a b +` and `x = a + b * 2` becomes `a b 2 * + to x`. Document each word's stack effect with comments like `( a b -- c )`.
4. **Translate control flow**:
   - `if / elif / else` -> condition `IF ... ELSE ... THEN`
   - `while` -> `BEGIN ... WHILE ... REPEAT` (or `BEGIN ... UNTIL`)
   - `for i in range(...)` -> `DO ... LOOP` / `?DO ... LOOP` (or `+LOOP` for steps)
   - `for x in list` -> indexed loop over the array
5. **Translate functions** to colon definitions, e.g. `def add(a, b): return a + b` -> `: add ( a b -- sum ) + ;`. Arguments are passed on the stack, results are left on the stack; use locals (`{ a b }` in gforth) if stack juggling gets deep, and `RECURSE` for recursion.
6. **Translate I/O and library calls**: `print(n)` -> `.`; `print("...")` -> `." ..."` or `TYPE` plus `CR`; `input` -> `ACCEPT`/`KEY`; math functions -> the Forth equivalents; string operations -> `S"`, `MOVE`, `COMPARE`.
7. **Handle the leftover Python features** explicitly: comprehensions -> explicit loops with allocation, exceptions -> `ABORT"`/error codes, classes -> structures and dispatch conventions, modules -> `INCLUDE`/`REQUIRE` files.
8. **Test incrementally**: run the original Python and the Forth version on the same inputs and compare outputs; use `.S` to check stack depth and fix any stack imbalance; add assertions/sanity checks.
9. **Refactor into idiomatic Forth**: factor long definitions into small words, keep stack effects shallow, and re-verify on the target Forth system.
