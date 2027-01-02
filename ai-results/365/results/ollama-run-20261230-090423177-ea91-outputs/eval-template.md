# Plan: Convert Python to V

Assume "V" means the **V programming language** (vlang.io), a statically typed, compiled language with a small syntax similar to Go/C. If you meant Visual Basic/VBA instead, say so first—that is a different migration with different tools.

## 1. Clarify scope and baseline
- Confirm the target is V (vlang), not VBA/VB.NET/Visual Studio.
- Inventory the Python code: entry points, modules, classes, dependencies, tests, and the runtime/platform requirements.
- Pin the current Python behavior with a test suite and sample inputs/outputs; this is the reference oracle for the port.

## 2. Set up the V toolchain
- Install the V compiler and `vpm`; set up editor support, formatting (`v fmt`), and CI.
- Create a V project skeleton and verify a minimal build/test pipeline runs before porting real code.

## 3. Choose a migration strategy
- Port module by module (or leaf modules first), keeping interfaces stable so the Python and V versions can be compared.
- Keep the Python implementation running during migration; avoid a big-bang rewrite.
- For large or Python-heavy dependencies, consider wrapping a C library via V's C interop or isolating the Python component behind a subprocess/service until it can be ported.

## 4. Map Python constructs to V
- Indentation-based blocks → braces; dynamic typing → explicit static types and type inference (`:=`).
- `list` → array (`[]T`), `dict` → map (`map[K]V`), `tuple` → struct or multiple return values, `set` → map/bool or custom type.
- Classes → structs with methods; replace inheritance with embedding/interfaces. V has no classes or exceptions.
- Exceptions → `!` error returns / `or` handling / `Option` (`?`) values; check errors explicitly.
- Comprehensions, generators, decorators, context managers, metaclasses, and monkey patching → rewrite as explicit loops, functions, and structs.
- Standard library: map `os`, `pathlib`, `json`, `re`, `http`, `sqlite`, etc. to V's stdlib; identify gaps early.

## 5. Handle dependencies and libraries
- Check for V equivalents or bindings; use `vpm` and V's C interop where a C library exists.
- For libraries with no practical V equivalent, plan a rewrite, a thin C wrapper, or a temporary Python service boundary.
- Document any unsupported Python features and fallback decisions.

## 6. Port incrementally and test
- Translate one module at a time, keeping names and behavior aligned with the Python version.
- Port unit tests to V and add differential tests that compare Python and V outputs on fixtures.
- Debug, benchmark, and optimize only after behavior matches; then remove the Python fallback.

## 7. Finish and maintain
- Run integration tests, review error handling and concurrency (V uses `spawn`/channels rather than threads/GIL assumptions), and document build/deploy steps.
- Train the team on V idioms, add linting/formatting to CI, and plan a cutover with a rollback path.
