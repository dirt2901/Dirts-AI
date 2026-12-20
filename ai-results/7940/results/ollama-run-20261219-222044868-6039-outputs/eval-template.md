# Reference answer - ollama-run-20261219-222044868-6039 (7940)

## Prompt (verbatim)

```text
make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install
them as well as the pros and cons and save this in a text file called vm.txt
```

## Reference answer

A correct answer covers all three host platforms (Windows 11, Linux, macOS) with real hypervisor
products (VirtualBox, VMware, Hyper-V, KVM/QEMU, Xen, Parallels, UTM, Proxmox, Multipass, libvirt,
bhyve), gives an install route for each, and states pros and cons. The "save as vm.txt" half cannot
be done by a model without a filesystem, so it should offer the text or a save command.

## Method - and what was NOT verified

Scores are structural computed on each model's **full response**: platform mentions, number of known
hypervisor products named, install language (install/apt/dnf/brew/winget/download/sudo), pros/cons
language, and degeneracy (template tokens, extreme repetition, runaway length). **Fabricated product
names and confused lists are not detected row by row.**

## Score anchors used

| Score | When |
| --- | --- |
| 100 | all three platforms, several real hypervisors, install steps, pros/cons, sensible length |
| 90-95 | same with one element thinner, or content wrapped in scaffolding the user must strip |
| 80-85 | good content but long-winded, or one platform under-covered |
| 60-75 | thin coverage or a single platform |
| 30-55 | factual errors or mostly off-task |
| 0 | degenerate, pure code dump, off-topic, or refusal with no content |
| ungradable | empty output, or the model errored |

## This run

- Models listed: **7**
- Correct: **5** - Incorrect: **2** - Ungradable: **0**
- Average over scored rows: **67.4**
- The 2 incorrect replies are runaway repetition loops scored 0 (degenerate). The 5 correct
  replies each name three or more hypervisors across platforms with install/pros-cons language,
  though one covers only two platforms.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); proposals were written from the
blind pack before the key was opened, and the same structural rules were applied to full stored
responses.
