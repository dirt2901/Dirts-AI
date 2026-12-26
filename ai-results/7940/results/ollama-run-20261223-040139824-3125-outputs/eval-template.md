# Reference answer - ollama-run-20261223-040139824-3125 (7940)

## Prompt (verbatim)

```text
make a plan to covert python to V
```

## Reference expectation

A step-by-step plan to migrate/convert Python code to the V programming language: map Python
constructs to V (static types, structs/modules, functions, loops), choose a translation approach/
tooling, handle libraries, test/compare output incrementally. Mistaking V for VBA/Visual
Basic/VHDL is an off-target answer.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 18 + 9 target-V + 9 per plan area (Python, steps, paradigm/syntax, tooling,
construct mapping, testing, libraries, code example) + 8 structure; missing V caps 45; wrong
VBA/VB/VHDL target caps 35; short/runaway caps.

## This run

- Models listed: **55**
- Correct: **39** - Incorrect: **15** - Ungradable: **1**
- Average over scored rows: **71.6**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
