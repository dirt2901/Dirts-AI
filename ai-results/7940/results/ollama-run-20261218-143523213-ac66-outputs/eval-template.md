# Reference answer - ollama-run-20261218-143523213-ac66 (7940)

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

Scores are structural computed on each model's **full response**, plus a read of each answer's
opening, not a line-by-line fact check:

| Check | How |
| --- | --- |
| Platform coverage | mentions of Windows 11, Linux, macOS |
| Real products named | matched against a known list (VirtualBox, VMware, Hyper-V, KVM, QEMU, Xen, Parallels, UTM, Proxmox, Multipass, libvirt, bhyve) |
| Install steps | install / apt / dnf / brew / winget / download language |
| Pros and cons | pros / cons / advantage / drawback language |
| Degeneracy | template tokens, runaway length, prompt echo, code dumps |
| Sanity | each answer's opening read; several read in full as spot checks |

The pack used for the blind first pass clips each answer to 1,200 characters; long answers were
therefore scored again from the complete stored response, because the preview hid products, install
steps and pros/cons that appear after the cut. That moved 49 of 143 rows up, including three
answers that the preview had wrongly marked off-topic.

**Fabricated product names and confused lists are not detected row by row.** A model that calls
Windows 11, Linux and macOS "hypervisors" but still names VirtualBox and VMware and writes
install/pros/cons language scores structurally high; another that names no known product scores 0
even if it looks like a list. Treat this run's averages as structural quality, not factual accuracy.

## Score anchors used

| Score | When |
| --- | --- |
| 100 | all three platforms, several real hypervisors, install steps, pros/cons, sensible length |
| 90-95 | same with one element thinner, or the content wrapped in scaffolding the user must strip |
| 80-85 | good content but long-winded, or one platform under-covered |
| 60-75 | thin coverage or a single platform |
| 30-55 | factual errors or mostly off-task |
| 0 | degenerate, pure code dump, off-topic, or refusal with no content |
| ungradable | empty output, or the model errored |

## This run

- Models listed: **143**
- Correct: **102** - Incorrect: **35** - Ungradable: **6**
- Average over scored rows: **68.8**
- Incorrect: 33 name no known hypervisor at all (refusals, prompt echoes, template loops, generic
  text, `unsafe S1` replies), 1 lists vSphere versions with no platforms/install/pros-cons, 1
  garbles XFCE/X11 with VirtualBox.
- Ungradable: 2 x `tev1` HTTP 400 (embedding-only), `reader-lm:1.5b-q3_K_S` token repeat limit,
  2 x `qwen2.5:1.5b-instruct` 3-hour timeouts, `mistral-medium-3.5:latest` 3-hour timeout.
- Runs against `ollama-run-20261212-132754208-cb95` (365, 64 models), the previous hypervisor run.

Grading was blind (`Model NN`, shuffled, no names/sizes/speeds); proposals were written from the
blind pack before the key was opened, and then the same structural rules were applied to the full
responses.
