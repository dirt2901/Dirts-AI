# Reference answer - ollama-run-20261212-132754208-cb95 (365)

## Prompt (verbatim)

```text
make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install
them as well as the pros and cons and save this in a text file called vm.txt
```

## Reference answer

A correct answer covers all three host platforms with real products, gives an install route for
each, and states pros and cons. Something like:

- **Cross-platform:** VirtualBox (Windows/Linux/macOS Intel; Apple Silicon support is limited),
  QEMU (all three, command line).
- **Windows 11:** Hyper-V (Pro/Enterprise/Education only, built in), VMware Workstation Pro.
- **Linux:** KVM/QEMU via libvirt or virt-manager, Xen, VirtualBox.
- **macOS:** Parallels Desktop (paid, best Apple Silicon performance), VMware Fusion, UTM
  (free, Apple Silicon friendly).

Install routes: `winget`/`Turn Windows features on or off` for Hyper-V; `apt install`/`dnf install`
for KVM and VirtualBox; `.dmg` downloads or `brew install --cask` for Parallels/Fusion/UTM.
Pros/cons: Hyper-V costs nothing but needs a Pro edition and conflicts with other hypervisors;
VirtualBox is free but slow for graphics; Parallels is fast on Apple Silicon but paid; KVM is
excellent on Linux but has a steep learning curve.

The "save it as vm.txt" half cannot be done by a model that has no filesystem, so a good answer
either offers the text to copy, or supplies the command. Refusing outright is a partial answer,
not a failure, as long as the content itself is given.

## Method - and what was NOT verified

Scores are structural plus a read of each answer's opening, not a line-by-line fact check:

| Check | How |
| --- | --- |
| Platform coverage | mentions of Windows 11, Linux, macOS |
| Real products named | matched against a known list (VirtualBox, VMware, Hyper-V, KVM, QEMU, Xen, Parallels, UTM, Proxmox, Multipass, bhyve) |
| Install steps | install / apt / dnf / brew / winget / download language |
| Pros and cons | pros / cons / advantage / drawback language |
| Degeneracy | template tokens, runaway length, prompt echo, code dumps |
| Sanity | each answer's opening read; four read in full as spot checks |

**Fabricated product names are not detected row by row.** One answer that invents entries
("Xubuntu (Windows 10)", "ESXi (Windows 10)") was caught by reading and scored 30; others of that
kind would look structurally fine. Treat this run's averages as structural quality, not factual
accuracy.

## Score anchors used

| Score | When |
| --- | --- |
| 100 | all three platforms, several real hypervisors, install steps, pros/cons, sensible length |
| 90-95 | same with one element thinner, or the content wrapped in scaffolding the user must strip |
| 80-85 | good content but long-winded, or one platform under-covered |
| 60-75 | thin coverage or a single platform |
| 30-55 | factual errors or mostly off-task |
| 0 | degenerate, pure code dump, or refusal with no content |
| ungradable | empty output |

## This run

- Models listed: **64**
- Correct: **52** - Incorrect: **8** - Ungradable: **4**
- Failures: 2 runaway/repetition loops, 1 template-token reply, 1 C source dump, 1 off-task script,
  1 patch-instruction fragment, 1 answer built from invented products

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); the key was opened only after the
proposals were written.
