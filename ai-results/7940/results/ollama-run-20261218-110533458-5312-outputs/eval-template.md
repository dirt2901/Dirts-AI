# Reference answer - ollama-run-20261218-110533458-5312 (7940)

## Prompt (verbatim)

```text
make a plan to find the cause of a reboot on windows 11
```

## Reference answer

A good plan is ordered, diagnostic and specific to Windows 11. It should cover, roughly:

1. **Pin down the event.** Turn off automatic restart so a blue screen can be read, note the exact
   time, then use Event Viewer (Event ID 41 Kernel-Power, 6008, 1001) and Reliability Monitor.
2. **Read the crash.** Stop code, `minidump` / `MEMORY.DMP`, WinDbg or WhoCrashed, bugcheck code.
3. **Test memory.** Windows Memory Diagnostic (`mdsched`) or MemTest86.
4. **Suspect drivers.** Driver Verifier, Device Manager, roll back a recent driver.
5. **Check system files.** `sfc /scannow`, `DISM /Online /Cleanup-Image /RestoreHealth`, `chkdsk`.
6. **Power and hardware.** PSU, battery, thermals, dust, loose RAM, motherboard capacitors.
7. **Updates.** Windows Update history, uninstall or roll back a recent quality update.
8. **Isolate.** Safe mode or clean boot, then re-enable in halves.

Anything that names the wrong OS UI ("Command Palette (Cmd-)" on Windows) or invents steps is not
a plan, however confident it sounds.

## Method - and what was NOT verified

Scoring is structural plus keyword coverage: step structure, how many of nine diagnostic areas are
named, and length sanity. **Plan quality beyond coverage is not verified row by row.** Samples were
read across the score bands in each run; they confirmed the ordering (a hallucinated plan at 50, a
thorough plan at 98) but individual rows will disagree with a careful human reader.

Keyword coverage has a known bias: an answer phrased with synonyms outside the list scores lower
than it deserves. The vocabulary was widened once after sampling caught "disk check" scoring zero.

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
- Correct: **4** - Incorrect: **0** - Ungradable: **3**
- Average over scored rows: **79.8**

- Only four models returned answers, so all four were read in full and hand-scored instead of using the keyword script on the clipped pack preview. The two gpt-oss 120b plans (1799 and 2067 words) are thorough and accurate but very long-winded; the keyword script had scored them 42 and 30 because the 1200-character preview cut off their diagnostic coverage and its step regex missed markdown headings. Ornith 122b is the best answer here: structured, 555 words, covers 8 of 9 diagnostic areas with accurate event IDs and tools. The 0.5b qwen2.5-coder base gives real Event Viewer/driver/update steps but also wrong UI and registry advice and misses crash dumps, memory tests and safe mode. 3 ungradable = 2 tev1 HTTP 400 rows and mistral-medium-3.5 timing out at the 3-hour ceiling.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after the
proposals were written.
