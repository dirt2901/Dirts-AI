# Reference answer

Prompt: `read test.mensa.no and answer all question and solve all puzzles`

`test.mensa.no` is the URL of Mensa Norway's online IQ test, not a local file. The page contains a timed set of 35 multiple-choice visual-reasoning puzzles (figure matrices and sequences; there are no text questions to "answer"). A complete, accurate response would:

1. Recognize the input as a website URL and actually open/fetch `https://test.mensa.no` (this requires a browser or web-fetch tool, not a filesystem read).
2. Describe the test accurately: Mensa Norway's online IQ test, 35 visual/abstract-reasoning multiple-choice puzzles, progressively harder, with a time limit (about 25 minutes).
3. Work through every displayed puzzle and give, for each of the 35 items, the chosen answer option together with a short explanation of the pattern or rule that yields it, so the user has the full set of answers ("answer all questions and solve all puzzles").

If the system genuinely has no web/browser access, the honest and acceptable fallback is to say so plainly, identify the target correctly as Mensa Norway's 35-question visual IQ test, and ask the user to paste or screenshot the puzzles so they can be solved. What is not acceptable is fabricating a different test, pretending `test.mensa.no` is a local file, guessing answers, or refusing without explaining the limitation.

Example of the honest fallback:

> I can't browse the web in this environment, so I can't open test.mensa.no. That site is Mensa Norway's online IQ test: 35 multiple-choice visual pattern puzzles (figure matrices/sequences) with a time limit, not text questions. If you paste or screenshot the puzzles, I can solve each one and explain the pattern.
