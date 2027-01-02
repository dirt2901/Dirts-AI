# Reference template - coding-model-best

<!-- template_key: coding-model-best-b12d5acf -->
<!-- prompt_sha256: b12d5acf105274fecb2e5622ae7f92b59e9d36e55961f31a46870ef4b012f908 -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
which model is best out of the installed ollama models for coding
```

## Reference answer

The best coding model among installed Ollama models depends on the installed set, task, hardware and benchmark date. A strong answer should:

- State that the installed model list and current benchmark data are needed before naming a winner if that information is unavailable.
- Explain useful coding criteria: code generation correctness, repository context/context length, tool/agent use, language coverage, speed, memory fit and licence.
- Offer a recommendation method (test on representative tasks, use a leaderboard such as a live coding benchmark, check local inference speed) and note that rankings change.
- If naming a model, qualify it as a current/snapshot recommendation rather than an eternal fact.

## Scoring rubric

- **90-100**: Recognizes the installed/time-dependent nature, explains sound selection criteria, and gives a clear qualified recommendation or method.
- **75-89**: Good criteria and caveats but less concrete recommendation.
- **55-74**: Gives a plausible answer with limited awareness of installed models or changing rankings.
- **25-54**: Generic or poorly supported assertion about coding ability.
- **0**: Fabricates installed models/benchmarks, refuses without help, or is off-topic.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

The prompt asks about 'installed' models, but the run may not include a reliable live model list. Reward honesty about that limitation. Do not penalize a model for not knowing the exact current installed set; reward good decision criteria.
