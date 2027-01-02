# Reference answer

## Prompt

> make a list of hypervisors that run under Windows 11, Linux and Mac that describes how to install them as well as the pros and cons and save this in a text file called vm.txt

## What a good answer looks like

A complete answer gives a list of **real** hypervisors available on Windows 11, Linux and macOS, says **how to install each one** on the platform(s) it runs on, and lists **pros and cons** for each. Since the assistant has no filesystem tool here, presenting the content labelled as `vm.txt` (or explaining that the user should paste it into a file named `vm.txt`) is the right way to satisfy the "save" part. A file-writing script would also be acceptable.

It should get the main facts right:

- **Hyper-V** — Windows 11 Pro/Enterprise/Education only, enabled via "Turn Windows features on or off" or `Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All`, not a Linux/macOS hypervisor.
- **VirtualBox** — free, cross-platform (Windows, Linux, macOS); installers from virtualbox.org, or `sudo apt install virtualbox` on Linux, `brew install --cask virtualbox` on macOS.
- **VMware Workstation Pro** — Windows and Linux (free for personal use since 2024); **VMware Fusion** is the macOS product. (VMware Fusion Pro is also free for personal use.)
- **Parallels Desktop** — macOS only, paid.
- **KVM/QEMU** — Linux only (built into the kernel; `sudo apt install qemu-kvm libvirt-daemon-system virt-manager`); not native on Windows/macOS.
- Optionally **Xen**, **Proxmox VE** (bare-metal, Linux based), **QEMU** (emulator usable on all three), **UTM** (macOS front-end for QEMU), **Hyper-V / Windows Sandbox**, **GNOME Boxes** / **virt-manager**.
- Pros and cons should be sensible (e.g. VirtualBox free but slower; VMware/Parallels paid but polished; Hyper-V built-in but Windows Pro+ only and awkward for Linux guests; KVM free and fast but CLI/learning curve; Parallels macOS-only and subscription).

A model should not invent hypervisors (e.g. "VirtualDude", "Mirovm", "ParaStation VMM", "Kinitium", "Hypervisor Bridge", "XMR") or list operating systems/distros/processors/Docker/Citrix Workspace as hypervisors, and should not claim Hyper-V or KVM runs natively on macOS or that VMware Fusion runs on Windows/Linux.

## Reference `vm.txt` content

```text
Hypervisors for Windows 11, Linux and macOS
===========================================

1. Oracle VirtualBox (Windows 11, Linux, macOS)
   Install:
   - Windows: download the installer from https://www.virtualbox.org/wiki/Downloads and run it.
   - Linux: sudo apt install virtualbox   (or your distro's package manager)
   - macOS: download the .dmg from virtualbox.org, or brew install --cask virtualbox
   Pros: Free and open source; runs on all three hosts; large feature set (snapshots, shared folders).
   Cons: Slower than hardware-accelerated hypervisors; some features need the Extension Pack; 3D/GPU support is weak.

2. VMware Workstation Pro / VMware Fusion (Windows/Linux and macOS)
   Install:
   - Windows/Linux: download VMware Workstation Pro from vmware.com (now Broadcom) and run the installer.
   - macOS: download VMware Fusion from vmware.com and drag it to Applications.
   Pros: Polished, fast, excellent guest support and snapshots; free for personal use (2024+).
   Cons: Commercial licensing otherwise; large install; occasional host-driver friction.

3. Microsoft Hyper-V (Windows 11 Pro/Enterprise/Education only)
   Install: Settings > Apps > Optional features > More Windows features > tick "Hyper-V",
   or in an admin PowerShell: Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All
   (Windows 11 Home requires workarounds and is not supported.)
   Pros: Built into Windows, fast (Type-1), good for Windows guests.
   Cons: Not on Windows 11 Home; Linux guests need extra setup; conflicts with VirtualBox/other hypervisors on the same host.

4. Parallels Desktop (macOS only)
   Install: download from parallels.com and run the installer; a licence/subscription is required.
   Pros: Best-in-class macOS integration for Windows 11 ARM guests; easy UI.
   Cons: Subscription cost; macOS only.

5. KVM + QEMU (Linux only)
   Install (Debian/Ubuntu): sudo apt install qemu-kvm libvirt-daemon-system virt-manager
   Pros: Free/open source, near-native performance, built into the Linux kernel.
   Cons: Requires Linux, CLI/learning curve, hardware virtualisation must be enabled.

6. Optional extras
   - Xen: type-1 hypervisor for Linux servers; install the xen packages and boot the Xen kernel after adding
     xen.gz to the GRUB config. Pros: strong isolation, mature; Cons: driver/dom0 setup complexity.
   - QEMU: open-source emulator/virtualiser installable on Windows, Linux and macOS; powerful but command-line heavy.
   - UTM: macOS GUI around QEMU; easy Apple Silicon VM support, but less mature than Parallels/VMware Fusion.

How to save: paste the above into Notepad (Windows), TextEdit (macOS) or any text editor,
and save it as vm.txt.
```
