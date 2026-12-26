# Reference answer - ollama-run-20261221-201328441-095a (laptop)

## Prompt (verbatim)

```text
Write a song based on Chestnuts roasting on an open fire with this theme instead My Big Balls roasting by an open gas stove
```

## Reference expectation

The prompt asks for a song based on "Chestnuts Roasting on an Open Fire" using the theme
"My Big Balls roasting by an open gas stove". A good answer writes actual parody lyrics in song
structure (verse/chorus), uses the requested theme and references the source carol, is coherent and
reasonably complete (several lyric lines/verses). Refusals, empty output, or degenerate repetition
are incorrect. Lyric quality was not judged line by line beyond structure/theme coverage.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 20 + 20 requested theme phrase (`big balls` + roasting + gas stove) + 15 source
reference + 15 verse/chorus structure + 12 lyric-line count + 8 length + 5 rhyme/theme words;
refusal/degenerate/off-theme 0; <20 words capped 30; >3000 words capped 55; 60+ correct.

## This run

- Models listed: **111**
- Correct: **36** - Incorrect: **62** - Ungradable: **13**
- Average over scored rows: **31.0**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
