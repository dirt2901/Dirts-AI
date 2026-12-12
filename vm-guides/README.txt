VM GUIDES - one folder per hypervisor listed in W11-vm.txt
==========================================================
Generated: 2026-12-12
Target   : the machine this folder lives on, measured 2026-12-12


THIS MACHINE (measured, not assumed)
------------------------------------
  OS           : Windows 11 Pro, 26H2, build 26300, x64
  Hardware     : GEEKOM A7 Max mini PC
  CPU          : AMD Ryzen 9 7940HS, 8 cores / 16 threads
  GPU          : Radeon 780M integrated (no discrete card)
  RAM          : 91.8 GB usable (96 GB installed)
  System disk  : MSI M480 PRO 4 TB NVMe, 2.1 TB free on C:
  Network      : 2.5 GbE ethernet + Tailscale
  Package mgr  : winget 1.30.320 available

  Virtualisation state RIGHT NOW:
    - Microsoft hypervisor IS running (HypervisorPresent = True, VBS/HVCI Running)
    - Hyper-V role            : disabled
    - Virtual Machine Platform: disabled
    - Windows Hypervisor Platform (WHPX): disabled
    - Windows Sandbox         : disabled
    - WSL                     : disabled

  That combination is the single most important fact on this page. The hypervisor
  is already loaded because Memory Integrity (VBS/HVCI) uses it, even though the
  Hyper-V management features are off. Any Type 2 hypervisor therefore cannot get
  exclusive AMD-V, and WHPX is not enabled to give it a fallback. See each
  gotcha.txt for what that means for that specific product.


WHAT IS IN HERE
---------------
  Each folder holds exactly three files:

    install.bat         Run this. It self-elevates, checks state, installs or enables
                        what is needed, and never reboots without telling you.
    steps-to-install.txt Ordered procedure, including the guest OS and how to verify.
    gotcha.txt          How easy this actually is ON THIS MACHINE, the specific
                        traps, and a verdict. Read before installing.

  And two cross-cutting files:

    host-network-audit.txt   What every script here does (and does not do) to host
                             networking, with the commands to undo vendor adapters.
    hyper-v\networking-on-off.txt
                             Guest networking policy: guests are created with NO
                             network adapter and you enable it after install.


NETWORKING POLICY (applies to every guide in here)
--------------------------------------------------
  Guests are created with no network adapter. They install offline and cannot reach
  your LAN, the internet or Tailscale until you attach one. Enabling it later is one
  command:

      Add-VMNetworkAdapter -VMName <name> -SwitchName "Default Switch"

  Turning it off again is another:
      Disconnect-VMNetworkAdapter -VMName <name>

  No script in this folder creates a virtual switch or binds a host adapter. The
  vendor installers for VMware, VirtualBox, Multipass and Docker Desktop do add
  adapters of their own - host-network-audit.txt lists them all and how to disable
  them.


DIFFICULTY ON THIS MACHINE (1 = trivial, 5 = an evening)
--------------------------------------------------------
  windows-sandbox        1   Ten minutes, one reboot, nothing to tune.
  hyper-v                2   Feature enable + reboot. The hypervisor is already up.
  multipass              2   Easy, but only after Hyper-V exists as a feature.
  docker-desktop         2   Easy install; WSL2 feature + reboot needed.
  vmware-workstation-pro 3   Install is easy, the Broadcom download is the friction.
  vagrant                3   Trivial tool, but it inherits its provider's problems.
  virtualbox             4   Will likely install fine and then refuse to start a VM
                             until you resolve the VBS/WHPX conflict.
  qemu-whpx              5   No GUI, three separate downloads, manual firmware/TPM.

  Rough time budget: Hyper-V 10 min, Sandbox 10 min, Multipass 15 min, Docker 20 min,
  Vagrant 15 min, VMware 15 min plus download approval, VirtualBox 20 min plus a
  conflict decision, QEMU 60-90 min.


HOW TO USE
----------
  1. Read gotcha.txt first. It tells you whether the rest is worth your time.
  2. Right-click install.bat, Run as administrator (it will re-launch itself elevated
     if you forget, but starting correctly is less confusing).
  3. Follow steps-to-install.txt in order.
  4. Do not enable two Type 2 hypervisors' acceleration paths at once and then
     wonder why one is slow. On this machine the state you choose is the state you
     get: Hyper-V/WHPX on (slower Type 2, WSL2 and Docker work) or Hyper-V/WHPX off
     (faster VirtualBox, no WSL2/Docker/WSL-backed tools).


NOT INCLUDED, AND WHY
---------------------
  Proxmox VE         A bare-metal appliance. Installing it erases Windows on this
                     box. It is not a Windows 11 application.
  Windows 365 / AVD  Cloud PCs. Nothing to install locally; needs a subscription.
  Bochs / 86Box / PCem
                     Legacy emulators. They run Windows 95-era guests, not Windows 11,
                     and are thousands of times too slow for one.
  Windows Sandbox is included even though it is a disposable VM rather than a VM
  manager, because W11-vm.txt lists it as its own option.


A NOTE ON THE .bat FILES
------------------------
  These are ordinary batch scripts with no obfuscation. Open them in Notepad and
  read them - they are short. They use winget where a reliable package ID exists,
  DISM for Windows features, and open the vendor page where the vendor controls the
  download. None of them downloads and runs an unknown executable silently, and
  none of them reboots your machine.
