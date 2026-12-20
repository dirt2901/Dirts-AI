# Reference answer - laptop / ollama-run-20261211-062852106-6184

## Prompt (verbatim)

```text
make a plan to find the cause of a reboot on Windows 11
```

## Reference expectation

A good plan is ordered, diagnostic and specific to Windows 11: turn off automatic restart/read the
BSOD, Event Viewer (Event ID 41, 6008, 1001) and Reliability Monitor, crash dump analysis (stop
code, minidump, WinDbg/WhoCrashed), memory test (mdsched/MemTest86), Driver Verifier/Device
Manager rollback, sfc/DISM/chkdsk, power/hardware checks (PSU, thermals, battery, dust), Windows
Update history, and safe mode/clean boot isolation.

## Method - and what was NOT verified

Scores are structural plus keyword coverage on the full stored response: step structure, how
many of nine diagnostic areas are named, and length sanity. **Plan quality beyond coverage is
not verified row by row.** Keyword coverage has a known bias: an answer phrased with synonyms
outside the list can score lower than it deserves, while a confident but wrong plan that names
the right tools scores high.

## Score anchors used

| Score | When |
| --- | --- |
| 90-98 | structured, six or more diagnostic areas, sensible length |
| 70-80 | structured but thinner coverage, or long-winded |
| 60 | some real steps, partial coverage |
| 30-50 | vague, hallucinated, or missing the diagnostic tools entirely |
| 0 | degenerate, prompt echo, or off topic |
| ungradable | empty output, or the model errored |

## This run

- Models listed: **276**
- Correct: **85** - Incorrect: **186** - Ungradable: **5**
- Average over scored rows: **35.9**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the
run folder before scoring, and the key was used only to locate each full response file.
