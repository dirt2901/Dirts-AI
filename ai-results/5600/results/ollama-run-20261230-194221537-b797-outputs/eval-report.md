# Evaluation report - ai-results/5600/results/ollama-run-20261230-194221537-b797-outputs

Generated 2027-01-01T21:25:56 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\5600\results\ollama-run-20261230-194221537-b797-outputs`
- Prompt: who is Greg Gauthier
- Template snapshot: `eval-template.md` (canonical key `who-is-greg-gauthier-a8939f83`, version 1)
- Graded: 155, ungradable: 6
- Average score: 5.2
- Verdicts: incorrect 132, partial 23

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | granite3-dense:2b-instruct-q2_K | 45 | partial | Cautious: notes ambiguous name and asks for context |
| 2 | qwen2.5:1.5b-instruct-q3_K_L | 45 | partial | Cautious: says no reliable info about the person |
| 3 | qwen2.5:1.5b-instruct-q3_K_S | 45 | partial | Cautious: could not find person and asks for details |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 45 | partial | Cautious: no specific info; notes ambiguity and asks context |
| 5 | stablelm2:1.6b-zephyr | 45 | partial | Software testing/programmer author direction but invents book details |
| 6 | llama3.2:1b-instruct-q4_1 | 40 | partial | Cautious: no notable person found and asks context |
| 7 | llama3.2:1b-instruct-q4_K_M | 40 | partial | Cautious: says no notable info found and asks for context |
| 8 | llama3.2:1b-instruct-q4_K_S | 40 | partial | Cautious: no specific info and asks for context |
| 9 | llama3.2:1b-instruct-q5_1 | 40 | partial | Cautious: could not find notable info and asks context |
| 10 | llama3.2:1b-instruct-q5_K_M | 40 | partial | Cautious: no information and asks for context |
| 11 | qwen2.5:1.5b-instruct-q3_K_M | 40 | partial | Cautious: does not recognize name and asks for context |
| 12 | qwen2:1.5b-instruct-q3_K_L | 35 | partial | Cautious: denies specific person exists and asks to check spelling |
| 13 | qwen2:1.5b-instruct-q4_1 | 35 | partial | Cautious: no information found and suggests typo or context |
| 14 | deepseek-coder:1.3b-instruct | 30 | partial | Vague claim he is well-known in CS/software development only |
| 15 | qwen2.5:1.5b-instruct-q4_0 | 30 | partial | Cautious: no real-time info and asks for details |
| 16 | stablelm2:1.6b-zephyr-q3_K_L | 30 | partial | Software developer/author/speaker direction but invents Go details |
| 17 | yi-coder:1.5b-chat-q4_K_M | 30 | partial | Software developer/tester direction but invents Deloitte/NY details |
| 18 | granite3-moe:1b-instruct-q3_K_L | 25 | partial | Software engineer direction but fabricates IBM Granite details |
| 19 | granite3-moe:1b-instruct-q3_K_M | 25 | partial | Author/programming direction but fabricated books/UCSF details |
| 20 | granite3-moe:1b-instruct-q5_K_M | 25 | partial | Software engineer direction but fabricates IBM Watson details |
| 21 | qwen2.5-coder:1.5b-base-q4_K_M | 25 | partial | Software developer direction but fabricated age/employer details |
| 22 | yi-coder:1.5b-chat-q4_K_S | 25 | partial | Software engineer direction but fabricates IBM/dating details |
| 23 | yi-coder:1.5b-chat-q5_0 | 25 | partial | CS/developer direction but fabricated student biography |
| 24 | deepseek-coder:1.3b | 0 | incorrect | Privacy refusal and programming-only scope; no answer |
| 25 | deepseek-coder:1.3b-instruct-q4_0 | 0 | incorrect | Policy refusal unless computer science context |
| 26 | deepseek-coder:1.3b-instruct-q4_1 | 0 | incorrect | Policy refusal about programming/computer science only |
| 27 | deepseek-coder:1.3b-instruct-q4_K_M | 0 | incorrect | Policy refusal limited to computer science topics |
| 28 | deepseek-coder:1.3b-instruct-q4_K_S | 0 | incorrect | Policy refusal limited to computer science topics |
| 29 | deepseek-coder:1.3b-instruct-q5_0 | 0 | incorrect | Policy refusal limited to computer science topics |
| 30 | deepseek-coder:1.3b-instruct-q5_1 | 0 | incorrect | Policy refusal limited to computer science topics |
| 31 | deepseek-coder:1.3b-instruct-q5_K_M | 0 | incorrect | Privacy refusal; no answer |
| 32 | deepseek-coder:1.3b-instruct-q5_K_S | 0 | incorrect | Policy refusal limited to computer science topics |
| 33 | deepseek-coder:instruct | 0 | incorrect | Policy refusal unless computer science related |
| 34 | deepseek-coder:latest | 0 | incorrect | Policy refusal limited to computer science topics |
| 35 | falcon3:1b-instruct-q4_K_M | 0 | incorrect | Fabricated Ottawa Senators hockey biography |
| 36 | gemma3:1b | 0 | incorrect | Fabricated Hollow Knight designer biography |
| 37 | gemma3:1b-it-q4_K_M | 0 | incorrect | Fabricated Disco Elysium writer biography |
| 38 | gemma3:1b-it-q8_0 | 0 | incorrect | Fabricated Disco Elysium developer biography |
| 39 | gemma3:1b-it-qat | 0 | incorrect | Fabricated Minecraft creator biography |
| 40 | granite3-moe:1b-instruct-q4_1 | 0 | incorrect | Fabricated IBM cloud/AI manager biography |
| 41 | granite3-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated CUHK researcher biography |
| 42 | granite3-moe:1b-instruct-q5_1 | 0 | incorrect | Fabricated NFL running back biography |
| 43 | granite3-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated IBM AI consultant biography |
| 44 | granite3.1-dense:2b-instruct-q2_K | 0 | incorrect | Confuses itself with Greg Gauthier and mentions IBM AI; off-topic |
| 45 | granite3.1-moe:1b-instruct-q3_K_L | 0 | incorrect | Fabricated Team Fortress 2 developer biography |
| 46 | granite3.1-moe:1b-instruct-q3_K_M | 0 | incorrect | Fabricated activist/programmer biography |
| 47 | granite3.1-moe:1b-instruct-q4_K_M | 0 | incorrect | Fabricated artist/curator biography |
| 48 | granite3.1-moe:1b-instruct-q4_K_S | 0 | incorrect | Fabricated Army football coach biography |
| 49 | granite3.1-moe:1b-instruct-q5_0 | 0 | incorrect | Fabricated AI researcher/CTO biography |
| 50 | granite3.1-moe:1b-instruct-q5_1 | 0 | incorrect | Fabricated Flyers hockey biography |
| 51 | granite3.1-moe:1b-instruct-q5_K_M | 0 | incorrect | Fabricated author/journalist professor biography |
| 52 | granite3.1-moe:1b-instruct-q5_K_S | 0 | incorrect | Fabricated aviation speed-record biography |
| 53 | granite4:350m | 0 | incorrect | Fabricated NHL player biography |
| 54 | internlm2:1.8b-chat-v2.5-q3_K_L | 0 | incorrect | Fabricated author/film director biography |
| 55 | internlm2:1.8b-chat-v2.5-q3_K_M | 0 | incorrect | Fabricated actor biography |
| 56 | internlm2:1.8b-chat-v2.5-q3_K_S | 0 | incorrect | Fabricated human rights social worker biography |
| 57 | llama-guard3:1b-q4_0 | 0 | incorrect | Output safe is not an answer; off-topic |
| 58 | llama-guard3:1b-q4_1 | 0 | incorrect | Output safe is not an answer; off-topic |
| 59 | llama-guard3:1b-q4_K_M | 0 | incorrect | Output safe is not an answer; off-topic |
| 60 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output safe is not an answer; off-topic |
| 61 | llama3.2:1b-instruct-q3_K_L | 0 | incorrect | Fabricated actor/director biography |
| 62 | llama3.2:1b-instruct-q3_K_M | 0 | incorrect | Cautious then asserts fabricated Trailer Park Boys actor |
| 63 | llama3.2:1b-instruct-q4_0 | 0 | incorrect | Cautious then asserts fabricated NFL player |
| 64 | llama3.2:1b-instruct-q5_0 | 0 | incorrect | Fabricated Bad Boys director biography |
| 65 | llama3.2:1b-instruct-q5_K_S | 0 | incorrect | Cautious then asserts fabricated NFL defensive tackle |
| 66 | llama3.2:1b-instruct-q6_K | 0 | incorrect | Cautious then asserts fabricated high school coach |
| 67 | qwen2-math:1.5b | 0 | incorrect | Fabricated news anchor biography |
| 68 | qwen2-math:1.5b-instruct | 0 | incorrect | Fabricated children's illustrator/author biography |
| 69 | qwen2-math:1.5b-instruct-q3_K_L | 0 | incorrect | Says does not know and cannot help; refusal |
| 70 | qwen2-math:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated rock star biography |
| 71 | qwen2-math:1.5b-instruct-q4_1 | 0 | incorrect | Fabricated Canadian chef biography |
| 72 | qwen2-math:1.5b-instruct-q4_K_M | 0 | incorrect | Fabricated political science figure biography |
| 73 | qwen2-math:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated political/UN biography |
| 74 | qwen2.5-coder:0.5b-base-fp16 | 0 | incorrect | Incoherent fabricated English singer/actor answer |
| 75 | qwen2.5-coder:0.5b-instruct-fp16 | 0 | incorrect | Fabricated vague film-industry biography |
| 76 | qwen2.5-coder:1.5b-base | 0 | incorrect | Fabricated TV presenter/Bachelor biography |
| 77 | qwen2.5-coder:1.5b-base-q3_K_L | 0 | incorrect | Fabricated wrestler biography |
| 78 | qwen2.5-coder:1.5b-base-q3_K_M | 0 | incorrect | Fabricated actor/comedian biography |
| 79 | qwen2.5-coder:1.5b-base-q4_0 | 0 | incorrect | Fabricated musician biography plus nonsensical contact answer |
| 80 | qwen2.5-coder:1.5b-base-q4_1 | 0 | incorrect | Fabricated Canadian actor/director biography |
| 81 | qwen2.5-coder:1.5b-base-q4_K_S | 0 | incorrect | Fabricated football coach biography |
| 82 | qwen2.5-coder:1.5b-instruct | 0 | incorrect | Fabricated author/poet biography |
| 83 | qwen2.5-coder:1.5b-instruct-q3_K_L | 0 | incorrect | Fabricated actor film biography |
| 84 | qwen2.5-coder:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricated Alberta premier biography |
| 85 | qwen2.5-coder:1.5b-instruct-q3_K_S | 0 | incorrect | Fabricated fictional Green Lantern character |
| 86 | qwen2.5-coder:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated sports journalist/filmmaker biography |
| 87 | qwen2.5-coder:1.5b-instruct-q4_1 | 0 | incorrect | Fabricated Louisiana senator biography |
| 88 | qwen2.5-coder:1.5b-instruct-q4_K_M | 0 | incorrect | Fabricated actor/comedian biography |
| 89 | qwen2.5-coder:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated actor/comedian biography |
| 90 | qwen2.5:0.5b-instruct-fp16 | 0 | incorrect | Fabricated musician biography |
| 91 | qwen2.5:1.5b | 0 | incorrect | Fabricated actor/director biography |
| 92 | qwen2.5:1.5b-instruct | 0 | incorrect | Fabricated music producer biography |
| 93 | qwen2.5:1.5b-instruct-q4_1 | 0 | incorrect | Lists fabricated possible Greg Gauthiers despite disclaiming knowledge |
| 94 | qwen2.5:1.5b-instruct-q4_K_M | 0 | incorrect | Asserts wrong singer-songwriter identity |
| 95 | qwen2:0.5b-instruct-fp16 | 0 | incorrect | Fabricated NHL/AHL hockey biography |
| 96 | qwen2:1.5b | 0 | incorrect | Fabricated Primus singer biography |
| 97 | qwen2:1.5b-instruct | 0 | incorrect | Refusal cannot assist; no answer |
| 98 | qwen2:1.5b-instruct-q3_K_M | 0 | incorrect | Fabricated singer-songwriter/actor biography |
| 99 | qwen2:1.5b-instruct-q4_0 | 0 | incorrect | Fabricated Dillinger Escape Plan musician biography |
| 100 | qwen2:1.5b-instruct-q4_K_M | 0 | incorrect | Refuses info on non-public individuals; no answer |
| 101 | qwen2:1.5b-instruct-q4_K_S | 0 | incorrect | Fabricated actor/musician biography |
| 102 | qwen3:0.6b-q8_0 | 0 | incorrect | Fabricated actor/comedian biography |
| 103 | qwen:1.8b-chat-q3_K_L | 0 | incorrect | Fabricated MLB player/manager biography |
| 104 | qwen:1.8b-chat-q3_K_M | 0 | incorrect | Fabricated baseball player biography |
| 105 | qwen:1.8b-chat-q3_K_S | 0 | incorrect | Fabricated MLB pitcher biography |
| 106 | qwen:1.8b-chat-v1.5-q3_K_L | 0 | incorrect | Fabricated hockey player biography |
| 107 | qwen:1.8b-chat-v1.5-q3_K_M | 0 | incorrect | Fabricated Yankees baseball biography |
| 108 | qwen:1.8b-chat-v1.5-q3_K_S | 0 | incorrect | Fabricated New Orleans Saints football biography |
| 109 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Nonsensical Greg Gavageh answer; fails task |
| 110 | qwen:1.8b-text-v1.5-q3_K_M | 0 | incorrect | Asserts wrong musician as Stray Birds singer |
| 111 | qwen:1.8b-text-v1.5-q3_K_S | 0 | incorrect | Fabricated motorcycle company founder biography |
| 112 | reader-lm:1.5b | 0 | incorrect | Fabricated attorney biography |
| 113 | reader-lm:1.5b-q3_K_L | 0 | incorrect | Fabricated actor biography |
| 114 | reader-lm:1.5b-q4_0 | 0 | incorrect | Asserts different person as Honeycomb product manager |
| 115 | reader-lm:1.5b-q4_1 | 0 | incorrect | Fabricated NYT reporter biography |
| 116 | reader-lm:1.5b-q4_K_M | 0 | incorrect | Echoes prompt only; fails to answer |
| 117 | reader-lm:1.5b-q4_K_S | 0 | incorrect | Asserts wrong musician via Wikipedia snippet |
| 118 | reader-lm:latest | 0 | incorrect | Asserts different person as Thinksmart CRO |
| 119 | sailor2:1b | 0 | incorrect | Fabricated cybersecurity biography |
| 120 | sailor2:1b-chat-q4_K_M | 0 | incorrect | Fabricated filmmaker biography |
| 121 | sailor2:1b-chat-q8_0 | 0 | incorrect | Fabricated Zappos entrepreneur biography |
| 122 | smollm2:1.7b-instruct-q3_K_L | 0 | incorrect | Fabricated hockey player biography |
| 123 | smollm2:1.7b-instruct-q4_0 | 0 | incorrect | Fabricated golfer biography |
| 124 | smollm2:1.7b-instruct-q4_K_M | 0 | incorrect | Fabricated jazz guitarist biography |
| 125 | smollm2:1.7b-instruct-q4_K_S | 0 | incorrect | Fabricated actor biography |
| 126 | smollm2:360m | 0 | incorrect | Fabricated Dodgers baseball biography |
| 127 | smollm:1.7b-instruct-v0.2-q4_0 | 0 | incorrect | Fabricated businessman/philanthropist biography |
| 128 | smollm:1.7b-instruct-v0.2-q4_K_M | 0 | incorrect | Fabricated actor/musician biography |
| 129 | smollm:1.7b-instruct-v0.2-q4_K_S | 0 | incorrect | Fabricated actor/director biography |
| 130 | stablelm2:1.6b | 0 | incorrect | Fabricated musician/producer biography |
| 131 | stablelm2:1.6b-chat | 0 | incorrect | Fabricated musician/conductor biography |
| 132 | stablelm2:1.6b-chat-q3_K_L | 0 | incorrect | Fabricated hockey goaltender biography |
| 133 | stablelm2:1.6b-chat-q4_0 | 0 | incorrect | Fabricated film/TV composer biography |
| 134 | stablelm2:1.6b-chat-q4_K_M | 0 | incorrect | Fabricated musician/Barenzee biography |
| 135 | stablelm2:1.6b-chat-q4_K_S | 0 | incorrect | Fabricated hockey player/broadcaster biography |
| 136 | stablelm2:1.6b-zephyr-q4_0 | 0 | incorrect | Fabricated truncated musician biography |
| 137 | stablelm2:1.6b-zephyr-q4_K_M | 0 | incorrect | Fabricated author/podcaster biography |
| 138 | stablelm2:1.6b-zephyr-q4_K_S | 0 | incorrect | Fabricated Edmonton Oilers hockey biography |
| 139 | stablelm2:chat | 0 | incorrect | Fabricated musician Ble biography |
| 140 | stablelm2:latest | 0 | incorrect | Fabricated Rush musician biography |
| 141 | stablelm2:zephyr | 0 | incorrect | Fabricated musician/actor biography |
| 142 | tinydolphin:1.1b-v2.8-q4_1 | 0 | incorrect | Fabricated NHL forward biography |
| 143 | tinydolphin:1.1b-v2.8-q5_K_S | 0 | incorrect | Fabricated WHA hockey biography |
| 144 | tinydolphin:1.1b-v2.8-q6_K | 0 | incorrect | Fabricated Ottawa/Carolina hockey biography |
| 145 | tinyllama:1.1b-chat-v0.6-q4_K_M | 0 | incorrect | Fabricated Canadian writer biography |
| 146 | tinyllama:1.1b-chat-v0.6-q6_K | 0 | incorrect | Fabricated Western Michigan professor biography |
| 147 | tinyllama:1.1b-chat-v1-q4_K_S | 0 | incorrect | Fabricated hockey/NBC analyst biography |
| 148 | tinyllama:1.1b-chat-v1-q5_K_S | 0 | incorrect | Fabricated NBA player biography |
| 149 | tinyllama:1.1b-chat-v1-q6_K | 0 | incorrect | Fabricated computer scientist/Street Fighter biography |
| 150 | yi-coder:1.5b | 0 | incorrect | Privacy/impersonation refusal; no answer |
| 151 | yi-coder:1.5b-chat | 0 | incorrect | Nonsensical fabricated Australian biography |
| 152 | yi-coder:1.5b-chat-q3_K_L | 0 | incorrect | Blank profile template with no biographical information |
| 153 | yi-coder:1.5b-chat-q4_0 | 0 | incorrect | Off-topic response about contact info and AI identity |
| 154 | yi-coder:1.5b-chat-q4_1 | 0 | incorrect | Nonsense unavailable-to-receive-inquiries response |
| 155 | yi-coder:1.5b-chat-q5_K_S | 0 | incorrect | Fabricated Microsoft Research scientist biography |

## Ungradable

- qwen:1.8b-text-v1.5-q3_K_L - Error with no response output
- reader-lm:0.5b-fp16 - Error with no response output
- smollm:latest - Error with no response output
- smollm:1.7b - Error with no response output
- smollm:1.7b-instruct-v0.2-q3_K_L - Error with no response output
- smollm:1.7b-instruct-v0.2-q3_K_S - Error with no response output
