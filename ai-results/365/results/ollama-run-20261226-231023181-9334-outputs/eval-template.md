# Reference answer: Steps to convert Python into Forth

There is no push-button Python→Forth compiler; conversion is a manual port or a
hand-written transpiler. A good answer should list concrete, technically correct
steps such as:

1. **Understand the gap.** Python is a high-level, dynamically typed language
   with managed memory and rich built-in types; Forth is a stack-based,
   mostly untyped language with minimal syntax and manual memory. Expect a
   rewrite rather than a line-by-line translation.

2. **Pick and learn a Forth system.** Install a standard Forth (e.g. Gforth,
   SwiftForth, Forth 2012-compliant system) and learn the core vocabulary:
   `: ... ;` word definitions, `DUP`, `SWAP`, `OVER`, `ROT`, `DROP`, `+`, `-`,
   `*`, `/`, `@`, `!`, `." ..."`, `.`, `CR`, `IF/ELSE/THEN`,
   `BEGIN/UNTIL/WHILE/REPEAT`, `DO/LOOP`, `VARIABLE`, `CONSTANT`, `CREATE/ALLOT`.

3. **Inventory the Python code.** List the constructs actually used: variables,
   functions, conditionals, loops, lists/dicts/strings, exceptions, I/O,
   classes, imported libraries. Decide which will be ported and which dropped.

4. **Map the data model.**
   - Integers → single-cell numbers on the stack.
   - Floats → stack floating-point (Forth requires separate FP words).
   - Strings → counted strings with `." ..."`, `S" ..."`, `TYPE`.
   - Booleans → flags `-1` (true) / `0` (false).
   - Variables → `VARIABLE name` with `@`/`!`; constants → `CONSTANT`;
     locals → `VALUE`/`TO` or local-variable extensions.

5. **Rewrite expressions in reverse Polish.** Convert infix expressions to
   stack order, e.g. `a + b * c` → `a b c * +`, using stack shuffling words
   (`DUP`, `SWAP`, `OVER`, `ROT`) to manage operands.

6. **Turn functions into words.** Define each Python function as
   `: name ( in -- out ) ... ;` with a stack-effect comment; use `RECURSE` for
   recursion and `EXIT` for early return.

7. **Translate control flow.**
   - `if/elif/else` → `IF ... ELSE ... THEN`.
   - `while` → `BEGIN ... WHILE ... REPEAT` or `BEGIN ... UNTIL`.
   - `for x in range(n)` → `n 0 DO ... LOOP` (or `+DO` for a step).
   - `break`/`continue` → `LEAVE`, `UNLOOP EXIT`.
   - `try/except` → `CATCH`/`THROW` (limited; may need custom handling).

8. **Translate I/O.** `print(x)` → `.` (integer) / `F.` (float);
   `print("text")` → `." text"`; formatted output via `." ..." . CR`;
   input → `ACCEPT` or `PAD`-based parsing (`>NUMBER`).

9. **Reimplement data structures.** Python lists → arrays (`CREATE ... ALLOT`)
   or a small linked-list/heap scheme; dicts → hand-written hash tables or a
   library; classes/OOP → object vocabularies, dispatch tables, or a custom
   object model (Forth has no native classes). Dynamic resizing needs explicit
   memory management (`ALLOCATE`/`RESIZE`/`FREE`) since there is no GC.

10. **Consider automating for a subset.** Use Python's `ast` module to parse
    Python into an AST and write a code generator that emits Forth words for a
    restricted subset (expressions, assignments, `if`, `while`, simple
    functions). Alternatively, write a small stack-machine interpreter in
    Python that executes Python bytecode and map that stack model to Forth.
    Full Python (classes, exceptions, GC, libraries) is not realistically
    auto-translatable.

11. **Port incrementally and test.** Start with a hello-world, then arithmetic
    functions, then loops/conditionals; compare Forth output against the
    Python reference for the same inputs, check stack balance (no leftovers),
    and debug with the Forth stack display/`.S`.

12. **Refactor and document.** Optimize hot words, document the stack effect
    and any behaviour differences, and note any Python features that were
    approximated or omitted.
