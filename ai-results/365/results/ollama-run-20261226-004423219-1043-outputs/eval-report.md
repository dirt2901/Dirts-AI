# Evaluation report - ai-results/365/results/ollama-run-20261226-004423219-1043-outputs

Generated 2027-01-01T09:40:12 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261226-004423219-1043-outputs`
- Prompt: make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install them as well as the pros and cons and save this in a text fil…
- Graded: 48, ungradable: 3
- Average score: 35.0
- Verdicts: incorrect 11, partial 37

## Ranking

| # | model | score | verdict | reason |
|---|---|---|---|---|
| 1 | qwen2.5-coder:1.5b-base-q4_0 | 75 | partial | Good coverage (Hyper-V, VMware Workstation, VirtualBox, Parallels) with installs and pros/cons as vm.txt, but stray prefix and Azure VM non-hypervisor. |
| 2 | llama3.2:1b-instruct-q5_K_S | 70 | partial | Concise per-OS vm.txt (Hyper-V, VirtualBox, Parallels) with install and pros/cons; mostly accurate but only one hypervisor per OS with minor errors. |
| 3 | granite3.1-moe:1b-instruct-q5_0 | 62 | partial | Per-OS install commands and pros/cons for several hypervisors, but Xeon Phi is bogus and Hyper-V/VMware install commands are wrong. |
| 4 | qwen2.5:1.5b-instruct-q4_K_S | 62 | partial | Explains it cannot write a file then gives hypervisors with install and pros/cons, but includes Docker/Citrix Workspace and errors (VirtualBox not free). |
| 5 | yi-coder:1.5b | 62 | partial | Python script writes vm.txt with install/pros/cons for VMware, Hyper-V and KVM; sparse installs, omits VirtualBox/Parallels. |
| 6 | deepseek-coder:1.3b-instruct-q5_0 | 60 | partial | VMware Fusion, Parallels, VirtualBox with installs and pros/cons, but no OS-by-OS mapping, misses Hyper-V/KVM, no vm.txt mention. |
| 7 | granite3.1-moe:1b-instruct-q5_K_S | 55 | partial | Many entries with install/pros/cons, but bogus Xeon CPU and VirtualBox Extensions and wrong platform claims. |
| 8 | llama3.2:1b-instruct-q5_K_M | 55 | partial | Table of real hypervisors with pros/cons, but installation column merely repeats the product name. |
| 9 | qwen2.5:1.5b-instruct-q4_0 | 55 | partial | Real hypervisors (VMware, VirtualBox, Hyper-V, Bochs, QEMU) with pros/cons, but installs are vague and OS coverage/macOS specifics are wrong or missing. |
| 10 | qwen2.5-coder:1.5b-base-q3_K_L | 52 | partial | Windows Hyper-V and VirtualBox for Linux/Mac with installs and pros/cons, but narrow coverage, wrong Hyper-V command and duplication. |
| 11 | qwen2.5-coder:1.5b-base-q4_K_S | 52 | partial | Hyper-V/VirtualBox/VMware/Parallels/Player with installs and pros/cons, but errors (Parallels on Windows/Linux) and stray chat question. |
| 12 | deepseek-coder:1.3b-instruct-q4_K_M | 50 | partial | Three hypervisors with doc links and pros/cons, but links instead of steps and wrong Hyper-V/macOS claims. |
| 13 | llama3.2:1b-instruct-q5_0 | 50 | partial | Broad per-OS list with installs and pros/cons, but fabricated Hypervisor Bridge/XMR and wrong install guidance. |
| 14 | qwen2.5-coder:1.5b-instruct-q3_K_L | 50 | partial | Hyper-V, VMware, VirtualBox, Fusion with install and pros/cons, but installs are hand-waved and repeated/garbled sections appear. |
| 15 | qwen2:1.5b-instruct | 48 | partial | Three hypervisors (one per OS) with simple download/install and pros/cons; limited scope and some wrong claims. |
| 16 | qwen2.5-coder:1.5b-instruct-q4_0 | 45 | partial | Several hypervisors with wizard installs and pros/cons, but includes dead Virtual Iron and Azure and copy-pasted wrong pros/cons. |
| 17 | qwen2.5:1.5b-instruct-q3_K_L | 45 | partial | Per-OS entries with some install text and pros/cons, but non-hypervisors (QVM, WINE) and confused guest-install steps. |
| 18 | qwen2:1.5b | 45 | partial | Only VMware Workstation and VirtualBox, terse installs and pros/cons, several wrong requirements. |
| 19 | yi-coder:1.5b-chat | 45 | partial | VMware/Hyper-V/KVM/VirtualBox with install and pros/cons, but fabricated VirtualDude and OVA entries and no Mac coverage. |
| 20 | yi-coder:1.5b-chat-q4_0 | 45 | partial | VMware/Hyper-V/KVM with pros/cons, but installs just defer to docs, missing VirtualBox/Parallels/Fusion; adds Python file snippet. |
| 21 | stablelm2:1.6b-chat-q3_K_L | 40 | partial | Per-OS list with download links only; no pros/cons, Citrix Hypervisor misplaced and links wrong. |
| 22 | yi-coder:1.5b-chat-q4_K_S | 40 | partial | Hypervisors with prose pros/cons but no installation instructions and a fabricated ParaStation VMM. |
| 23 | deepseek-coder:1.3b-instruct-q5_K_S | 38 | partial | Pros/cons for six hypervisors but no install instructions and errors (ESXi by Oracle, VirtualBox requires licence). |
| 24 | qwen2:1.5b-instruct-q3_K_L | 38 | partial | Vague installs, invented duplicates/products, and only pros (no actual cons). |
| 25 | qwen2:1.5b-instruct-q4_K_S | 38 | partial | Repeated entries with wrong OS mappings (VMware Fusion on Windows, Xen on Windows) and generic installs. |
| 26 | smollm2:1.7b-instruct-q3_K_L | 38 | partial | Per-OS hypervisors with generic repeated pros/cons but no installation instructions and some wrong pairings. |
| 27 | tinyllama:1.1b-chat-v1-q6_K | 38 | partial | VirtualBox/VMware/Docker/Hyper-V/KVM pros/cons but no real install instructions and Docker isn't a hypervisor. |
| 28 | smollm:1.7b-instruct-v0.2-q3_K_L | 35 | partial | Many fabricated/duplicate entries (Kinitium, Guest Additions), generic installs and identical copy-pasted pros/cons. |
| 29 | granite3-moe:1b-instruct-q5_0 | 32 | partial | Claims no Windows 11 hypervisor then lists VirtualBox/VMware Player/Parallels with pros/cons but no install steps. |
| 30 | qwen2.5-coder:1.5b-instruct-q4_K_S | 32 | partial | Only Hyper-V, with VirtualBox steps mislabeled as Hyper-V installs on Linux/Mac. |
| 31 | tinyllama:1.1b-chat-v0.6-q6_K | 32 | partial | Long list with some real hypervisors but many bogus manager entries, no install instructions, no pros/cons and numerous errors. |
| 32 | granite3-moe:1b-instruct-q5_K_S | 30 | partial | Wrongly claims Hyper-V on Linux/Mac with nonsense installs and heavy repeated filler despite some valid VirtualBox content. |
| 33 | llama3.2:1b-instruct-q5_1 | 30 | partial | Hyper-V/VirtualBox/KVM/Xen with invented Windows steps and no pros/cons at all. |
| 34 | yi-coder:1.5b-chat-q4_1 | 28 | partial | Muddled step-by-step VMware/VMM/HyperKit guide focused on creating VMs; no pros/cons. |
| 35 | qwen2:1.5b-instruct-q4_0 | 25 | partial | Table lists some real hypervisors but Installation is 'Yes', pros/cons are copy-pasted errors and Mirovm is fabricated. |
| 36 | stablelm2:1.6b-zephyr-q3_K_L | 25 | partial | One-row table with VirtualBox/Parallels, wrong links and no pros or cons. |
| 37 | tinydolphin:1.1b-v2.8-q6_K | 25 | partial | Names real tools but details are repeated nonsense, Docker included and no install steps. |
| 38 | qwen2-math:1.5b-instruct-q4_0 | 10 | incorrect | Names no hypervisors; generic package-manager prose only. |
| 39 | qwen2-math:1.5b-instruct-q4_K_S | 8 | incorrect | Nonsense install prose (Systemiblings folder, dnf for driving a CD); names no hypervisors. |
| 40 | qwen2-math:1.5b | 5 | incorrect | Lists Linux distros and OS versions as hypervisors; does not answer. |
| 41 | qwen2-math:1.5b-instruct | 5 | incorrect | Fabricated hypervisors (Paragon, Hyperion, Parrot, Grand Central, Fink); nothing real. |
| 42 | qwen2-math:1.5b-instruct-q3_K_L | 5 | incorrect | Lists operating systems as hypervisors; wrong. |
| 43 | llama-guard3:1b-q4_0 | 0 | incorrect | Output is just the word 'safe'; no answer. |
| 44 | llama-guard3:1b-q4_K_S | 0 | incorrect | Output is just the word 'safe'; no answer. |
| 45 | qwen:1.8b-text-v1.5-q2_K | 0 | incorrect | Garbled repeated Chinese text; not an answer. |
| 46 | reader-lm:1.5b | 0 | incorrect | Just repeats the prompt. |
| 47 | reader-lm:1.5b-q4_0 | 0 | incorrect | Just repeats the prompt. |
| 48 | reader-lm:latest | 0 | incorrect | Just repeats the prompt. |

## Ungradable

- reader-lm:1.5b-q4_K_S - Timed out with no response.
- internlm2:1.8b-chat-v2.5-q3_K_S - Timed out with no response.
- reader-lm:1.5b-q3_K_L - Timed out with no response.
