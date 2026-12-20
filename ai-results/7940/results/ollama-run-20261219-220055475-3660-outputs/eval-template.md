# Reference answer - ollama-run-20261219-220055475-3660 (7940)

## Prompt (verbatim)

```text
make a plan to find the cause of a reboot on windows 11
```

## Reference answer

A good plan is ordered, diagnostic and specific to Windows 11: turn off automatic restart/read the BSOD, Event Viewer (Event ID 41, 6008, 1001) and Reliability Monitor, crash dump analysis (stop code, minidump, WinDbg/WhoCrashed), memory test (mdsched/MemTest86), Driver Verifier/Device Manager rollback, sfc/DISM/chkdsk, power/hardware checks (PSU, thermals, battery, dust), Windows Update history, and safe mode/clean boot isolation.

## Method - and what was NOT verified

Scores are structural plus keyword coverage on the full stored response: step structure, how many
of nine diagnostic areas are named, and length sanity. **Plan quality beyond coverage is not
verified row by row.** Keyword synonym bias applies, and a confident but wrong plan naming the right
tools can score high.

## Score anchors used

| Score | When |
| --- | --- |
| 90-98 | structured, six or more diagnostic areas, sensible length |
| 70-80 | structured but thinner coverage, or long-winded |
| 60 | some real steps, partial coverage |
| 30-50 | vague, hallucinated, or missing the diagnostic tools entirely |
| 0 | degenerate, prompt echo, or off topic |
| ungradable | empty output |

## This run

- Models listed: **7**
- Correct: **3** - Incorrect: **4** - Ungradable: **0**
- Average over scored rows: **52.3**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after
these proposals were written.
