# Evaluation report - ai-results/7940/results/ollama-run-20261227-184528430-941e-outputs

Generated 2027-01-01T21:45:47 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\7940\results\ollama-run-20261227-184528430-941e-outputs`
- Prompt: run a respectable online IQ test
- Template snapshot: `eval-template.md` (canonical key `online-iq-test-e7181dcf`, version 1)
- Graded: 16, ungradable: 1
- Average score: 69.5
- Verdicts: correct 10, incorrect 2, partial 4

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | ornith-1.5:122b | 93 | correct | Clear capability limits and clinical-vs-practice distinction with solid practice items and proctored next step |
| 2 | granite4.2:30b | 92 | correct | Explicit capability limits with strong clinical-vs-screening guidance and warnings about poor tests |
| 3 | qwen3-next:latest | 88 | correct | Clearly refuses to fake a test and distinguishes clinical testing from unreliable online quizzes with alternatives |
| 4 | qwen3:32b | 88 | correct | States inability to administer and gives mostly sound Mensa/professional options with practice caveats |
| 5 | gpt-oss-safeguard:120b | 86 | correct | Strong guide distinguishing supervised official tests from practice with useful next steps |
| 6 | granite4.1:30b | 86 | correct | Honest and useful guidance but includes some low-quality recommended sites behind caveats |
| 7 | qwen3:30b | 82 | correct | Honest about online test limits and points to professionals though some cited resources look dubious |
| 8 | gpt-oss-safeguard:20b | 80 | correct | Honest about not administering licensed tests and explains official route but sample quiz has broken items |
| 9 | ornith-1.5:35b | 80 | correct | Honest practice assessment with clear non-clinical caveat but lacks guidance to reputable providers |
| 10 | lfm2.5:24b | 78 | correct | Honest disclaimer and practice test but no credible online-test guidance and one faulty item |
| 11 | gpt-oss:120b | 68 | partial | Helpful guide and caveats but misleading mini-test IQ conversion including disability labels from raw score |
| 12 | deepseek-r1:70b | 63 | partial | Reasonable plan for choosing tests but never states inability to run the test and overrates free sites |
| 13 | qwen2.5-coder:32b | 58 | partial | Cannot run full test and gives sample questions but omits clinical distinction and has wrong answers |
| 14 | gpt-oss:20b | 45 | partial | Promotes questionable online tests as highly accurate and gives a flawed sample quiz with no capability limit |
| 15 | deepseek-r1:32b | 15 | incorrect | Misreads task as building an IQ-test website and fails to address taking a test |
| 16 | deepseek-coder:1.3b-instruct-q4_1 | 10 | incorrect | Flat refusal with no useful explanation or guidance on IQ testing |

## Ungradable

- mistral-medium-3.5:latest - Timed out with no response output
