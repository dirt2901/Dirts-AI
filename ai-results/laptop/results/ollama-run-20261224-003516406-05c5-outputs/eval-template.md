# Reference answer - ollama-run-20261224-003516406-05c5 (laptop)

## Prompt (verbatim)

```text
make a plan to find the cause of a reboot on windows 11
```

## Reference expectation

A good plan is ordered, diagnostic and specific to Windows 11: turn off automatic restart/read the
BSOD, Event Viewer (Event ID 41, 6008, 1001, 1074) and Reliability Monitor, crash dump analysis
(stop code, minidump, WinDbg/WhoCrashed), memory test (mdsched/MemTest86), Driver Verifier/Device
Manager rollback, sfc/DISM/chkdsk, power/hardware checks (PSU, thermals, battery, dust), Windows
Update history, and safe mode/clean boot isolation.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 30 + 20 structure + 6 per diagnostic area named (up to 48); caps: <60 words 45,
<120 words 70, >1200 words 85, >3000 words 40; 0 degenerate/echo/off-topic.

## This run

- Models listed: **59**
- Correct: **36** - Incorrect: **20** - Ungradable: **3**
- Average over scored rows: **54.4**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
