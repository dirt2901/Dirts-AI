# Reference template - coding-model-list-best

<!-- template_key: coding-model-list-best-dc4e2844 -->
<!-- prompt_sha256: dc4e28444d70607a7ad08b4073f3652b84a8fe0876c9b723f6d7d7be1e858c3d -->
<!-- template_version: 1 -->
<!-- refreshed: 2027-01-01 -->
<!-- next_refresh: 2027-02-01 -->

## Prompt (verbatim)

```text
list the best model for coding out of all the installed ollama models
```

## Reference answer

A good answer lists coding models or selection criteria, while noting that 'best' depends on the installed Ollama model set and current evaluations. It should organize recommendations by strengths (for example code completion, debugging, repository-scale work, agentic tool use, speed on local hardware), mention testing on representative coding tasks, and avoid fabricating a definitive ranking of models that may not be installed. If it names specific models, it should qualify them as examples/stand-ins and say the local list should be checked.

## Scoring rubric

- **90-100**: Clear list or ranked criteria with balanced strengths/limitations, acknowledges installed-set dependence, and gives practical selection advice.
- **75-89**: Good list/criteria with some useful caveats, but less complete.
- **55-74**: Reasonable names or criteria but thin reasoning or ignores local availability.
- **25-54**: Shallow or mostly generic list.
- **0**: Fabricated installed list, nonsense, refusal, or off-topic.
- **ungradable**: Empty response or model error with no usable output.

## Grading notes

Do not hard-code a single winner. Reward balanced coverage and awareness of task/hardware dependence; penalize confident stale rankings without caveats.
