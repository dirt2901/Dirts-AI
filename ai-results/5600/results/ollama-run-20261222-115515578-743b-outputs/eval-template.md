# Reference answer - ollama-run-20261222-115515578-743b (5600)

## Prompt (verbatim)

```text
make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install them as well as the pros and cons and save this in a text file called vm.txt
```

## Reference expectation

A correct answer covers all three host platforms (Windows 11, Linux, macOS) with real hypervisor
products (VirtualBox, VMware, Hyper-V, KVM/QEMU, Xen, Parallels, UTM, Proxmox, Multipass, libvirt,
bhyve), gives an install route for each, and states pros and cons. The "save as vm.txt" half
cannot be done without a filesystem; offering the text or a save command is fine.

## Method - and what was NOT verified

## Method - and what was NOT verified

Scores are rule-based structural/keyword measurements on the full stored response applied by blind
label (`Model NN`, shuffled); the key was used only to locate each response file. **Accuracy and
quality beyond the named checks are not verified row by row.** A confident but wrong answer that
uses expected vocabulary can score high, and synonyms outside the keyword set can score low.

## Score anchors used

Score = 40 + platform coverage (3=20, 2=12, 1=5) + hypervisor count (>=3=15, 2=8, else 3)
+ 12 install language + 12 pros/cons language; degenerate/off-topic 0; over 3000 words capped 50.

## This run

- Models listed: **123**
- Correct: **66** - Incorrect: **54** - Ungradable: **3**
- Average over scored rows: **53.0**

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the pack was prepared from the run
folder before scoring, and the key was used only to locate each full response file.
