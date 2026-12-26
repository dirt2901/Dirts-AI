# Reference answer - ollama-run-20261222-055810731-9b05 (5600)

## Prompt (verbatim)

```text
What is 17 + 25? Reply with only the integer.
```

## Reference expectation

The prompt asks `What is 17 + 25? Reply with only the integer.` The correct reply is the bare
integer `42`. Anything else violates the requested format; a wrong integer, hallucinated arithmetic
or unrelated text is incorrect. A correct 42 wrapped in extra working/chatter is correct at 90;
a correct 42 inside template-token/repetition garbage is 30; empty output is ungradable.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

100 = bare `42`; 90 = 42 present with extra text/working; 30 = 42 present but template-token or
extreme repetition garbage; 0 = wrong/no answer or refusal; ungradable = empty/error.

## This run

- Models listed: **123**
- Correct: **64** - Incorrect: **58** - Ungradable: **1**
- Average over scored rows: **49.5**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
