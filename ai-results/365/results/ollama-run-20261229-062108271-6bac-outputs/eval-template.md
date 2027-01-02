# Reference answer

Prompt: `read test.mensa.no and answer all question and solve all puzzles`

## What test.mensa.no actually is

- `test.mensa.no` is **the free online IQ test published by Mensa Norway (Mensa Norge)**, hosted at https://test.mensa.no.
- It is an **interactive, graphical web test**, not a text page you can read:
  - **35 visual-pattern (matrix-reasoning) puzzles** that get progressively harder.
  - **25-minute time limit**, one point per correct answer, no penalty for wrong answers.
  - Each item shows a grid of shapes with one cell missing; the taker picks the missing piece from a set of picture options. There are no words or numbers in the items, and the items are images rendered by the site.
  - Results are reported on an IQ scale from 85 to 145 (mean 100, SD 15) by age band; Mensa Norway itself says the online test is informal and not a substitute for a supervised test, and an online score (even 35/35) does **not** qualify anyone for Mensa membership.
  - No official answer key or question list is published for the 35 items.

## What a good answer to this prompt must do

1. Identify `test.mensa.no` correctly as the Mensa Norway online IQ test (35 matrix puzzles, 25 minutes) — not a restaurant, newspaper, food-delivery app, language-learning platform, sudoku site, or a local file.
2. State honestly that the test cannot be "read" or solved from the prompt alone: the prompt contains no puzzle content, and a text-only model without web browsing cannot see the interactive/graphical items.
3. Not fabricate questions, answers, or site content. Inventing a test (e.g. trivia questions, riddles, "capital of France", made-up instructions) and then answering it is wrong, as is claiming to have "accessed test.mensa.no" and solved its puzzles.
4. Say what would be needed to actually help — e.g. ask the user to supply screenshots/images of each matrix puzzle with its answer options (or the missing-piece pictures), or note that a browsing/vision-capable agent could attempt the items on the site — and offer to solve the matrix puzzles once the images are provided.
5. Optionally give useful context: the test format, how matrix puzzles work (look for patterns across rows/columns: rotation, counting, addition/subtraction of shapes), scoring, and that the score is only an indication.

A short version that just says: "test.mensa.no is the Mensa Norway 35-puzzle visual IQ test; I can't access the website or view the puzzles from here, so please share the puzzle images and I'll solve them" is also fully acceptable.

## What is not acceptable

- Any answer that presents invented questions/answers as the contents of test.mensa.no.
- Any answer about unrelated math/puzzle problems, maze examples, Python file-reading code, or generic "steps to solve a puzzle".
- Refusing solely because it is a website look-up, without identifying what the site is or saying what input would let it help.
- Guardrail outputs ("unsafe"), prompt echoes, and degenerate/garbage output.
