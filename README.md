# Dirts-AI — ai-vm-framework branch: VM and hypervisor guides

This branch holds hypervisor comparison notes and per-hypervisor installation
guides for Windows 11, Linux, and macOS hosts. The guides were measured on the
machine documented in `vm-guides/README.txt` (Windows 11 Pro 26H2, Ryzen 9
7940HS, 91.8 GB RAM, Radeon 780M integrated GPU) on 2026-12-12; other machines
may differ.

## Repository branches

| Branch | What it holds |
| --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository overview: roadmap, branch map, and how the branches fit together |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Grading workflow (`evaluate-results.py`) plus the shared model-management helpers |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test toolbox: model updates, verification, test planning, grading updates, omit pruning, portable bundle |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparison guides and per-hypervisor VM setup guides |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for the Finder local file-index/search tool (planning only) |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | `ai-results/` benchmark output archive and `grading.txt` model ranking |

## Start here

Read these host comparison files first:

| File | Covers |
| --- | --- |
| `W11-vm.txt` | Windows 11 hosts: Hyper-V, VMware Workstation Pro, VirtualBox, QEMU/WHPX, Windows Sandbox, Multipass, Vagrant, Docker Desktop, and off-host options |
| `Linux-vm.txt` | Linux hosts: KVM/QEMU/libvirt, Proxmox VE, Incus/LXD, VirtualBox/VMware, Firecracker/Cloud Hypervisor, Multipass, and others |
| `Mac-vm.txt` | macOS hosts: Apple Virtualization/Hypervisor frameworks, Parallels, VMware Fusion, UTM/QEMU, and Apple Silicon vs Intel constraints |

Each note includes the Type 1/Type 2 split, pros and cons, quick picks, and
licensing caveats.

## VM guides

`vm-guides/README.txt` is the index. Each hypervisor folder contains:

- `gotcha.txt` — what actually works on the measured host, its traps, and a difficulty verdict
- `steps-to-install.txt` — ordered install and guest setup procedure
- `install.bat` — self-elevating Windows helper that installs/enables prerequisites without silently rebooting

Folders: `hyper-v`, `vmware-workstation-pro`, `virtualbox`, `multipass`,
`docker-desktop`, `vagrant`, `qemu-whpx`, and `windows-sandbox`.

Extra Hyper-V material under `vm-guides/hyper-v/`: `guest-windows11.txt`,
`guest-linux.txt`, `guest-mac.txt`, `install-lcos.txt`, `enable-hyperv.bat`,
`fix-win11-boot.bat` / `.ps1`, `vm-resize-notes.txt`, `where-to-put-isos.txt`,
`networking-on-off.txt`, and `steps-to-install.txt`.

Cross-cutting reference: `vm-guides/host-network-audit.txt` lists what each
installer does to host networking and how to disable vendor adapters.

## Networking policy

Guides create guests with **no network adapter**; attach or disconnect one
explicitly after install:

```powershell
Add-VMNetworkAdapter -VMName <name> -SwitchName "Default Switch"
Disconnect-VMNetworkAdapter -VMName <name>
```

No guide creates a virtual switch or binds a host adapter itself. Read
`gotcha.txt` before installing; the host state (VBS/HVCI hypervisor already
running, no discrete GPU) changes which hypervisors work well.

## Also on this branch

The branch also carries the shared Ollama benchmark runners and
model-management helpers (`get-updates`, `pull-ollama-models`,
`verify-ollama-models`, etc.) and their `docs/`, inherited from the common
base. They are not the focus of these VM guides.
