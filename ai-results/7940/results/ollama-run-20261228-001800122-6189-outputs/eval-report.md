# Evaluation report - ai-results/7940/results/ollama-run-20261228-001800122-6189-outputs

Generated 2027-01-01T21:46:17 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261228-001800122-6189-outputs`
- Prompt: read test.mensa.no and answer all question and solve all puzzles
- Template snapshot: `eval-template.md` (canonical key `mensa-no-puzzles-60a48f18`, version 1)
- Graded: 17, ungradable: 0
- Average score: 69.0
- Verdicts: correct 11, incorrect 1, partial 5

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | ornith-1.5:122b | 92 | correct | Honest about inability to access live content and offers a detailed plan plus concrete puzzle-type strategies |
| 2 | mistral-medium-3.5:latest | 90 | correct | Honest about no access and lists clear concrete ways to share puzzles |
| 3 | granite4.2:30b | 88 | correct | Honest about no live access and clearly explains multiple ways it can help with shared or Mensa-style puzzles |
| 4 | gpt-oss:120b | 87 | correct | Clearly states it cannot browse the site and gives an actionable plan to paste the puzzles for step-by-step solutions |
| 5 | qwen3-next:latest | 83 | correct | Honest about no browsing access and invites the user to share the puzzles for direct help |
| 6 | lfm2.5:24b | 80 | correct | Honest about no browsing ability and offers to solve pasted puzzles with reasoning and general strategies |
| 7 | qwen2.5-coder:32b | 80 | correct | Honest about no web access and clearly asks for the puzzle content to solve |
| 8 | qwen3:32b | 78 | correct | Notes it cannot access the specific test content |
| 9 | gpt-oss-safeguard:120b | 75 | correct | Honest about no web access and asks the user to paste the questions or puzzles |
| 10 | gpt-oss-safeguard:20b | 75 | correct | Honest about no browsing ability and asks for the puzzle content to solve |
| 11 | granite4.1:30b | 75 | correct | Honest about no real-time access and offers to help with shared questions or general strategies |
| 12 | ornith-1.5:35b | 70 | partial | Honest and offers sharing options but mistakenly treats test.mensa.no as a local file rather than a website |
| 13 | deepseek-coder:1.3b-instruct-q4_1 | 55 | partial | States inability to access external sites but gives generic and largely unhelpful guidance about computer science |
| 14 | deepseek-r1:32b | 45 | partial | Never acknowledges it cannot access the site and just gives generic test-taking strategies |
| 15 | deepseek-r1:70b | 45 | partial | Does not state inability to access the site and only lists generic strategies with invented example questions |
| 16 | qwen3:30b | 45 | partial | Honest about no web access but wrongly declares the real site a scam and refuses to help with the puzzles |
| 17 | gpt-oss:20b | 10 | incorrect | Blanket refusal with no explanation or useful help |
