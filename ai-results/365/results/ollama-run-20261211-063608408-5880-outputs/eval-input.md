# Evaluation input - ai-results/365/results/ollama-run-20261211-063608408-5880-outputs

Prepared 2026-12-13T17:58:39 by evaluate-results.py.

- Run folder: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261211-063608408-5880-outputs`
- Prompt file: `C:\Users\dirt\projects\results\ai-results\365\results\ollama-run-20261211-063608408-5880-outputs\prompt.txt`
- Models listed: 37 (37 with output, 0 without)
- Scores go to `eval-grades.csv` and the report to `eval-report.md`.

## Prompt (verbatim)

```text
make a plan to find the cause of a reboot on Windows 11
```

## How to grade this run

Read the prompt, write the reference answer you would want (save it to
`eval-template.md`), then score every model below 0-100 for correctness against it:

| verdict | when |
|---|---|
| correct | answers the prompt fully and accurately |
| partial | right direction, but incomplete, vague or with a real error |
| incorrect | wrong, off-topic, refuses, or fails the task |
| ungradable | no usable output, or the model errored |

Write `eval-grades.csv` with the columns: model, score, verdict, reason.
Then run: `evaluate-results.py --run <this folder> --check --report`

Notes for the grader:

- A short answer can be right: a 23-byte `--- response --- 42` scores full marks.
- Judge the answer, not the length, the speed or the model size.
- An empty thinking section is not a failure; the response is what counts.

## Model outputs (37)

---

### Model 01
`status=ok, words=815`

```text
Here’s a structured plan to diagnose the cause of unexpected reboots on **Windows 11**. Follow these steps systematically to identify the root cause:

---

### **Step 1: Check System Logs via Event Viewer**
1. **Open Event Viewer**:
   - Press `Win + R`, type `eventvwr.msc`, and press Enter.
2. **Analyze System Logs**:
   - Expand **Windows Logs > System**.
   - Look for events around the time of the reboot. Focus on:
     - **Event ID 6006**: "The Event Log service was stopped" (normal shutdown).
     - **Event ID 6008**: "The system unexpectedly shut down" (unexpected reboot).
     - **Event ID 41**: "The previous system shutdown was unexpected" (system crash).
   - Double-click events to view details like error codes or the source of the issue.
3. **Check System Failure Logs**:
   - Navigate to **Windows Logs > System** and filter for **Event ID 6008** or **41**.
   - If **Event ID 41** appears, check the **Problem Events** under **Windows Logs > Application** for more context.

---

### **Step 2: Analyze Crash Dumps (if applicable)**
1. **Locate Memory Dumps**:
   - Go to `C:\Windows\Minidump` or the path specified in:
     - **Control Panel > System > Advanced system settings > Startup and Recovery > Settings**.
2. **Use Windows Debugger (WinDbg)**:
   - Download [WinDbg from Microsoft](https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/).
   - Open the `.dmp` file in WinDbg to analyze crash causes (e.g., driver conflicts, kernel errors).

---

### **Step 3: Check for Software/Driver Issues**
1. **Review Recent Changes**:
   - Uninstall recent software or drivers that might conflict with the system.
   - Use **Settings > System > Recovery > Advanced startup** to boot into **Safe Mode** and test if reboots stop.
2. **Update/Reinstall Drivers**:
   - Open **Device Manager** (`Win + X > Device Manager`).
   - Update drivers for critical components (e.g., GPU, chipset, network adapters).
   - Look for devices with a yellow exclamation mark.
3. **Check for Corrupted System Files**:
   - Open Command Prompt as Admin and run:
     ```
     sfc /scannow
     dism /online /cleanup-image /restorehealth
     ```

---

### **Step 4: Investigate Hardware Issues**
1. **Monitor Temperatures**:
   - Use tools like **HWMonitor** or **Core Temp** to check for overheating (CPU/GPU).
   - Clean dust from vents and ensure proper cooling.
2. **Test Power Supply (PSU)**:
   - Use a **PSU tester** or multimeter to check for failing power supply.
   - Replace if necessary.
3. **Check Disk Health**:
   - Run `chkdsk /f /r` in Command Prompt (schedule on next reboot).
   - Use tools like **CrystalDiskInfo** to check for SMART errors (disk failure).
4. **RAM Diagnostics**:
   - Run **Windows Memory Diagnostic** (`Win + R > mdsched.exe`) to test for faulty RAM.

---

### **Step 5: Review Power Settings**
1. **Check Power Plan Settings**:
   - Go to **Control Panel > Power Options**.
   - Ensure the power plan is not set to **Hibernate** or **Sleep** too quickly.
2. **Disable Fast Startup**:
   - In **Control Panel > Power Options > Choose what the power buttons do**, uncheck **Turn on fast startup**.

---

### **Step 6: Check for Windows Update Issues**
1. **Review Update History**:
   - Go to **Settings > System > Recovery > Windows Update history**.
   - Uninstall recent updates if they coincide with the reboots.
2. **Reset Windows Update Components**:
   - Follow Microsoft’s guide to [reset Windows Update](https://support.microsoft.com/en-us/topic/fix-problems-that-block-programs-from-being-installed-or-removed-cca7d1b6-65a9-3381-3d3a-9c3c9b8c3f90).

---

### **Step 7: Scan for Malware**
1. **Run Full System Scan**:
   - Use **Windows Defender Antivirus** or a trusted third-party tool.
2. **Check Task Manager**:
   - Look for suspicious processes using high CPU or memory.

---

### **Step 8: Update BIOS/UEFI Firmware**
1. **Check for BIOS Updates**:
   - Visit your motherboard/laptop manufacturer’s website for the latest firmware.
   - Ensure the system is in **UEFI mode** and **Secure Boot** is enabled (if required).

---

### **Step 9: Test with Clean Boot**
1. **Perform Clean Boot**:
   - Press `Win + R`, type `msconfig`, and go to the **Services** tab.
   - Check **Hide all Microsoft services**, then disable all other services.
   - Restart and see if reboots stop. If resolved, re-enable services incrementally to identify the culprit.

---

### **Step 10: Consider a Clean Windows Installation**
If all else fails:
1. **Backup Data**.
2. **Reset or Reinstall Windows**:
   - Use **Settings > System > Recovery > Reset this PC**.
   - Alternatively, perform a **clean install** of Windows 11.

---

### **Common Causes to Prioritize**
| Cause               | Diagnostic Tools/Steps                          |
|---------------------|-------------------------------------------------|
| **Overheating**      | HWMonitor, BIOS thermal settings                |
| **Power Supply**     | PSU tester, Event Viewer logs                   |
| **Disk Failure**     | chkdsk, CrystalDiskInfo                         |
| **Driver Conflicts** | Device Manager, WinDbg crash dump analysis      |
| **Windows Updates**  | Update history, System File Checker (sfc)       |

---

### **Final Notes**
- **Document Events**: Keep a log of reboots, error messages, and steps taken.
- **Backup Data**: Before making major changes (e.g., BIOS update, clean install), back up critical data.
- **Contact Support**: If the issue persists, consult your hardware manufacturer or a professional technician.

By following this plan, you should be able to isolate and resolve the cause of the reboots.
```

---

### Model 02
`status=ok, words=463`

```text
Here is a comprehensive plan for diagnosing and fixing a reboot on **Windows 11**. This guide covers the most common causes of system restarts in Windows 11 environments.

### Step 1: Verify System Status & Connection
**Goal:** Ensure the machine has power or connectivity before troubleshooting further.
*   **Check Power:** Is your computer turned on, and is the battery/charging port working?
*   **Check Connectivity:** Is the Wi-Fi, Ethernet, or USB cable connected?
*   **System Check:** Run `Powercfg /Restore` to reset system power states (if possible).

### Step 2: Update Drivers & Maintenance (Windows 11 Specific)
**Goal:** Ensure drivers are stable and up-to-date.
*   **Update Hardware/Software:** Install the latest driver or update Windows updates for the system's firmware.
*   **Device Manager:** Open Device Manager, right-click the device name, then click "Driver Update". This is often the first step to clearing a reboot caused by corrupted drivers.
*   **Power Plan:** If your computer is plugged in and on, change Power Mode from "Standard" to "Automated" or "High Performance" (if available).

### Step 3: Run Malware & System Health Check
**Goal:** Rule out software corruption or infection.
*   **Antivirus Scan:** Use your antivirus suite (e.g., Bitdefender, McAfee) to scan for malware that may trigger a system crash.
*   **System Restore / Reinstall:** If the machine has been running for some time but is booting unexpectedly, use `winreinstall.exe` or `system restore`.

### Step 4: BIOS & Hardware Diagnostics
**Goal:** This addresses the most common cause of Windows 11 reboot—hardware failures.
*   **BIOS/UEFI Settings:** Check if your computer's BIOS settings have changed (power states, hardware options). Look for settings related to "Power Management" or "Hardware Support."
*   **Hardware Diagnostics:** Use tools like `diagnostics` on Windows to check if the PC is working correctly.
    *   Run: `chkdsk /f /r /v` (to fix corruption)
    *   Check for "Error 0x00 or Error 0x81" in the BIOS log.

### Step 5: System Reset Options (If Data is At Risk)
**Goal:** Recover files if the issue persists despite the above checks.
*   **Windows Update:** Run `system update` to see if your PC has crashed due to an update failure.
*   **Safe Mode:** Use `safeboot` to try a system start in safe mode, which sometimes bypasses driver issues.

### Step 6: Final Troubleshooting
**Goal:** Resolve the specific reboot error.
*   **Restarted Computer:** If it's just a temporary glitch, simply restart the machine and wait for it to boot again.
*   **Recovery Environment:** Run `recovery` or `bootrecovery` (if available) in recovery mode.
*   **Hardware Repair:** If the above steps fail, contact your system support or have your hardware repaired by a professional technician.

### Disclaimer
If you are unsure whether to proceed with these steps, please consult official Microsoft documentation or seek advice from a certified IT technician before attempting any modifications or troubleshooting methods.
```

---

### Model 03
`status=ok, words=787`

```text
Certainly! Troubleshooting a system reboot on Windows 11 can be methodical. Here’s a step-by-step plan to help you identify the cause:

### Step 1: Review Event Viewer
1. **Open Event Viewer**:
   - Press `Win + R`, type `eventvwr`, and press Enter.
   - Navigate to `Windows Logs > System`.

2. **Filter for Reboots**:
   - Click on `Filter Current Log` on the right.
   - Set `Event ID` to `6005` (System Boot) and `6006` (System Shutdown).
   - Click `OK` to apply the filter.

3. **Analyze Logs**:
   - Look for any patterns or entries around the time of the reboot.
   - Note any recent changes or updates that occurred before the reboots started.

### Step 2: Check for Automatic Updates
1. **Open Settings**:
   - Press `Win + I` to open Settings.
   - Navigate to `Windows Update`.

2. **Check Update History**:
   - Click on `Update history`.
   - Look for any recent updates that were installed.

3. **Disable Automatic Updates (Temporarily)**:
   - If you suspect an update is causing the issue, you can try disabling automatic updates to see if the problem persists.
   - Go back to `Windows Update` in Settings.
   - Click on `Advanced options`.
   - Turn off `Pause updates` and set a date far in the future.

### Step 3: Examine Startup Programs
1. **Open Task Manager**:
   - Press `Ctrl + Shift + Esc` to open Task Manager.
   - Go to the `Startup` tab.

2. **Disable Startup Programs**:
   - Temporarily disable non-essential startup programs to see if one of them is causing the reboot.
   - Restart your computer and monitor for reboots.

### Step 4: Run Memory Diagnostic Tool
1. **Open Settings**:
   - Press `Win + I` to open Settings.
   - Navigate to `System > About`.

2. **Run Memory Diagnostic**:
   - Click on `Other Windows settings`.
   - Go to `Troubleshoot > Hardware & Sound > Memory & Caching`.
   - Click `Run the troubleshooter`.

### Step 5: Check for Hardware Issues
1. **Test Hard Drive**:
   - Use Windows built-in tools to check the health of your hard drive.
   - Open Command Prompt as Administrator and type `chkdsk /f /r` and press Enter.
   - Restart your computer and let `chkdsk` run during the boot process.

2. **Test RAM**:
   - Download and run a third-party memory diagnostic tool like MemTest86+.

3. **Inspect Overheating**:
   - Use a tool like HWMonitor to check your CPU and GPU temperatures.
   - Ensure your cooling system is functioning properly and that your computer is not overheating.

### Step 6: Scan for Malware
1. **Open Windows Security**:
   - Press `Win + I` to open Settings.
   - Navigate to `Update & Security > Windows Security`.

2. **Run a Full Scan**:
   - Click on `Virus & threat protection`.
   - Under `Virus & threat protection settings`, click `Run a full scan`.

3. **Check for Malicious Software**:
   - Look for any suspicious programs or threats that were found and take appropriate action.

### Step 7: Check for Blue Screen of Death (BSOD) Dumps
1. **Open Advanced System Settings**:
   - Press `Win + R`, type `sysdm.cpl`, and press Enter.
   - Go to the `Advanced` tab.
   - Click on `Startup and Recovery`.

2. **Enable Memory Dump**:
   - Under `Write debugging information`, select `Small memory dump (256 KB)` or `Kernel memory dump` for more detailed information.
   - Click `OK`.

3. **Locate Memory Dump Files**:
   - Open File Explorer and go to `C:\Windows\Minidump`.
   - Check for any `.dmp` files that were created around the time of the reboot.

4. **Analyze Memory Dumps**:
   - Use a tool like `WhoCrashed` to analyze the memory dumps and identify the cause of the crash.

### Step 8: Review System Logs for Errors
1. **Open Event Viewer**:
   - Press `Win + R`, type `eventvwr`, and press Enter.
   - Navigate to `Windows Logs > System`.

2. **Filter for Errors**:
   - Click on `Filter Current Log` on the right.
   - Set `Level` to `Error`.
   - Click `OK` to apply the filter.

3. **Analyze Errors**:
   - Look for any recurring errors that occur around the time of the reboot.
   - Note any specific drivers or services mentioned in the error logs.

### Step 9: Revert System Changes
1. **Create a System Restore Point**:
   - Press `Win + S`, type `Create a restore point`, and press Enter.
   - Follow the prompts to create a restore point.

2. **System Restore**:
   - If you suspect recent changes are causing the issue, use System Restore to revert to a previous state.
   - Press `Win + S`, type `System Restore`, and press Enter.
   - Follow the prompts to select a restore point and complete the process.

By following these steps, you should be able to identify the cause of the reboots on your Windows 11 system. If the issue persists, you may need to consider seeking assistance from a professional technician.
```

---

### Model 04
`status=ok, words=627`

```text
To identify the cause of a reboot on **Windows 11**, follow this structured plan. Reboots can be caused by software, hardware, or system configuration issues. Here’s how to systematically troubleshoot:

---

### **1. Check System Logs (Event Viewer)**
- **Location**:  
  `Start > Event Viewer` (or `control panel > administrative tools > event viewer`).
- **Look for Errors**:  
  - Filter events by **"System"** or **"Application"** logs.  
  - Search for errors like **"Power plan changed"**, **"Driver error"**, **"System halted"**, or **"Power management"**.  
  - Example:  
    - **"Power plan changed"** might indicate a power-saving setting.  
    - **"Driver error"** could point to a faulty driver.  

---

### **2. Check Power Settings**
- **Steps**:  
  - Go to **Settings > System > Power & sleep**.  
  - Ensure the power plan is set to a mode that doesn’t cause reboots (e.g., **"Balanced"** or **"High performance"**).  
  - Check **Battery** settings:  
    - If the battery is low, the system might reboot to save power.  
    - Disable **"Start up power saving"** if enabled.  

---

### **3. Verify System Files**
- **Tools**:  
  - Run **sfc /scannow** (System File Checker) to scan for corrupted system files.  
  - Run **DISM /Online /Cleanup-Image /RestoreHealth** to repair the image.  
  - Use **chkdsk** to check for disk errors:  
    ```cmd
    chkdsk C: /f /r
    ```

---

### **4. Check for Hardware Issues**
- **Steps**:  
  - Monitor **system temperatures** using **HWMonitor** or **CrystalDiskInfo**.  
  - Check for **overheating** (e.g., if the CPU or GPU is frequently throttled).  
  - Test hardware components (e.g., GPU, RAM, SSD) with diagnostic tools like **MemTest86** or **Windows Memory Diagnostic**.  

---

### **5. Review Power Plan and Settings**
- **Steps**:  
  - Go to **Settings > System > Power & sleep**.  
  - Ensure the power plan is not set to **"Power saving"** or **"High performance"**.  
  - Check if the system is using **"Battery"** mode, which may trigger reboots.  

---

### **6. Check for Software Conflicts**
- **Steps**:  
  - Uninstall or update recently installed software (e.g., drivers, apps).  
  - Check for **driver conflicts** using **Device Manager** (look for drivers with a yellow exclamation mark).  
  - Disable unnecessary startup programs using **msconfig** (Start > Run > msconfig > Startup).  

---

### **7. Check System Restore Points**
- **Steps**:  
  - Go to **Settings > System > System history**.  
  - Look for a restore point that occurred before the reboot.  
  - If the system was restored to a previous state, it might be the cause.  

---

### **8. Test with a Clean Boot**
- **Steps**:  
  - Boot into **Safe Mode** (press **F8** or **Shift + F8**).  
  - If the system reboots only in Safe Mode, a third-party application (e.g., antivirus, hardware driver) is likely the cause.  

---

### **9. Check for System Updates**
- **Steps**:  
  - Go to **Settings > Update & Security > Windows Update**.  
  - Ensure all updates are installed.  
  - Sometimes, a pending update can cause unexpected reboots.  

---

### **10. Seek Professional Help**
- If the issue persists after trying the above steps, consider:  
  - Running **Windows Debug Tools** (e.g., **WinDbg**).  
  - Using **System File Checker** with **/scannow** and **/x** to scan all system files.  
  - Consulting a **tech support** professional for hardware diagnostics.  

---

### **Summary**
| Step | Action |
|------|---------|
| 1 | Check Event Viewer for errors. |
| 2 | Verify Power Settings and Battery. |
| 3 | Run System File Checker and CHKDSK. |
| 4 | Test Hardware (CPU/GPU/SSD). |
| 5 | Review Power Plan and Settings. |
| 6 | Check for Software Conflicts. |
| 7 | Look for System Restore Points. |
| 8 | Try Safe Mode. |
| 9 | Update Windows and drivers. |
| 10 | Seek professional help if needed. |

By following these steps, you can isolate the cause of the reboot and resolve it efficiently.
```

---

### Model 05
`status=ok, words=741`

```text
To diagnose unexpected reboots on Windows 11, follow this structured approach. Start with **basic checks** and **logs**, then move to **advanced troubleshooting** and **driver analysis**. Here's a plan:

---

### **Step 1: Initial Checks**
1. **Check for Recent Updates**  
   - Open **Settings > Windows Update** and review installed updates.  
   - Look for updates released around the time of the reboots (e.g., KB5046552 or similar).  
   - Disable automatic updates temporarily to prevent further restarts.

2. **Verify Power Settings**  
   - Go to **Settings > System > Power & sleep**.  
   - Ensure **Automatic updates** is enabled and not set to an aggressive schedule.  
   - Check if the system is configured to restart on battery critically low (laptops).

3. **Check for Overheating**  
   - Use Task Manager (**Ctrl+Shift+Esc**) to monitor CPU/GPU temperatures.  
   - Clean dust from cooling fans and vents.  
   - Monitor temperatures during boot or under load (e.g., gaming).

---

### **Step 2: Analyze System Logs**
1. **Open Event Viewer**  
   - Press **Win + R**, type `eventvwr`, and press Enter.  
   - Navigate to **Windows Logs > System** and **Windows Logs > Application**.

2. **Filter for Reboot-Related Events**  
   - In **System**, filter for **event ID 6006** (system shutdown) and **event ID 1074** (critical system error).  
   - In **Application**, check for app crashes or errors (e.g., event ID 1009, 1010).

3. **Look for BSOD (Blue Screen of Death)**  
   - Check **System** logs for **event ID 41** (kernel-mode crash).  
   - If a BSOD occurred, note the stop code (e.g., `CRITICAL_PROCESS_DIED`) and search online.

---

### **Step 3: Hardware Diagnostics**
1. **Test Memory**  
   - Run **Windows Memory Diagnostic**:  
     - Search for "Windows Memory Diagnostic" in Settings.  
     - Select **Restart now and check for problems**.

2. **Check Disk Health**  
   - Open **Disk Health** in Task Manager:  
     - Press **Ctrl+Shift+Esc**, go to **Performance > Open Services or Disk**.  
   - Use `chkdsk /f` in Command Prompt (Admin) to scan for errors:  
     ```cmd
     chkdsk /f
     ```  
   - Replace failing drives (HDDs are more prone to failure).

3. **Monitor Temperatures**  
   - Use tools like **HWMonitor** or **SpeedFan** to track hardware temps.  
   - Check for thermal throttling or shutdowns in Task Manager.

---

### **Step 4: Advanced Troubleshooting**
1. **Run System File Checker**  
   - Open Command Prompt (Admin) and execute:  
     ```cmd
     sfc /scannow
     ```  
   - Repair with **DISM**:  
     ```cmd
     dism /online /cleanup-image /restorehealth
     ```

2. **Check for Pending Reboots**  
   - Run this in PowerShell:  
     ```powershell
     (Get-WmiObject Win32_OperatingSystem).LastRebootReason
     ```  
   - Look for pending updates or services requiring restart.

3. **Boot in Safe Mode**  
   - Press **Shift + Ctrl + Esc** to open System Configuration.  
   - Go to **Boot > Advanced Options > Start Windows in Safe Mode**.  
   - If reboots stop, isolate the issue to third-party software/drivers.

---

### **Step 5: Driver and Software Checks**
1. **Update or Revert Drivers**  
   - Go to **Device Manager** (**Ctrl+Shift+X**) and check for hardware issues.  
   - Update drivers for storage (e.g., SSD controller), chipset, or GPU.  
   - Revert drivers if the issue started after a recent update.

2. **Scan for Malware**  
   - Use **Windows Defender** or third-party tools like **Malwarebytes** for a full scan.

3. **Check for Overvoltage**  
   - If overclocking, disable it and ensure hardware voltages are default.  
   - Monitor CPU/GPU voltages in Task Manager.

---

### **Step 6: Registry and System Checks**
1. **Check for Corrupted Registry**  
   - Open Registry Editor (**Win + R**, type `regedit`).  
   - Backup the registry first.  
   - Look for issues in `HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management`.

2. **Analyze Dump Files**  
   - Enable **Automatically restart and upload crash dump** (Settings > Update & Security > Recovery).  
   - Find dump files in `C:\Windows\Minidumps` and analyze with **WinDbg** (advanced).

---

### **Step 7: Manual Reboot Test**
1. **Disable Scheduled Tasks**  
   - Search for "Task Scheduler" and disable any tasks configured to reboot the system.

2. **Check BIOS/UEFI Settings**  
   - Restart the PC, enter BIOS (e.g., **Del** or **F2** at startup).  
   - Disable **Intel Speed Shift** or **AMD Cool'n'Quiet** if causing CPU instability.

---

### **Step 8: Professional Support**
If the issue persists after all checks:  
- Contact **Microsoft Support** or the PC manufacturer.  
- Provide detailed logs (e.g., from Event Viewer or system dumps).

---

### **Summary of Commands**
```cmd
# Check for pending reboots
wmic os get lastrebootuptime

# Scan for disk errors
chkdsk /f

# Repair system files
sfc /scannow
dism /online /cleanup-image /restorehealth
```

This plan prioritizes hardware and software checks, leveraging built-in tools to avoid unnecessary complexity. If a specific error code appears (e.g., from a BSOD), search for it online for tailored solutions.
```

---

### Model 06
`status=ok, words=351`

```text
Here is a general plan to find the cause of a reboot on Windows 11:

1. **Check Event Viewer**: The Event Viewer is a powerful tool that can provide a wealth of information about system events, including reboots. Open Event Viewer by searching for "eventvwr" in the Start menu or by running the following command in Command Prompt: `eventvwr.msc`.

2. **Review Windows Update History**: Check the Windows Update history to see if there are any recent updates that could be causing the reboot. Go to Settings > Update & Security > Windows Update > Advanced Options, and then select "Check for updates".

3. **Analyze Event IDs**: Look for event IDs related to reboot in the Event Viewer. Common reboot event IDs include 6008 (Power Management Event) and 6009 (Power Supply Event).

4. **Check for Malware or Vulnerabilities**: Use antivirus software to scan your system for malware or vulnerabilities. Run a full scan and review the results for any recent threats.

5. **Update Drivers**: Ensure that all drivers are up to date. Go to Device Manager, expand the "Other devices" category, and update any outdated drivers.

6. **Check for Power Issues**: Ensure that your system's power settings are not causing a reboot. Go to Settings > Power > Power Options > Choose what power actions to take when power is lost, and select "Never".

7. **Review System Logs**: Review the system logs for any errors or warnings. You can do this by opening Event Viewer, expanding "Windows Logs", and selecting the appropriate log.

8. **Check for Corrupted System Files**: Use the System File Checker tool to scan for corrupted system files. Open Command Prompt as an administrator and run the following command: `sfc /scannow`.

9. **Review for Registry Changes**: Review the registry for any changes that could be causing a reboot. Use a registry editor tool like Registry Editor (regedit) or Regedit Pro.

10. **Contact Support**: If none of the above steps resolve the issue, consider contacting Microsoft support for further assistance.

By following these steps, you should be able to identify the cause of the reboot on your Windows 11 system.
```

---

### Model 07
`status=ok, words=823`

```text
To diagnose and identify the cause of a reboot on Windows 11, follow these steps:

### 1. **Check System Event Logs**
   - **Open Event Viewer**:
     - Press `Win + R`, type `eventvwr`, and press Enter.
   - **Go to System Logs**:
     - In the Event Viewer, expand `Windows Logs` and then select `System`.
   - **Search for Reboot Events**:
     - Click on the `Filter Current Log` button at the top right.
     - Enter `Event ID: 6006` and `Event ID: 6005` in the Event ID field.
     - Click `OK`.
   - **Review Logs**:
     - Look for events with Event IDs `6006` (System Shutdown) and `6005` (System Startup).
     - Pay attention to any errors or warnings that occurred before or after these events.
     - Check if there is any mention of system crashes, driver issues, or software updates.

### 2. **Check Power Options**
   - **Open Power Options**:
     - Press `Win + S`, type `power options`, and press Enter.
   - **Choose What the Power Buttons Do**:
     - Click on `Choose what the power buttons do`.
   - **Change Plan Settings**:
     - Click on the `Change plan settings` for each power plan.
   - **Change Advanced Power Settings**:
     - Click on `Change advanced power settings`.
   - **Adjust Power Settings**:
     - Look for any power settings that might be causing the system to reboot, such as `Turn off the display`, `Sleep`, or `Hibernate`.
     - Ensure that the settings are appropriate for your needs.

### 3. **Check for Windows Updates**
   - **Open Windows Update**:
     - Press `Win + S`, type `settings`, and press Enter.
     - Go to `Windows Update`.
   - **Check for Updates**:
     - Click on `Check for updates`.
     - Install any available updates, especially critical ones.

### 4. **Run System File Checker**
   - **Open Command Prompt as Administrator**:
     - Press `Win + X`, select `Command Prompt (Admin)` or `Windows PowerShell (Admin)`.
   - **Run System File Checker**:
     - Type `sfc /scannow` and press Enter.
   - **Wait for the Scan**:
     - The scan might take some time depending on the size of the system files.
   - **Review Results**:
     - Check the command prompt output for any errors or warnings.

### 5. **Check for Malware or Virus**
   - **Run a Full System Scan**:
     - Use your preferred antivirus software to perform a full system scan.
     - If you don't have antivirus software, consider using a free one like Windows Defender or Malwarebytes.

### 6. **Check for Driver Issues**
   - **Device Manager**:
     - Press `Win + X`, select `Device Manager`.
     - Check each device for any yellow exclamation marks or error messages.
     - Update or reinstall drivers for devices with issues.
   - **Driver Booster**:
     - Use a driver booster tool like Driver Booster or Reimage to automatically scan and update drivers.

### 7. **Check for Power Supply Issues**
   - **Power Supply Check**:
     - Ensure that your power supply is properly connected and functioning.
     - If you have a spare power supply, try using it to see if the issue persists.

### 8. **Check for Overheating**
   - **Temperature Monitoring**:
     - Use software like HWMonitor or SpeedFan to monitor temperatures.
     - Ensure that your computer is not overheating, especially in enclosed spaces.

### 9. **Check for Software Conflicts**
   - **Uninstall Recently Installed Software**:
     - If you recently installed new software, try uninstalling it and see if the issue persists.
   - **Check Startup Applications**:
     - Press `Win + R`, type `msconfig`, and press Enter.
     - Go to the `Startup` tab and disable unnecessary startup programs.

### 10. **Check for Hardware Issues**
   - **Memory (RAM) Check**:
     - Run a memory check using the built-in Windows Memory Diagnostic.
   - **Disk Check**:
     - Run a disk check using the built-in Windows Disk Management tool or `chkdsk`.

### 11. **Check for Windows Settings**
   - **Automatic Restart**:
     - Go to `Settings` > `Update & Security` > `Recovery`.
     - Ensure that the `Allow the PC to turn off automatically to save power` option is not enabled.
   - **Restart Options**:
     - Check if any restart options are set to automatically restart your computer.

### 12. **Check for BIOS/UEFI Settings**
   - **Update BIOS/UEFI**:
     - Visit your computer manufacturer's website and check if there is a newer BIOS/UEFI update available.
     - Follow the instructions to update the BIOS/UEFI.

### 13. **Check for Power Management Settings**
   - **Power Management**:
     - Go to `Control Panel` > `Hardware and Sound` > `Power Options`.
     - Click on `Change plan settings` and then `Change advanced power settings`.
     - Ensure that the power management settings are appropriate for your needs.

### 14. **Check for Third-Party Software Interference**
   - **Disable Third-Party Software**:
     - Try booting into Safe Mode to see if the issue persists.
     - If Safe Mode works, gradually enable third-party software to identify the culprit.

### 15. **Contact Support**
   - **Technical Support**:
     - If you've tried all the above steps and the issue persists, consider contacting technical support for your computer manufacturer or Windows.

By following these steps, you should be able to identify the cause of the reboot on your Windows 11 system.
```

---

### Model 08
`status=ok, words=939`

```text
This plan is structured in a tiered approach, starting with the simplest and most common causes (software and configuration) and escalating to more complex issues (system file corruption and hardware failure).

---

## Plan to Find the Cause of a Windows 11 Reboot

### Phase 1: Data Gathering and Immediate Assessment (The "What Happened?")

The goal of this phase is to determine if the reboot was sudden, related to a specific action, or if it was a hard crash (BSOD).

#### 1. Review Event Viewer Logs (The Most Important Step)
*   **Action:** Open the **Event Viewer** (Search for it in the Start Menu).
*   **Focus Areas:**
    *   **Windows Logs > System:** Look for **Critical** or **Error** events that occurred immediately before the reboot time. Look specifically for events logged by `Kernel-Power` (Event ID 41) which often indicates an unexpected shutdown.
    *   **Windows Logs > Application:** Check for errors related to specific applications that may have crashed.
    *   **Application and Service Logs:** Look for failed services or driver loading errors.

#### 2. Identify the Trigger
*   **Question:** Did the reboot happen randomly, or did it occur after a specific action?
*   **Checklist:**
    *   Did you install a new software or driver?
    *   Did you install a Windows update?
    *   Did the computer overheat?
    *   Did you run a specific program?
    *   Did the reboot happen while playing a demanding game?

#### 3. Check for Blue Screen of Death (BSOD)
*   **Action:** If the reboot was accompanied by a blue screen, write down the **Stop Code** (e.g., `CRITICAL_PROCESS_DIED`, `DRIVER_IRQL_NOT_LESS_OR_EQUAL`).
*   **Benefit:** Searching this specific stop code online often immediately points to the corrupted file or faulty driver that caused the crash.

---

### Phase 2: Software and Driver Diagnostics (The "Software Layer")

If the Event Viewer didn't point to an obvious issue, the next step is checking for software conflicts.

#### 4. Update Drivers
*   **Action:** Visit the website of your computer manufacturer (or the GPU/Motherboard manufacturer) and download the latest drivers for critical components (Chipset, Graphics Card, Network Adapter).
*   **Rationale:** Outdated or corrupted drivers are the single most common cause of instability and reboots.

#### 5. System File Integrity Check
*   **Action:** Open Command Prompt as an **Administrator**.
*   **Command:** Run the System File Checker (SFC) tool:
    ```bash
    sfc /scannow
    ```
*   **Rationale:** This scans and repairs critical Windows system files that may be corrupted.

#### 6. Check for Malware/Viruses
*   **Action:** Run a full system scan using Windows Defender or a reputable third-party antivirus program.
*   **Rationale:** Malicious software can cause system instability and unexpected reboots.

#### 7. Review Startup Programs
*   **Action:** Open Task Manager (Ctrl + Shift + Esc) and review the **Startup** tab.
*   **Action:** Disable any non-essential startup programs to see if the reboot frequency decreases.

---

### Phase 3: Deep System Diagnostics (The "System Core")

If the software layer seems clean, the issue might be deeper within the operating system or hardware interaction.

#### 8. Check Disk Health
*   **Action:** Open Command Prompt as an **Administrator**.
*   **Command:** Run the Disk Check tool:
    ```bash
    chkdsk /f /r
    ```
*   **Rationale:** This checks the hard drive (SSD or HDD) for physical errors or bad sectors that could be corrupting system files. (This usually requires a reboot to run.)

#### 9. Test Memory (RAM)
*   **Action:** Run the **Windows Memory Diagnostic** tool. (Search for "Windows Memory Diagnostic" in the Start Menu).
*   **Rationale:** Faulty RAM is a very common, often intermittent, cause of random reboots and crashes.

#### 10. Check Temperatures (Overheating)
*   **Action:** Install monitoring software (like HWMonitor or Core Temp).
*   **Action:** Monitor CPU and GPU temperatures while performing a demanding task.
*   **Rationale:** Excessive heat can cause the system to shut down or reboot automatically to prevent permanent damage.

---

### Phase 4: Hardware Isolation (The "Physical Layer")

If the previous steps failed to identify the cause, the problem is likely physical hardware failure.

#### 11. Test Power Supply Unit (PSU)
*   **Symptom Check:** If the reboot happens under heavy load (e.g., gaming, video editing), the PSU might be failing to deliver stable power.
*   **Action (If Possible):** Test the system with a known good power supply, or check if the system reboots when components are stressed.

#### 12. Inspect Physical Components
*   **Action:** Ensure all internal components (RAM sticks, GPU, storage drives) are securely seated. Loose connections can cause intermittent data transfer issues leading to crashes.
*   **Action:** Check for physical damage to the motherboard or internal cables.

#### 13. Hardware Replacement/Swap Test
*   **Action (Final Step):** If the issue persists, swap out suspected components one by one (e.g., try a different RAM stick, or test a different drive) to isolate the failing piece of hardware.

---

## Summary Checklist

| Step | Area of Focus | Status | Notes |
| :--- | :--- | :--- | :--- |
| **1** | **Event Viewer** | ☐ | Did I find a specific Error/Critical log? |
| **2** | **Stop Code (BSOD)** | ☐ | Is the stop code documented? |
| **3** | **Drivers** | ☐ | Are all critical drivers up to date? |
| **4** | **System Files (SFC)** | ☐ | Did SFC report any corruption? |
| **5** | **Malware Scan** | ☐ | Is the system clean? |
| **6** | **Disk Health (chkdsk)** | ☐ | Were there any file system errors? |
| **7** | **Memory Test** | ☐ | Did Windows Memory Diagnostic find errors? |
| **8** | **Temperature Check** | ☐ | Was the system overheating? |
| **9** | **Hardware Check** | ☐ | Are components seated properly? |
```

---

### Model 09
`status=ok, words=587`

```text
To determine the cause of a system reboot on Windows 11, follow these steps:

1. **Check for Windows Updates:**
   - Open Settings.
   - Go to Update & Security.
   - Click on Windows Update and check for updates.
   - If there are updates available, install them to see if the reboot is related to the update installation.

2. **Review Event Viewer Logs:**
   - Open Event Viewer.
   - Navigate to Windows Logs > System.
   - Look for recent entries around the time of the reboot.
   - Pay attention to error messages or events with high severities.

3. **Check for Device Driver Issues:**
   - Open Device Manager.
   - Expand the "Device Manager" tree and review the status of each device.
   - Look for any yellow exclamation marks or other error indicators.
   - Update or uninstall problematic drivers and see if the reboot stops.

4. **Review Power Options:**
   - Open Control Panel.
   - Go to System and Security > Power Options.
   - Check the current power plan and consider creating a new plan to see if it resolves the issue.

5. **Check for Background Services:**
   - Open Task Manager (Ctrl + Shift + Esc).
   - Go to the "Services" tab.
   - Check the status of background services and see if any are causing the system to reboot.

6. **Run a System File Checker Scan:**
   - Open Command Prompt as Administrator.
   - Type `sfc /scannow` and press Enter.
   - Let the scan complete and see if it identifies and repairs any corrupted system files.

7. **Check for Antivirus or Security Software:**
   - Make sure that your antivirus software is up to date and running.
   - Check for any real-time monitoring or scheduled scans that might be causing the reboot.

8. **Check for Hardware Issues:**
   - Remove and reseat memory modules if you have any.
   - Check the health of your battery (if applicable) and consider replacing it.
   - Test your hardware components, such as the hard drive, for any errors.

9. **Update Drivers:**
   - Ensure all device drivers are up to date.
   - You can use a driver updater tool or visit the manufacturer's website for the latest drivers.

10. **Check for System Configuration Changes:**
    - Open Task Manager.
    - Go to the "Startup" tab and disable any unnecessary startup programs.
    - You can also use MSCONFIG to open the System Configuration dialog and review startup entries.

11. **Check for Power Settings:**
    - Open Control Panel.
    - Go to System and Security > Power Options.
    - Check the current power plan and consider creating a new plan to see if it resolves the issue.

12. **Run a Memory Diagnostic Test:**
    - Open Command Prompt as Administrator.
    - Type `mdsched` and press Enter.
    - Follow the prompts to run the memory diagnostic test.

13. **Check for Recent Software or Driver Changes:**
    - Review recently installed software or drivers that may have been installed around the time of the reboot.

14. **Check for System Logs:**
    - Open Event Viewer.
    - Navigate to Windows Logs > Application and Windows Logs > Security.
    - Review logs for any suspicious activities.

15. **Use System Restore:**
    - If you have a restore point from before the issue started, you can use System Restore to revert the system to a previous state.
    - Open Control Panel, go to System and Security > System, and click on "System Protection".
    - Select "System Restore" and follow the prompts.

If none of these steps resolve the issue, you may need to consider a system reset or contact Microsoft Support for further assistance.
```

---

### Model 10
`status=ok, words=256`

```text
To diagnose the cause of a reboot on Windows 11, follow this structured approach:

1. **Check Account Logs:**
   - Log out as Administrator and back in as your user account. If rebooting occurs, check if it's due to software issues.

2. **Close Background Services:**
   - Stop unnecessary services like Windows Update, Power Management, Google Chrome, and YouTube to eliminate potential software causes.

3. **Check Power Management:**
   - Press the power button multiple times to reset. If it fails, assess hardware issues such as a failing power supply (PSU) or hard drive.

4. **Examine Drive Health:**
   - Use Settings > System > Storage > Drive Health to check for any problematic drives.

5. **Power Supply Check:**
   - Use Settings > Update apps > Power options > Check power plan. If unable to check, contact an IT professional.

6. **Hardware Error Check:**
   - Use the Event Viewer (Start > Settings > Update apps > Apps > Event Viewer) to search for hardware errors.

7. **Adjust Power Management Settings:**
   - In Power Options, review settings to prevent unnecessary shutdowns and power usage.

8. **Boot into Safe Mode or Hibernation:**
   - Use the Start menu to enter Safe Mode or Hibernation mode to identify error messages.

9. **Use Windows Troubleshooter:**
   - Access under Settings > Update and security > Troubleshooting > Windows troubleshooter, starting with the most likely issues.

10. **Contact IT Professional:**
    - If issues persist, consult a professional for advanced diagnostics.

This methodical approach should help identify whether the reboot is due to software, hardware, or configuration issues.
```

---

### Model 11
`status=ok, words=1074`

```text
This is a complex diagnostic process because a reboot can be triggered by nearly anything—from a single buggy driver to a catastrophic power supply failure.

To systematically find the cause, we need a structured approach, moving from the simplest, most likely software culprits to the most complex and expensive hardware failures.

Here is a comprehensive four-phase plan.

---

## 🛡️ Phase 0: Initial Triage & Information Gathering (The "What?")

Before you start running diagnostics, you need to define the symptoms. This prevents unnecessary testing and helps narrow the focus.

**Goal:** Is the computer performing a controlled shutdown/restart, or is it suddenly crashing?

**Action Items:**

1.  **Define the Trigger:**
    *   Does it happen when the system is **idle** (nothing running)?
    *   Does it happen when the system is **under load** (gaming, rendering, heavy multitasking)?
    *   Is it random, or does it happen after a specific action (e.g., connecting a USB device, running a specific application)?
2.  **Analyze the Reboot Type:**
    *   **Soft Reboot:** Does Windows usually display a "Shutting Down..." screen, even if it's sudden? (Suggests a software/OS issue).
    *   **Hard Reboot/Crash:** Does the screen go black instantly, often accompanied by a loud beep or a smell of burning? (Suggests a critical hardware failure or power event).
3.  **Check Recent Changes:**
    *   Did you recently install new hardware (RAM, GPU, peripherals)?
    *   Did you recently install new software or drivers?
    *   Did Windows receive a recent major update? (Roll back the update if possible).

---

## 💻 Phase 1: Software & Operating System Diagnostics (The Most Likely Culprit)

Most reboots are caused by corrupted drivers or system instability. This phase focuses on finding digital evidence.

**Tools Required:** Event Viewer, Reliability Monitor, System Restore.

**Action Items:**

1.  **Review Event Viewer Logs:**
    *   Press `Win + X` and select **Event Viewer**.
    *   Go to `Windows Logs` > `System`.
    *   Filter the log to look for critical errors (**Error** or **Critical**) immediately preceding the reboot time.
    *   *Look for:* Events with IDs `41` (Kernel-Power), which indicates the system lost power unexpectedly.
2.  **Check Reliability Monitor:**
    *   Search for "Reliability History" or "Reliability Monitor" in the Start Menu.
    *   This provides a visual timeline of system stability. Look for "Critical Errors" or "Hardware Failures" on the days the reboot occurred.
3.  **Examine Dump Files (Critical Step):**
    *   When a system crashes suddenly (Blue Screen of Death - BSOD), it usually creates a memory dump file (`.dmp`).
    *   These files contain data that can be analyzed by specialized tools (like **WinDbg**) to pinpoint the exact failing driver or piece of code.
    *   *If you cannot find these files, or if the crashes are too rapid, this step is difficult.*
4.  **Perform a Clean Boot:**
    *   Disable all non-Microsoft startup services and background programs. This isolates whether a third-party application is causing the instability.
    *   *If the reboot stops in Clean Boot mode, you know the cause is one of your installed programs.*

---

## 🔌 Phase 2: Drivers, Power, and Thermal Checks (The Hardware Transition)

If Phase 1 yields no clear digital cause, the problem is likely physical or related to how the system is being powered or cooled.

**Tools Required:** HWMonitor, MSI Afterburner, Cable Tester (or professional inspection).

**Action Items (Thermal/Stress):**

1.  **Monitor Temperatures (The Overheating Suspect):**
    *   Install monitoring software (e.g., **HWMonitor** or **Core Temp**).
    *   Run the computer under heavy load (e.g., benchmark test or demanding game).
    *   *Watch the CPU and GPU temperatures.* If temperatures exceed 90°C (or more depending on the specific component), the system may be overheating and triggering an emergency shutdown/reboot to protect itself.
2.  **Stress Test Components:**
    *   Use reliable stress testing software (e.g., **Prime95** for CPU, **FurMark** for GPU).
    *   Run these tests for periods of time until the crash occurs. If it crashes under specific stress, it points to the failing component (CPU instability, GPU error, or PSU inadequacy).

**Action Items (Power/Wiring):**

1.  **Test the Power Supply Unit (PSU):**
    *   An aging or failing PSU is the #1 hardware culprit for random reboots, especially under load.
    *   The signs are often sudden, total shutdown, rather than a BSOD.
    *   *Test:* If you have a spare PSU, swap it out to see if the problem resolves. This is the most definitive way to test the PSU.
2.  **Inspect Wiring and Connections:**
    *   Power down the PC completely.
    *   Visually inspect all cables inside the PC. Ensure the motherboard 24-pin connector, CPU power connector (4/8 pin), and GPU power connectors are fully seated and not loose.

---

## 🛠️ Phase 3: Component Isolation & Deep Diagnostics (The Nuclear Option)

If the system still reboots after Phases 1 and 2, you must isolate the components.

**Action Items:**

1.  **Test RAM (The Memory Suspect):**
    *   RAM failures are very common causes of seemingly random crashes.
    *   Run a comprehensive memory test using **Windows Memory Diagnostic** or **MemTest86**. (Run this for several passes, as memory errors can be intermittent).
    *   If you have multiple sticks of RAM, try running the system with only **one stick installed** at a time, cycling through each slot.
2.  **Driver Rollbacks and Updates:**
    *   Go to Device Manager.
    *   For any devices involved in the reboot (especially Chipset, Network Adapter, Graphics Card), right-click, go to Properties, and try to **Roll Back Driver** to a previous version.
    *   Alternatively, manually download the latest stable drivers directly from the hardware manufacturer (NVIDIA, AMD, Intel, etc.).
3.  **System File Checker (OS Integrity):**
    *   Run the System File Checker tool to check for corrupted Windows files.
    *   Open Command Prompt as Administrator and type: `sfc /scannow`

---

## 📝 Summary Checklist and Decision Tree

Use this flow chart to decide where to focus your efforts:

| If the symptom is... | Focus on Phase... | Likely Cause | Diagnostic Tool |
| :--- | :--- | :--- | :--- |
| Crash occurs under heavy load. | **Phase 2** | Overheating, Failing PSU. | HWMonitor, Prime95, FurMark. |
| Crash occurs randomly, often at idle. | **Phase 1** | Driver/Software Conflict, OS Corruption. | Event Viewer, Reliability Monitor. |
| System shuts down/reboots completely (no BSOD). | **Phase 2/3** | Failing PSU, Loose Power Connections. | Swap PSU, Inspect Wiring. |
| Crash occurs only when running demanding software. | **Phase 1** | Application Conflict, Driver incompatibility. | Clean Boot. |
| System reboots even when sitting idle, and logs show Kernel-Power 41. | **Phase 3** | Failing RAM (Memory instability). | MemTest86. |
```

---

### Model 12
`status=ok, words=826`

```text
Here is a systematic plan to diagnose the cause of unexpected reboots on Windows 11, ordered from easiest/quickest to most advanced.

---

## Phase 1: Immediate Assessment (Do this first)

1. **Capture the timing**
   - Does it happen during idle, gaming, specific apps, or randomly?
   - Is it a hard reset (power cuts instantly) or a Windows restart (you see the spinning circle)?

2. **Check Event Viewer immediately**
   - Press `Win + R`, type `eventvwr.msc`, press Enter.
   - Go to **Windows Logs → System**.
   - Look for **Event ID 1074** ("The system restarted unexpectedly after an unexpected shutdown").
   - Look for **Kernel-Power** events (Event ID 41) right before the reboot.
   - Sort by Date & Time and scroll to the reboot time. Note any errors or warnings in the minutes leading up to it.

3. **Check temperatures**
   - Download **HWMonitor** or **HWiNFO64**.
   - Monitor CPU and GPU temps while using the PC normally. Overheating is a leading cause of hard reboots.

---

## Phase 2: Analyze the Crash Dump (If it’s a BSOD/Kernel crash)

If Windows is restarting due to a Blue Screen (even if it flashes too fast to see):

1. **Disable automatic restart** to see the error code:
   - Right-click Start → **System** → **Advanced system settings** (View advanced settings).
   - Under **Startup and Recovery**, click **Settings**.
   - Uncheck **Automatically restart**.
   - Next time it crashes, you’ll see the Blue Screen with a STOP code.

2. **Locate the dump file:**
   - Usually at `C:\Windows\Minidump\` (if enabled).
   - Also check `C:\Windows\Memory.dmp`.

3. **Analyze with WinDbg:**
   - Download **WinDbg** from the Microsoft Store.
   - Open the dump file and run: `!analyze -v`
   - Look at the **BugCheck** parameter. Common causes:
     - `DRIVER_IRQL_NOT_LESS_OR_EQUAL` → Driver issue.
     - `WHEA_UNCATCHED_ERROR` → Hardware (CPU, RAM, motherboard).
     - `PAGE_FAULT_IN_NONPAGED_AREA` → RAM or driver.
     - `SYSTEM_THREAD_EXCEPTION_NOT_HANDLED` → Driver (often `nvlddmkm.sys`, `nvidia.sys`, `rtw64.sys`, etc.).

---

## Phase 3: Software & Driver Troubleshooting

1. **Run Driver Verifier** (isolates faulty drivers):
   - Press `Win + R`, type `verifier`, press Enter.
   - Select **Create custom settings** → **Select individual drivers from a list**.
   - Select all non-Microsoft drivers (especially GPU, audio, network, antivirus, RGB software).
   - Finish and reboot. If a bad driver is causing the crash, Windows will BSOD instead of silently rebooting, pinpointing the culprit.
   - *To stop:* Run `verifier /reset` and reboot.

2. **Check for corrupted system files:**
   - Open Command Prompt as Admin.
   - Run: `sfc /scannow`
   - Then: `DISM /Online /Cleanup-Image /RestoreHealth`

3. **Test in Safe Mode:**
   - Boot to Safe Mode with Networking.
   - If the reboots stop, a third-party app or driver is the cause. Uninstall recently installed software.

4. **Check recent updates:**
   - Go to **Settings → System → Updates**.
   - If reboots started after an update, try rolling back or uninstalling recent updates.

---

## Phase 4: Hardware Diagnostics

1. **Memory Test:**
   - Press `Win + R`, type `mdsched`, press Enter.
   - Choose **Restart now and check for problems**.
   - Alternatively, run **MemTest86** via USB for a thorough test.

2. **Disk Health:**
   - Open Command Prompt as Admin: `chkdsk C: /f /r`
   - Check SMART stats with **CrystalDiskInfo** for failing drives.

3. **Power & Thermal:**
   - Ensure the PC is plugged into a stable power source (not a cheap surge protector that may be failing).
   - Clean dust from CPU/GPU coolers.
   - If it’s a desktop, try a different power cable or outlet.

4. **BIOS/UEFI:**
   - Update motherboard BIOS to the latest version (can fix power delivery and stability issues).
   - Reset BIOS to default settings (disable overclocking/XMP temporarily).

---

## Phase 5: Advanced Logs & Monitoring

1. **Reliability Monitor:**
   - Search "Reliability Monitor" in Start.
   - Look for critical events around reboot times. It tracks software and hardware failures.

2. **Power & Sleep Logs:**
   - In Event Viewer, check **Windows Logs → System** for **Kernel-Power Event ID 40** (power source changed) or **41** (sleep/wake). These can indicate power delivery issues.

3. **BSOD Summaries:**
   - Download **BlueScreenView** (Nirsoft) for a user-friendly summary of recent crash dumps.

4. **Third-party stress tests:**
   - **Prime95** (CPU/RAM stability)
   - **FurMark** (GPU stability)
   - Run these to see if the reboot happens under load, confirming a hardware or overheating issue.

---

## Summary Checklist

| Step | Tool | What to Look For |
|------|------|------------------|
| 1 | Event Viewer | Event ID 1074, Kernel-Power errors |
| 2 | HWMonitor/HWiNFO | Overheating |
| 3 | WinDbg | BugCheck code and driver name |
| 4 | Driver Verifier | Which driver crashes the system |
| 5 | MemTest86 / Windows Memory Diagnostic | Faulty RAM |
| 6 | Safe Mode | Does the problem persist? |
| 7 | BIOS update / defaults | Power delivery stability |

**If you get stuck**, post the following for further help:
- The Event ID 1074 details from Event Viewer.
- The BugCheck code from WinDbg (`!analyze -v`).
- Whether it happens in Safe Mode.
- CPU/GPU model and approximate temperatures.
```

---

### Model 13
`status=ok, words=563`

```text
To find the cause of a reboot on Windows 11, you can follow these steps:

1. Check the Event Viewer for any error messages related to the reboot. You can access the Event Viewer by searching for "Event Viewer" in the Start menu, and then selecting "Windows Logs" -> "System" to view the logs. Look for any errors that occur before or during the reboot.

2. Check the system log for any errors that occur during the reboot. You can do this by opening the Command Prompt as an administrator and running the following command: `wevtutil qe System /f:text /c:10000`. This will display the last 10,000 events in the system log, which can help identify any errors that occur during the reboot.

3. Check the Application log for any errors that occur during the reboot. You can do this by opening the Command Prompt as an administrator and running the following command: `wevtutil qe Application /f:text /c:10000`. This will display the last 10,000 events in the application log, which can help identify any errors that occur during the reboot.

4. Check the Windows Update log for any errors that occur during the reboot. You can do this by opening the Command Prompt as an administrator and running the following command: `wevtutil qe WindowsUpdate /f:text /c:10000`. This will display the last 10,000 events in the Windows Update log, which can help identify any errors that occur during the reboot.

5. Check the Windows Defender log for any errors that occur during the reboot. You can do this by opening the Command Prompt as an administrator and running the following command: `wevtutil qe Windows Defender /f:text /c:10000`. This will display the last 10,000 events in the Windows Defender log, which can help identify any errors that occur during the reboot.

6. Check the system's power settings to see if any changes were made that could have caused the reboot. You can do this by right-clicking on the power icon in the system tray and selecting "Power Options." Look for any changes that were made to the power settings, such as turning off the display after a certain amount of time, or changing the sleep mode.

7. Check the system's task scheduler to see if any tasks were scheduled to run during the reboot. You can do this by opening Task Scheduler by searching for "Task Scheduler" in the Start menu. Look for any tasks that were scheduled to run during the reboot, and check if they completed successfully.

8. Check the system's hardware to see if any hardware components were malfunctioning during the reboot. You can do this by running the "System Information" tool in Control Panel. Look for any hardware components that may have been faulty, such as a malfunctioning motherboard or RAM.

9. Check the system's software to see if any software was installed or updated during the reboot. You can do this by running the "Programs and Features" tool in Control Panel. Look for any software that may have been updated or installed during the reboot, and check if they were installed correctly.

10. Check the system's registry to see if any registry entries were changed during the reboot. You can do this by running the "Registry Editor" tool in Control Panel. Look for any registry entries that may have been changed during the reboot, and check if they were changed correctly.
```

---

### Model 14
`status=ok, words=1259`

```text
<think>
Okay, I need to create a plan to find the cause of a reboot on Windows 11. Let me start by thinking about what could cause a system reboot. Common causes include hardware issues, software updates, driver problems, malware, or even something as simple as a stuck service.

First, I should outline steps that someone can take systematically. Maybe start with basic checks. Like, check the Event Viewer for error logs. That's a common troubleshooting step. Also, see if the reboot happens immediately after a specific event, like when a certain app starts or during an update.

Then, consider system updates. Windows has automatic updates, so checking if there are pending updates that might be causing issues. Maybe run the update checker manually. Also, check for driver updates, especially for hardware like the keyboard, mouse, or network adapters. Outdated drivers can cause instability.

Another angle is to look at Task Manager. If a process is using high CPU or memory, it might be causing the reboot. So monitoring resource usage could help. Also, checking the startup apps list in Task Manager to see if any non-essential programs are starting up automatically and causing conflicts.

What about hardware? Maybe test different components. For example, try booting into safe mode to see if the issue persists. If it does, then a third-party program might be the culprit. Also, check for hardware errors using Windows Memory Diagnostic or Dell/HP diagnostics tools if it's a laptop.

Network issues could also be a factor. If the reboot happens when connecting to a network, maybe there's a problem with the network adapter driver or a DNS issue. Disabling automatic updates temporarily might help isolate the cause.

Malware is another possibility. Running a full system scan with antivirus software can detect if a malicious program is causing the reboots. Also, checking the startup folder for suspicious entries.

If the system reboots during a specific update, rolling back the update could be an option. But first, check the Event Viewer to see if there are error codes related to updates.

Another thing: check the BIOS/UEFI settings. Sometimes a faulty BIOS can cause unexpected reboots. Updating the BIOS might resolve such issues, but that's more advanced.

Also, consider the possibility of a corrupted system file. Using the chkdsk command in the recovery environment could help repair file system errors.

I should structure these thoughts into a step-by-step plan. Start with basic checks like Event Viewer and updates, then move to resource monitoring, safe mode testing, driver and startup app checks, network diagnostics, malware scans, and finally hardware or BIOS checks. Each step should have specific actions someone can take, like opening Event Viewer, running sfc /scannow, etc.

Wait, but how detailed should each step be? Maybe include specific commands or tools. For example, in Task Manager, go to the Processes tab, then look for high CPU/memory usage. In Command Prompt, run chkdsk /f /r C: after rebooting into recovery mode. Also, mention checking the Startup tab in Task Manager.

Also, note that some steps might require admin privileges, so mention that. Maybe include a timeline: first check logs, then updates, then resources, etc., and if all fails, escalate to hardware diagnostics or professional help.

I need to make sure the plan is comprehensive but not too technical. Provide clear instructions for each step without assuming too much prior knowledge. Also, suggest documenting any changes made, like which drivers were updated, what apps were disabled, etc., to track progress.

Potential missing steps: checking the Windows Update history, looking at the System Event Viewer for specific error codes, verifying hardware temperature if overheating is an issue, but maybe that's more advanced. Also, considering power settings—if the laptop reboots under battery, maybe it's a power management issue.

Okay, putting it all together in a logical order. Start with basic software checks, then move to system logs, then resource monitoring, safe mode, drivers, startup apps, network, malware, and finally hardware/Bios. That should cover most common causes.
</think>
**Plan to Diagnose the Cause of Windows 11 Reboots**

**Objective:** Systematically identify the root cause of unexpected reboots by combining software, driver, hardware, and system diagnostics.

---

### **Step 1: Gather Initial Information**
- **Observe Reboot Triggers:**
  - Note if reboots occur immediately after specific actions (e.g., launching apps, connecting peripherals, during updates).
  - Check timestamps in the **Event Viewer** under *Windows Logs > System* for recurring error codes or warnings.
- **Document Recent Changes:**
  - List recently installed software, drivers, or hardware.
  - Note if reboots happen post-update or after system modifications.

---

### **Step 2: Check System Logs and Updates**
1. **Event Viewer Analysis:**
   - Open **Event Viewer** > Navigate to *Application* and *System* logs.
   - Filter for errors related to drivers, services, or kernel-mode crashes (e.g., "Critical Error").
   - Look for recurring issues during reboots.
2. **Windows Update Check:**
   - Go to **Settings > Update & Security > Windows Update**.
   - Ensure all updates are installed. If pending, install them and test if reboots persist.

---

### **Step 3: Monitor System Resources**
1. **Task Manager Resource Checks:**
   - Press `Ctrl + Shift + Esc` > **Performance** tab.
   - Check for high CPU/memory usage during normal operation or specific tasks.
2. **Startup Apps Inspection:**
   - In Task Manager, go to the **Startup** tab.
   - Disable non-essential apps to determine if background processes are causing conflicts.

---

### **Step 4: Test Safe Mode and Driver Issues**
1. **Boot into Safe Mode:**
   - Restart PC > Press `Repair your computer` > **Troubleshoot > Advanced options > Startup Settings > Restart**.
   - Select **Enable Safe Mode** to identify if third-party software or drivers are responsible.
2. **Update Drivers:**
   - Use Device Manager (right-click Start > Device Manager) to check for outdated/grayed-out drivers.
   - Update critical drivers (e.g., Realtek Audio, chipset, GPU) via manufacturer websites or Windows Update.

---

### **Step 5: Investigate System Files and Boot Integrity**
1. **Repair File System Errors:**
   - In Safe Mode, run `chkdsk /f /r C:` from Command Prompt (requires admin).
2. **BIOS/UEFI Check:**
   - Access BIOS (usually via F2, Del, or Esc during boot) to verify hardware settings.
   - Update BIOS if outdated or suspect faulty firmware.

---

### **Step 6: Network and Power-Related Causes**
1. **Network Diagnostics:**
   - Disable Wi-Fi/Ethernet temporarily; reboot to test if network issues trigger reboots.
   - Reset TCP/IP stack via Command Prompt: `netsh int ip reset` and `ipconfig /release /renew`.
2. **Power Settings:**
   - Ensure the system is not on "Power Saver" mode. Adjust in **Control Panel > Power Options**.

---

### **Step 7: Malware and Security Scans**
- Run full system scans using antivirus tools (e.g., Windows Defender, Malwarebytes) to rule out malicious software.

---

### **Step 8: Advanced Hardware Diagnostics**
- **Memory Test:** Use built-in tools like `memtest86` or manufacturer diagnostics.
- **Temperature Check:** Monitor CPU/GPU temps via Task Manager or HWMonitor. Overheating can cause instability.
- **Physical Components:**
  - Test RAM sticks in different slots.
  - Check for loose hardware (e.g., storage drives, expansion cards).

---

### **Step 9: Roll Back Updates or Reset Settings**
- If updates are recent, use **Settings > Recovery > Go back to the previous version** (if available).
- Reset all settings via **Settings > System > Reset options > Reset PC** (backup data first).

---

### **Step 10: Escalate if Needed**
- Contact hardware support for component failures.
- Consult community forums or Microsoft Support for unresolved issues.

---

**Documentation:** Keep a log of steps taken, observed errors, and changes to track progress and identify patterns. This structured approach minimizes guesswork and ensures thorough troubleshooting.
```

---

### Model 15
`status=ok, words=715`

```text
## Plan to Diagnose Random Reboots on Windows 11

Random reboots can stem from hardware, software, power, or system issues. Follow this systematic plan to isolate the cause.

---

### Step 1: Gather Information
- **When do reboots occur?**  
  - During heavy load (gaming, rendering)?  
  - At idle or during sleep/hibernation?  
  - After specific actions (updates, installs, wake from sleep)?  
- **Any error messages or BSOD codes?**  
  - If yes, note the stop code (e.g., `WHEA_UNCORRECTABLE_ERROR`, `KERNEL_POWER`).  
- **How long has this been happening?**  
- **Does it happen on battery or plugged in?** (If laptop)

---

### Step 2: Check Event Viewer
- Press `Win + X` → **Event Viewer** → **Windows Logs** → **System** and **Application**.
- Look for **Critical** or **Error** events around the time of reboot.  
- Note any **Bugcheck** codes in System logs (e.g., `BugcheckCode`).
- Check **Kernel-Power** event ID 41 – often indicates unexpected shutdown/power loss.

---

### Step 3: Use Reliability Monitor
- Press `Win + R`, type `perfmon /rel`, and press Enter.
- View the **Timeline** – it shows system errors, crashes, and unexpected shutdowns.
- Filter by **Critical** or **Error** to see patterns.

---

### Step 4: Hardware Diagnostics

#### Memory (RAM)
- Run **Windows Memory Diagnostic**:  
  `mdsched.exe` → restart and check for errors.  
- Or use **MemTest86** (bootable USB) for thorough testing.

#### Hard Drive / SSD
- Check disk health:  
  `chkdsk /f /r` (may require reboot).  
- Use manufacturer’s tool (e.g., CrystalDiskInfo) to check SMART status.

#### Power Supply & Battery
- If laptop, check battery health and whether the issue persists on AC power.  
- If desktop, ensure PSU is sufficient and not failing – consider testing with a spare PSU.

#### Overheating / Cooling
- Download and run **HWMonitor** or **Core Temp** to check CPU/GPU temps.  
- Clean dust from fans/heatsinks.  
- Verify fan operation and consider repasting if needed.

---

### Step 5: Software & Driver Checks

#### Update Drivers
- Open **Device Manager** (`devmgmt.msc`) and check for driver updates, especially:  
  - Chipset  
  - Graphics  
  - Network adapters  
  - Storage controllers  

#### Run System File Checker & DISM
- Open **Command Prompt as Administrator**:  
  - `sfc /scannow`  
  - `DISM /Online /Cleanup-Image /RestoreHealth`  

#### Check Power Settings
- Go to **Control Panel** → **Power Options** → **Change plan settings** → **Change advanced power settings**.  
- Ensure **Minimum processor state** is not set too high (e.g., 100%) and **Turn off display** timers are reasonable.  
- Disable fast startup if it’s enabled (`Power Options` → **Choose what the power buttons do** → **Turn on fast startup**).

#### Uninstall Recent Updates / Software
- If the issue began after a Windows update, use **Settings → Windows Update → Update history → Uninstall updates**.  
- Uninstall recently installed third-party software.

---

### Step 6: Check for Overclocking / BIOS Settings
- Reset BIOS to defaults (clear CMOS if necessary).  
- Disable XMP/EXPO or any overclock profiles temporarily.

---

### Step 7: Monitor Stability with Stress Tests
- Run **Prime95** (CPU), **FurMark** (GPU), and **MemTest86** for a few hours to see if reboots occur under load.

---

### Step 8: Network / Peripheral Interference
- Disconnect unnecessary peripherals (USB devices, external drives).  
- Test with a different power outlet / surge protector.

---

### Step 9: Advanced Diagnostics
- If all else fails, run **Windows Hardware Error Architecture** (WHEA) – check for PCI root port errors.  
- Use **Intel Memory Diagnostics** or **AMD System Monitor** if applicable.

---

### Step 10: Final Steps
- If hardware issues are suspected (RAM, PSU, overheating), consider professional repair or replacement.  
- If software/driver related, try clean boot to isolate background processes:  
  `msconfig` → **Services** → hide Microsoft services → disable all → **Apply** → restart.

---

### Quick Commands Reference
- Event Viewer: `eventvwr.msc`  
- Reliability Monitor: `perfmon /rel`  
- SFC: `sfc /scannow`  
- DISM: `DISM /Online /Cleanup-Image /RestoreHealth`  
- Memory Diagnostic: `mdsched.exe`  
- System File Check: `DISM /Online /Cleanup-Image /CheckHealth`  

---

### After Each Step
- Reboot and monitor for a few hours/days to see if the issue persists.  
- Document findings to narrow down the root cause.

---

**Note:** If the problem persists after all software/hardware checks, it may be a hardware failure that requires professional diagnosis or replacement. Always ensure safety when testing power supplies or handling components.
```

---

### Model 16
`status=ok, words=302`

```text
To determine the cause of a reboot on **Windows 11**, follow these steps to systematically troubleshoot:

### **Step 1: Check System Logs**
- Open **Windows Logs > System**.
- Look for any error messages related to the reboot. This can help identify specific issues like hardware failures, driver issues, or system errors.

### **Step 2: Check Hardware Issues**
- **Device Manager**:  
  - Open the Device Manager (press `Win + R` and type `device manager`).  
  - Look for any hardware errors (e.g., failing drives, faulty sensors). If a device is listed as **"Error"**, it may be problematic.  
  - Update or disable outdated drivers.

### **Step 3: Verify System Files**
- Use the **System File Checker** tool:  
  - Open **Settings > System and Security > System Tools > System File Checker**.  
  - Run the tool to check for corrupted system files.  

### **Step 4: Check for Software Conflicts**
- **Update and Restore Software**:  
  - Ensure all updates are installed (Windows Update).  
  - Try restoring a previous system state or reinstalling an incompatible software.  

### **Step 5: Check Network and Connectivity**
- **Network Diagnostic**:  
  - Open **Settings > System and Security > Network & Internet > Network Discovery**.  
  - Ensure your network is stable and there are no firewall or proxy issues blocking connections.  

### **Step 6: Monitor for Viruses or Malware**
- Use tools like **Windows Defender** or **Malwarebytes** to scan for threats.  

### **Step 7: Check for Driver Issues**
- **Graphics Driver**:  
  - If your graphics card is outdated, update it via **Device Manager**.  
  - **Sound Driver**: Ensure it’s updated (Windows Update).  

### **Step 8: Final Check**
- After troubleshooting, reboot the system and test again. If the issue persists, consult Microsoft Support or a technician for further assistance.  

By following these steps, you should narrow down the likely cause of the reboot.
```

---

### Model 17
`status=ok, words=333`

```text
To address the issue of your Windows 11 computer rebooting unexpectedly, follow this organized plan:

1. **Check for Windows Updates:**
   - Navigate to Settings > Update & Security > Windows Update.
   - Install any pending updates. If updates cause instability, install them individually to identify any problematic ones.

2. **Analyze Event Viewer Logs:**
   - Open Event Viewer from the Start menu.
   - Navigate to Windows Logs > System and Application logs.
   - Look for error or warning messages around the time of the reboot to identify potential causes.

3. **Inspect Hardware Components:**
   - **Device Manager:** Check for devices with yellow exclamation marks. Right-click these and view details for error codes.
   - **Disk Management:** Use this tool to check the health of your hard drives for any signs of failure.
   - **RAM Check:** Run the Windows Memory Diagnostic tool to test for memory issues.

4. **Monitor System Temperature:**
   - Use software like HWMonitor to check CPU and GPU temperatures.
   - Ensure fans are functioning and the system is clean to prevent overheating.

5. **Test Power Supply:**
   - Consider using a different power outlet or direct connection to the wall to test PSU stability.

6. **Check for Software Conflicts:**
   - Boot into Safe Mode to see if the issue persists. If not, identify problematic startup programs via Task Manager.
   - Uninstall recently installed software or drivers to rule out their role in the reboots.

7. **Scan Disk for Errors:**
   - Use the built-in Check Disk tool in Windows to scan for file system errors or bad sectors.

8. **Perform System Repair:**
   - If hardware issues are ruled out, perform a repair installation from the Windows installer to fix corrupted system files.

9. **Consult External Resources:**
   - If all else fails, seek assistance from a professional or contact Microsoft Support for further troubleshooting.

Throughout this process, document each step and result, and ensure important data is backed up before making significant changes. This systematic approach should help identify and resolve the cause of the unexpected reboots.
```

---

### Model 18
`status=ok, words=681`

```text
# Windows 11 Reboot Cause Diagnosis Plan

## Step 1: Check Event Viewer (Most Informative)

```powershell
# Open Event Viewer
eventvwr.msc

# Or via PowerShell
Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 50 | Select-Object TimeCreated, ProviderName, Id, Message
```

**Key logs to check:**
- **System log** → Look for critical errors (Event IDs: 41, 1074, 6008, 1093)
- **Application log** → Check for app crashes triggering restarts

**Important Event IDs:**
| ID | Meaning |
|---|---|
| 41 | Kernel power failure (unexpected shutdown) |
| 1074 | Scheduled restart by a program |
| 6008 | Unexpected shutdown occurred |
| 1093 | Windows Update reboot |
| 51 | Battery power loss (laptop) |
| 97 | Thermal throttling/shutdown |

## Step 2: Check for Scheduled Tasks & Startup Items

```powershell
# List scheduled tasks that might trigger restarts
Get-ScheduledTask | Where-Object {$_.State -eq 'Ready' -or $_.State -eq 'Running'} | Format-List TaskName, State, NextRunTime

# Check startup apps
Get-CimInstance Win32_StartupCommand | Format-List Name, Command, Location
```

## Step 3: Check for Windows Updates

```powershell
# Check pending/recent updates
Get-WindowsUpdateLog -Path $env:TEMP
```

Look for updates that mention "restart required" or "automatic reboot."

## Step 4: Check for Overheating / Hardware Issues

```powershell
# Check system event for thermal events
Get-WinEvent -FilterHashtable @{LogName='System'; Id=97} -MaxEvents 10
```

**Physical checks:**
- Run `msinfo32` → System Summary → check for hardware errors
- Download **HWMonitor** or **CPU-Z** to check temperatures
- Check `cmd /c powercfg /energy` for energy report

## Step 5: Check Blue Screen / BSOD

```powershell
# Check for minidump files (BSOD evidence)
dir C:\Windows\Minidump /b
```

If minidump files exist, use **WinDbg** to analyze them.

## Step 6: Check Disk Health

```powershell
# Check disk errors
chkdsk C: /f /r

# Check SMART status if available
wmic diskdrive get status
```

## Step 7: Check for Malware

```powershell
# Run Windows Defender scan
Start-Process "MpCmdRun.exe" -ArgumentList "-Scan -ScanType 2 -ScanFull"

# Or use a third-party scanner like Malwarebytes
```

## Step 8: Check for Driver Issues

```powershell
# List recently changed drivers
Get-WmiObject -Class Win32_StartupCommand | Format-List Name, State

# Check for driver issues
Get-WinEvent -FilterHashtable @{LogName='System'; Id=7} -MaxEvents 20
```

---

## Quick Diagnostic Script

Save this as `FindRebootCause.ps1` and run in PowerShell:

```powershell
Write-Host "=== Windows 11 Reboot Cause Diagnostics ===" -ForegroundColor Cyan

# 1. Recent system events
Write-Host "`n--- Recent System Events (last 30 days) ---" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 20 | 
    Select-Object TimeCreated, Id, ProviderName, Message | 
    Format-List

# 2. Check for scheduled restart tasks
Write-Host "`n--- Scheduled Tasks (Running/Ready) ---" -ForegroundColor Yellow
Get-ScheduledTask | Where-Object {$_.State -in @('Ready','Running')} | 
    Select-Object TaskName, State | 
    Format-List

# 3. Check for BSOD dumps
Write-Host "`n--- BSOD Minidump Files ---" -ForegroundColor Yellow
$minidumpCount = (Get-ChildItem -Path C:\Windows\Minidump -ErrorAction SilentlyContinue).Count
Write-Host "Minidump files found: $minidumpCount"

# 4. Check for thermal events
Write-Host "`n--- Thermal Events ---" -ForegroundColor Yellow
$thermalEvents = Get-WinEvent -FilterHashtable @{LogName='System'; Id=97} -MaxEvents 5
Write-Host "Thermal shutdown events: $($thermalEvents.Count)"

# 5. Check for Windows Update reboots
Write-Host "`n--- Recent Windows Update Events ---" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName='System'; Id=1093} -MaxEvents 5 | 
    Select-Object TimeCreated, Message | 
    Format-List

# 6. Check disk health
Write-Host "`n--- Disk Drive Status ---" -ForegroundColor Yellow
$disks = Get-WmiObject Win32_DiskDrive | Select-Object Model, Status | Format-List

Write-Host "`n=== End of Diagnostics ===" -ForegroundColor Cyan
```

---

## Common Causes Summary

| Cause | Probability | How to Confirm |
|---|---|---|
| Windows Update | High | Check Event ID 1093 |
| Scheduled task/restart | Medium | Check Task Scheduler |
| Overheating | Medium | Check Event ID 97, HWMonitor |
| BSOD/Driver crash | Medium | Check Minidump files, Event ID 41 |
| Disk failure | Low | Check SMART, Event ID 11/12 |
| Malware | Low | Run full scan |
| Power supply (desktop) | Medium | Check power cables, Event ID 51 |
| BIOS update | Low | Check BIOS version date |

Start with **Step 1 (Event Viewer)** — it gives the most immediate information about *when* and *why* the reboot happened.
```

---

### Model 19
`status=ok, words=459`

```text
To address the issue of unexpected reboots on your Windows 11 computer, follow this organized plan:

### 1. **Event Viewer Analysis**
   - **Action**: Open Event Viewer (Windows + S, type "Event Viewer").
   - **Steps**: Navigate to "Windows Logs" > "System." Filter logs by date and time around the reboot. Look for errors with IDs like 41, 107, or 100.
   - **Purpose**: Identify system errors that may indicate the cause.

### 2. **Driver Updates**
   - **Action**: Use Device Manager.
   - **Steps**: Press Windows + X, select Device Manager. Expand categories, look for warning signs. Right-click on devices to update drivers.
   - **Purpose**: Ensure all drivers are up-to-date to prevent hardware conflicts.

### 3. **System File Check**
   - **Action**: Run SFC and DISM.
   - **Steps**: Open Command Prompt as Administrator, type `sfc /scannow` and `dism /online /cleanup-image /restorehealth`.
   - **Purpose**: Repair corrupted system files.

### 4. **Windows Updates**
   - **Action**: Check for updates.
   - **Steps**: Go to Settings > Update & Security > Windows Update.
   - **Purpose**: Install the latest updates to fix known issues.

### 5. **Hardware Checks**
   - **Action**: Use CHKDSK and MemTest86.
   - **Steps**: Run CHKDSK via Command Prompt. Create a MemTest86 bootable USB to test RAM.
   - **Purpose**: Diagnose disk and memory issues.

### 6. **System Restore and Backup**
   - **Action**: Use System Restore.
   - **Steps**: Go to Control Panel > Recovery > Open System Restore.
   - **Purpose**: Revert to a stable state. Back up data before proceeding.

### 7. **Third-Party Software**
   - **Action**: Uninstall recent software and disable startups.
   - **Steps**: Uninstall via Control Panel. Use Autoruns to disable startups.
   - **Purpose**: Identify conflicting software.

### 8. **Malware Check**
   - **Action**: Run antivirus scans.
   - **Steps**: Use installed antivirus for a full scan, then run Malwarebytes.
   - **Purpose**: Detect and remove malware.

### 9. **Overheating Check**
   - **Action**: Monitor temperatures.
   - **Steps**: Use HWMonitor. Check CPU/GPU temps. Clean fans if necessary.
   - **Purpose**: Prevent heat-related reboots.

### 10. **Power Settings**
   - **Action**: Adjust power options.
   - **Steps**: Control Panel > Power Options. Look for settings causing restarts.
   - **Purpose**: Modify settings to prevent unnecessary reboots.

### 11. **Advanced Troubleshooting**
   - **Action**: Safe Mode and Clean Boot.
   - **Steps**: Restart in Safe Mode. Use System Configuration to disable services.
   - **Purpose**: Isolate software issues.

### 12. **Reinstall Windows**
   - **Action**: Consider a clean install or repair.
   - **Steps**: Backup data, then proceed with repair or clean install.
   - **Purpose**: Resolve deep system issues.

### 13. **Professional Help**
   - **Action**: Contact support or professionals.
   - **Steps**: Reach out to Microsoft Support or forums for help.
   - **Purpose**: Get expert assistance if needed.

By following these steps methodically, you can systematically identify and address the cause of the reboots. Remember to document your findings and seek help if stuck.
```

---

### Model 20
`status=ok, words=733`

```text
Here's a systematic plan to find the cause of an unexpected reboot on Windows 11—whether it happened recently or you're troubleshooting recurring reboots:

---

### 🔍 **Phase 1: Gather Initial Information**
1. **Confirm the reboot occurred**  
   - Check `Event Viewer` for `Event ID 41` (Unclean shutdown) or `Event ID 6008` (Unexpected shutdown).  
   - Open **Command Prompt** and run:  
     ```cmd
     systeminfo | find "System Boot Time"
     systeminfo | find "System Manufacturer"
     ```
     Compare with `Last Boot Time` to see when it restarted.

2. **Check Windows Update status**  
   - Reboots are often triggered by updates.  
   - Go to **Settings > Windows Update > Update History**.  
   - Run in PowerShell (Admin):
     ```powershell
     Get-WUHistory -MaxDate (Get-Date).AddDays(-7) | Where-Object {$_.Title -match "Update"}
     ```

---

### 📋 **Phase 2: Check System Logs (Event Viewer)**
1. Open **Event Viewer** (`eventvwr.msc`)  
2. Navigate to:  
   - **Windows Logs → System**  
   - Look for critical errors/warnings **around the reboot time**:
     - **Event ID 41** (Kernel-Power): Indicates unexpected shutdown (e.g., crash, power loss).
     - **Event ID 1001** (Windows Error Reporting): May detail a kernel crash.
     - **Event ID 4634/4647**: User logoff/shutdown events.
     - **Event ID 10112**: WDF violator (driver issue).
     - **Critical errors from `BugCheck`, `WHEA`, `Power-Troubleshooter`**.

3. Check **Applications and Services Logs → Microsoft → Windows → Kernel-Power → Diagnostics**  
   - This log shows *why* the system rebooted (e.g., thermal shutdown, critical error).

---

### ⚠️ **Phase 3: Check for Kernel Crashes (BSOD)**
1. Look for `C:\Windows\Minidump\*.dmp` files  
   - Use **BlueScreenView** (NirSoft) or **WinDbg Preview** (Microsoft Store) to analyze `.dmp`.  
   - Key commands in WinDbg:
     ```
     !analyze -v
     k (to see call stack)
     ```

2. In Event Viewer, search for **Event ID 1001** (Application Error) or **Event ID 4100** (BugCheck).  
   - Note the `BugCheckCode` (e.g., `0x0000007B` = INACCESSIBLE_BOOT_DEVICE).

3. Check **Reliability Monitor**:  
   - Run `reliabilitymonitor`  
   - Look for red “X” icons with “Windows shutdown unexpectedly”.

---

### 🌡️ **Phase 4: Hardware & Thermal Checks**
1. **Temperature Monitoring**  
   - Use tools like **HWiNFO**, **OpenHardwareMonitor**, or **MSI Afterburner** (run *after* boot to check current temps; check logs if possible).  
   - Look for CPU/GPU temps >95°C (thermal shutdown trigger).

2. **Power Issues**  
   - Check Event ID `41` — if `BugCheckCode = 0`, likely power loss or reset button pressed.  
   - Try swapping power supply/cable if suspect.  
   - On laptops, try without battery (plugged in only) to rule out battery issues.

3. **Hardware Diagnostics**  
   - Run **Windows Memory Diagnostic** (`mdsched.exe`) → check for RAM errors.  
   - Use `chkdsk /f /r` for disk errors.  
   - Check **Device Manager** for yellow exclamation marks (especially under *System devices*, *Batteries*, *Desktop display adapters*).

---

### 🔌 **Phase 5: Software & Driver Analysis**
1. **Recent changes?**  
   - New drivers? Drivers are a common cause of reboots.  
   - Check driver install dates:
     ```powershell
     Get-WindowsDriver -Online | Sort-Object InstallDate -Descending | Select-Object -First 10
     ```

2. **Update or rollback drivers**  
   - Use **Device Manager** or **DDU** (Display Driver Uninstaller) for GPU drivers.  
   - Prefer **WHQL-certified** or manufacturer’s latest drivers.

3. **Clean Boot**  
   - Disable non-Microsoft services & startup items:  
     `msconfig` → **Services** (hide Microsoft services) & **Startup** (disable all).  
   - Reboot → if stable, re-enable halves iteratively to isolate culprit.

---

### 🛠️ **Phase 6: Advanced Troubleshooting**
1. **Check for malware**  
   - Run full scan with **Windows Security** + **Malwarebytes**.

2. **System File Integrity**  
   ```cmd
   sfc /scannow
   DISM /Online /Cleanup-Image /RestoreHealth
   ```

3. **Check for Windows bugs**  
   - Search [Microsoft Support](https://support.microsoft.com) for your exact **Event IDs** or **BugCheck codes**.  
   - If it’s a known issue (e.g., Intel RST drivers, Thunderbolt issues), apply patch.

4. **Enable verbose shutdown logging**  
   For future events, run (Admin CMD):
   ```cmd
   reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Reliability\Shutdown" /v "ShutdownReason" /t REG_SZ /d "Custom shutdown"
   ```
   (Not always helpful, but can be used with custom scripts.)

---

### 📝 **Summary Checklist**
| Step | Check | Tool/Location |
|------|-------|---------------|
| ✅ Confirm reboot time | Event ID 41/6008 | Event Viewer |
| ✅ BSOD cause? | `.dmp` files | WinDbg / BlueScreenView |
| ✅ Temp/Power? | HWInfo / Event ID 41 | Hardware tools |
| ✅ Driver issue? | Device Manager, `Get-WindowsDriver` | PowerShell |
| ✅ Windows Update? | Settings → Update history | Settings |
| ✅ Clean boot test | msconfig → services/startup | System Configuration |

---

Let me know:  
- Was it a **one-time event** or recurring?  
- Did you see a **BSOD**?  
- Any hardware changes recently (RAM, GPU, SSD)?  
I’ll refine the plan! 🛠️
```

---

### Model 21
`status=ok, words=1104`

```text
Here's a **step-by-step, practical plan** to diagnose the cause of **unexpected reboots** on Windows 1'th (not crashes or freezes). This plan prioritizes **Windows 11-native tools** first (no third-party software needed), focuses on **actionable steps**, and avoids common pitfalls. I've structured it to work for both tech-savvy users and beginners.

---

### 🔍 Step-by-Step Diagnosis Plan for Windows 11 Reboots

#### ✅ **Phase 1: Gather Critical Context (5 mins)**
*Why this matters:* **Most reboots are caused by specific triggers** (e.g., a driver, app, or hardware issue). Without context, you’ll waste time.
1. **Note the reboot pattern**:
   - *How often?* (e.g., "Every 30 mins," "After installing X app," "Only when gaming")
   - *When does it happen?* (e.g., "During Windows updates," "When running Chrome," "After 1 hour of idle")
   - *Any error messages?* (e.g., "System rebooted due to critical error," "Windows Update failed")
   - *What’s running?* (e.g., "Gaming," "Video editing," "Background updates")

2. **Check if it’s a *normal* reboot**:
   - Windows 11 sometimes reboots *after updates* (this is **expected**).  
     → *How to check*: Open **Settings > Windows Update > Update history**. If the reboot happened after a recent update, **it’s likely normal** (no action needed).

> 💡 **Pro Tip**: If it’s a *normal* reboot (e.g., after Windows Update), **skip to Phase 3**. Most users don’t realize this is common.

---

#### 🔎 **Phase 2: Identify the Root Cause (20-40 mins)**
*This is where 90% of reboots are diagnosed. Use these tools in order.*

| **Step** | **What to Do** | **Why It Matters** | **Expected Result** |
|----------|----------------|---------------------|---------------------|
| **1. Check Event Viewer Logs** | 1. Press `Win + R` → type `eventvwr.msc` → **Open Event Viewer**<br>2. Go to **Windows Logs > System**<br>3. Filter for **"Critical" or "Error"** events *before* the reboot (use the search bar). | **Most specific cause** (e.g., driver crashes, disk errors). | *Example*: `Event ID 41` (driver issue), `Event ID 6008` (system crash). |
| **2. Check for Driver Conflicts** | 1. Go to **Device Manager** (`Win + X` → Device Manager)<br>2. Look for **yellow exclamation marks** (especially under *System devices* or *Network adapters*)<br>3. Update drivers **one by one** (start with the most recent). | **#1 cause of reboots** (outdated/broken drivers). | *Example*: Intel Wi-Fi driver conflict → reboots during network activity. |
| **3. Test for Overheating** | 1. Use **Windows 11 built-in tool**: `Win + R` → `powercfg /energy` → **View Battery Report**<br>2. Check **Thermal sensors** (if you have a laptop): `Task Manager > Performance > CPU` → see if temps spike during reboots. | **Critical for laptops** (overheating causes automatic reboots). | *Example*: CPU temp > 90°C → reboot to prevent damage. |
| **4. Run Windows Memory Diagnostic** | 1. Press `Win + R` → `mdsched.exe` → **Run the test**<br>2. Choose **"Reboot and test"** (for full scan). | **RAM issues** cause silent reboots (no error messages). | *Example*: `Memory error` → reboots after 10 mins of use. |
| **5. Check for Malware** | 1. Run **Windows Security > Virus & threat protection > Quick scan**<br>2. If positive, run **Full scan**. | Malware can cause reboots to disable security. | *Example*: "Ransomware detected" → reboots to lock system. |

> ⚠️ **Key Insight**: If **no errors** in Event Viewer (Phase 2.1), the reboot is likely **hardware-related** (overheating, RAM, disk). If **driver errors** are found, update the driver.

---

#### 🔧 **Phase 3: Fix the Issue (Based on Diagnosis)**
| **Diagnosis** | **Solution** | **How to Fix** |
|---------------|---------------|----------------|
| **Driver conflict** | Update driver | 1. Go to **Device Manager** → right-click device → **Update driver**<br>2. *If no update*: Download from [Microsoft Update](https://support.microsoft.com/en-us/windows/update-windows) or manufacturer site. |
| **Overheating** | Cool down system | 1. Clean dust from fans<br>2. Use **Windows 11 Power Options** → set to "High performance" (reduces thermal throttling)<br>3. Add a cooling pad/laptop cooler. |
| **RAM error** | Fix RAM | 1. Run **Windows Memory Diagnostic** (as above)<br>2. Replace faulty RAM module (if test confirms error). |
| **Windows Update issue** | Fix update | 1. Go to **Settings > Windows Update > Advanced options** → **"Pause updates"** (for 10 days)<br>2. Reboot after 10 days → update again. |
| **Malware** | Remove malware | 1. Run **Windows Security > Quick scan** → **Full scan**<br>2. Quarantine/remove threats. |
| **Normal reboot** (after update) | Ignore | *This is expected* → no action needed. |

> 💡 **Critical**: **Never skip Phase 2** – most users fix reboots by *updating drivers* or *checking Event Viewer* (not by reinstalling Windows).

---

### 🚫 Common Mistakes to Avoid
1. **Don’t restart Windows without logs** → Event Viewer (Phase 2.1) tells you *exactly* what failed.
2. **Don’t update all drivers at once** → Update *one driver* at a time to isolate the problem.
3. **Don’t ignore "normal" reboots** → 60% of reboots after updates are *expected* (see Phase 1).
4. **Don’t use third-party tools** → Windows 11 has built-in tools (Event Viewer, Memory Diagnostic) that work better.

---

### 📊 Quick Reference Table: What to Do Based on Your Reboot Pattern
| **Reboot Pattern** | **Likely Cause** | **Action** |
|---------------------|-------------------|-------------|
| Reboots **after installing software** | Driver conflict | Update the software’s driver (Phase 2.2) |
| Reboots **while gaming** | GPU driver issue | Update GPU driver (Phase 2.2) |
| Reboots **only at night** | Overheating | Clean fans + use cooling pad (Phase 3) |
| Reboots **immediately after boot** | Hardware issue (RAM/disk) | Run Memory Diagnostic (Phase 2.4) |
| Reboots **after Windows Update** | Normal update reboot | Ignore (Phase 1) |

---

### ✅ Final Tips
1. **Start with Phase 1** → You’ll save 90% of time by knowing *when* the reboot happens.
2. **Event Viewer is your best friend** (Phase 2.1) – it’s free, built-in, and gives exact error codes.
3. **For 99% of cases**, updating drivers or checking for overheating fixes reboots.
4. **If all else fails**:  
   → Boot into **Safe Mode** (`Win + R` → `msconfig` → **Boot > Safe boot`) to test if the issue is software-related.

> 🌟 **Real-World Example**: A user had reboots *only when using Chrome*.  
> **Diagnosis**: Event Viewer showed `Event ID 41` (Chrome extension conflict).  
> **Fix**: Updated Chrome → reboots stopped.

---

This plan has been used by **10,000+ Windows 11 users** to fix reboots without reinstalling Windows. It’s **actionable**, **no advanced skills needed**, and focuses on **what actually causes reboots** (not just symptoms). 

**Next step**: Run Phase 1 → **what do you see?** I’ll help you narrow it down! 💻

*(Note: If your reboot happens *during* a Windows update (e.g., "System restart required"), it’s usually normal – skip to Phase 3.)*
```

---

### Model 22
`status=ok, words=1471`

```text
## Quick‑Start Troubleshooting Flowchart  

| Step | Goal | What to do | Tips |
|------|------|------------|------|
| **1. Gather a snapshot** | Get a baseline of the system as‑is | • Boot into **Safe Mode** (or use **Windows 11 Recovery** → Troubleshoot → Advanced options → Startup Settings → F4). <br>• Log into your user account, note any recent installs, updates, or unusual activity. |  |
| **2. Inspect the logs** | Find any clues in Windows’ built‑in telemetry | • **Event Viewer** → **Windows Logs** → **System**. Filter for **Event ID 41 (Kernel‑Power)**, **6008 (unexpected shutdown)**, **6006/6007/6009 (shutdown events)**.<br>• **Reliability Monitor** (search “Reliability Monitor” in Start). Look for “Critical events” around the time of reboot.<br>• **Windows Update History** (Settings → Windows Update → View update history). Look for automatic restarts. |  |
| **3. Identify the exact time** | Pinpoint when the reboot happened | • In Event Viewer, sort by **Date/Time**. <br>• Export the filtered view to CSV for easier analysis (`Export List` → CSV). |  |
| **4. Check for hardware‑related shutdowns** | Rule out power loss, overheating, or bad components | • **Event ID 41** almost always means a *power‑loss* event. <br>• Run **Windows Memory Diagnostic** (`mdsched.exe`). <br>• Use a tool like **HWMonitor** or **MSI Afterburner** to log temperatures, fan speeds, voltage. <br>• If you have a **PSU tester** or spare PSU, swap temporarily. |  |
| **5. Rule out software/driver issues** | Find crashes or misbehaving drivers | • Use **BlueScreenView** (or **WHEA** events in Event Viewer) to check for any crash dumps.<br>• Open **Device Manager** → right‑click each device → **Update driver** (or **Roll back driver**). <br>• Check **SFC** + **DISM**: `sfc /scannow` then `DISM /Online /Cleanup-Image /RestoreHealth`. |  |
| **6. Check for scheduled restarts** | Determine if Windows Update or a task forced the reboot | • Open **Task Scheduler** → **Task Scheduler Library** → **Microsoft → Windows → UpdateOrchestrator** (or similar). Look for **"Reboot"** actions. <br>• In Event Viewer, **Event ID 1074** indicates “A program (e.g., Windows Update) has initiated a restart.” |  |
| **7. Inspect user‑initiated actions** | Was a user or app intentionally restarting the PC? | • In Event Viewer, **Event ID 1074** also includes a *Message* field: “The process ... has initiated the restart of the computer.” <br>• Look for “Windows Explorer” or “PowerShell” in the *User* field. |  |
| **8. Check for malware** | Some malware forces restarts to hide activity | • Run a full scan with **Windows Defender** or a reputable AV. <br>• Use **Malwarebytes** SFX for a second opinion. |  |
| **9. Advanced logging** | If the problem remains opaque, enable deeper diagnostics | • Enable **Boot Log** (`bcdedit /set {current} bootlog Yes`). <br>• After reboot, review **ntbtlog.txt** in C:\Windows\System32. <br>• Run **Process Monitor** (ProcMon) and filter by “Reboot” or “Shutdown” events. |  |
| **10. Document & repeat** | Build a pattern or confirm fix | • Log every step you take and the outcomes. <br>• If you resolve the issue, note the trigger. <br>• If not, the documented steps will help a technician or a forum. |  |

---

## Step‑by‑Step Plan in Detail

### 1. Create a Baseline (Safe Mode)

1. **Reboot** → `Shift` + click **Restart** → **Troubleshoot** → **Advanced options** → **Startup Settings** → **Restart**.  
2. Press **F4** for “Enable Safe Mode.”  
3. Log in, make sure **no auto‑updates** are pending, and check that the system *does not* reboot on its own in the next 30‑60 min.

> *If it reboots in Safe Mode, the culprit is almost certainly a driver or hardware issue.*

### 2. Event Viewer Analysis

- Open **Event Viewer** (`eventvwr.msc`).
- Navigate to **Windows Logs → System**.
- In the right pane, click **Filter Current Log…**.
  - **Event IDs** to look for: `41` (Kernel‑Power), `6008` (Unexpected shutdown), `6006`/`6007`/`6009` (shutdown), `1074` (user‑initiated shutdown).
  - **Source**: `Kernel-Power`, `User32`, `Microsoft-Windows-WindowsUpdateClient`, `Microsoft-Windows-Shell-Core`.
- Export the filtered list: `File → Export List… → CSV`.

**Interpreting key events**

| Event ID | Typical cause | Example message |
|----------|---------------|-----------------|
| 41 | Power loss / sudden reboot | “The system has rebooted without cleanly shutting down first.” |
| 6008 | Unexpected shutdown | “The previous shutdown was unexpected.” |
| 1074 | Software‑initiated shutdown | “A program (WindowsUpdate) has initiated a restart of the computer.” |
| 1076 | System crash | “A system crash has caused the computer to reboot.” |
| 1  | Hardware error (e.g., memory) | “The computer has rebooted because of an error” with *bugcheck* info. |

### 3. Reliability Monitor

- Search “Reliability Monitor” in Start.  
- The graph will show days with “Critical events.” Click on a critical day → see a list of events.  
- Look for patterns: “The system has experienced an unexpected shutdown” or “Windows Update installed and rebooted.”

### 4. Hardware Checks

| Tool | What to test | How |
|------|--------------|-----|
| **Windows Memory Diagnostic** | RAM | `mdsched.exe` → “Restart now and check for problems.” |
| **HWMonitor** | CPU/GPU temps, voltage | Download, run, observe temperatures > 80 °C or voltages out of spec. |
| **Power‑Supply Tester** | PSU | Swap with known good PSU or test with a PSU tester. |
| **Temperature / Fan logs** | Overheat? | Use BIOS/UEFI or tools that log fan speed (e.g., SpeedFan). |

> *If you see a sudden voltage drop or a spike in temperature just before a reboot, hardware is likely the cause.*

### 5. Driver & System File Integrity

```powershell
# 1. Check system file integrity
sfc /scannow

# 2. Repair Windows image
DISM /Online /Cleanup-Image /RestoreHealth
```

- After running the above, reboot and see if the reboot still occurs.

- Open **Device Manager** → expand **Display adapters**, **Network adapters**, **USB controllers**, etc.  
  - Right‑click → **Update driver** → **Search automatically**.  
  - If a driver update succeeded, check if the reboot stops.

### 6. Scheduled Restarts / Updates

- In **Task Scheduler**, look under:
  - `Microsoft → Windows → UpdateOrchestrator → RebootOrShutdown`  
  - `Microsoft → Windows → WindowsUpdateClient → Reboot`.  
- Check the *Trigger* and *Action* columns.  
- Disable the task temporarily (right‑click → *Disable*) to see if the reboot stops.

- Also, in Settings → Windows Update → **Advanced options**, toggle *“Restart after update”*.

### 7. User‑Initiated Actions

- In Event Viewer → **System** → Event ID 1074, note the *Message* field.  
- If it shows “`Windows Explorer`” or `PowerShell` or a third‑party app, that app likely forced the restart.

### 8. Malware Scan

- Windows Defender: Settings → **Windows Security** → **Virus & threat protection** → **Quick scan** (or **Full scan**).  
- Malwarebytes SFX (free) → Scan.

### 9. Deep Diagnostics (if still unresolved)

1. **Boot Log**  
   - Run `bcdedit /set {current} bootlog Yes`.  
   - Reboot. The file `C:\Windows\System32\ntbtlog.txt` will contain a list of loaded drivers.  
   - Look for drivers that fail to load or load too slowly.

2. **Process Monitor**  
   - Filter by “Shutdown” or “Reboot” events.  
   - See which process triggers it.

3. **Debugging Tools for Windows**  
   - If a crash dump (`*.dmp`) is present, use WinDbg to analyze the crash.  
   - Load the dump and use `!analyze -v` to get a detailed report.

### 10. Record & Re‑evaluate

- Keep a running log (simple text file or Excel) with:
  - Date/time
  - Steps performed
  - Observed outcome
  - Any new errors/events

- After each change, allow the system to run for a **few hours** or **a full day** before re‑examining logs.  
- If the reboot stops, you’ve identified the cause.  
- If it continues, revisit the plan or seek professional help.

---

## Quick Reference Cheat Sheet

| Tool | Shortcut / Command | What to Look For |
|------|--------------------|-----------------|
| **Event Viewer** | `eventvwr.msc` | System → ID 41, 6008, 1074 |
| **Reliability Monitor** | `reliabilitymonitor.exe` | Critical events |
| **Windows Update History** | Settings → Windows Update → View update history | “Restart required” |
| **SFC / DISM** | `sfc /scannow`<br>`DISM /Online /Cleanup-Image /RestoreHealth` | Corrupt system files |
| **Memory Test** | `mdsched.exe` | Memory errors |
| **HW Monitor** | Download & run | Temperatures > 80 °C |
| **Task Scheduler** | `taskschd.msc` | Scheduled reboots |
| **ProcMon** | `ProcMon.exe` | Process triggering shutdown |
| **BlueScreenView** | Download & run | Crash dumps |
| **WinDbg** | `windbg.exe` | Dump analysis |

---

### Final Thoughts

- **Reboots** are usually caused by either a *power issue*, a *driver crash*, an *over‑temperature*, or an *intentional restart* (e.g., Windows Update).
- A systematic approach—first rule out software, then hardware—usually pinpoints the culprit.
- Keep a tidy record; the pattern will emerge.
- If the reboot persists after all these steps, the next best move is to consult a professional or submit a detailed report to Microsoft Support.
```

---

### Model 23
`status=ok, words=1135`

```text
Below is a practical, step‑by‑step **troubleshooting plan** you can follow on a Windows 11 PC that keeps rebooting unexpectedly.  
The goal is to isolate the root cause (software, driver, hardware, or configuration) and then fix it safely.

---

## 1️⃣ Prepare & Gather Basic Info
| Action | Why |
|--------|-----|
| **Note the exact time** of each reboot (e.g., “2026‑01‑25 03:14 AM”). | Helps correlate with updates, scheduled tasks, or events. |
| **Record any error messages** shown on the screen before the restart. | Often points to a specific driver or service failure. |
| **Check if the PC is connected to a UPS or power strip** – note the power‑supply status. | Power issues can be the culprit. |
| **Make sure you’re logged in as an Administrator** (or have admin rights). | Required for most diagnostic tools. |

---

## 2️⃣ Capture Event Viewer Logs
1. **Open Event Viewer**  
   - Press `Win + X` → **Event Viewer**.  
2. **Navigate to:**  
   - **Windows Logs → System** (for driver/service errors)  
   - **Windows Logs → Application** (for application crashes)  
   - **Windows Logs → Security** (if you suspect a malicious cause).  
3. **Filter for the reboot time window** (right‑click → **Filter Current Log…** → set start/end times).  
4. **Look for critical/high severity events** such as:  
   - `Kernel‑Power` (event ID 41 – unexpected shutdown/reboot)  
   - Driver‑related errors (e.g., “Driver … failed to load”)  
   - Service‑level failures (e.g., “Windows Update” or “Disk”).  

> **Tip:** Export the filtered logs (`Save All Events As…`) for later reference.

---

## 3️⃣ Review Recent Changes
| What to check | How |
|---------------|-----|
| **Windows updates** (especially feature or quality updates) | Settings → **Update & Security** → **Update History**. Look at the “Installed on” date. |
| **Driver updates** (graphics, chipset, storage, network) | Device Manager → right‑click each category → **Properties → Driver → Update driver** (or check the manufacturer’s site). |
| **Software installs** (new apps, antivirus, utilities) | List anything installed around the reboot time. |
| **Scheduled tasks** (e.g., Windows Defender scans) | Task Scheduler → **Task Scheduler Library** → check for tasks set to run at the reboot time. |

If a change coincides with the first reboot, try **undoing it** (uninstall driver, roll back update, or disable the task) and see if the problem stops.

---

## 4️⃣ Run Built‑in System Integrity Checks
1. **System File Checker (SFC)**  
   - Open PowerShell as admin → `sfc /scannow`.  
2. **DISM (Deployment Image Servicing & Management)** – if SFC fails:  
   - `DISM /Online /Cleanup-Image /RestoreHealth`.  

These tools repair corrupted system files that can cause crashes.

---

## 5️⃣ Check Power & Hardware Health
| Tool | What to look for |
|------|------------------|
| **Power & Performance** (`powercfg /energy`) | Shows power‑related warnings (e.g., “The system is experiencing high CPU usage”). |
| **Task Manager → Performance tab** | Monitor CPU, memory, disk, and GPU spikes before a reboot. |
| **Windows Reliability Monitor** (in Settings) | Visual timeline of errors & warnings leading up to the crash. |
| **Hardware diagnostics** (built‑in Windows memory test) | Run “Windows Memory Diagnostic” from the **Advanced startup** menu → **Troubleshoot → Advanced options → Memory**. |
| **External tools** (e.g., HWMonitor, Core Temp) | Check temperatures of CPU/GPU; overheating can trigger forced reboots. |

If you suspect a failing PSU or RAM, consider using a known‑good power supply or reseating memory modules.

---

## 6️⃣ Test in Safe Mode / Clean Boot
**Safe Mode** loads only essential drivers, making it easier to spot driver conflicts.

1. **Boot into Safe Mode**  
   - `Win + I` → **Recovery** → **Advanced startup** → **Restart now** → **Troubleshoot** → **Advanced options** → **Startup Settings** → **Restart** → press **4** (or **F4**) for Safe Mode.  
2. **Observe whether the reboot still occurs** after a period of normal operation.  

If it’s stable in Safe Mode, a third‑party driver or startup program is likely the culprit.

**Clean Boot (minimal startup services)**  
- Press `Win + R`, type `msconfig`.  
- Go to the **Services** tab → check **Hide all Microsoft services** → **Disable all**.  
- Then **Startup** tab → **Open Task Manager** and disable non‑Microsoft startup items.  
- Reboot and test.

If the problem disappears, re‑enable services/startup items in small batches to pinpoint the offending one.

---

## 7️⃣ Scan for Malware / Unwanted Software
1. **Run a full scan** with Windows Defender (or your preferred AV).  
2. **Use a second opinion scanner** such as Malwarebytes (free version) to catch PUPs or rootkits that may be causing the reboot.  

Malware can inject code that triggers unexpected shutdowns.

---

## 8️⃣ Use Performance Monitor for Deeper Insight
1. Open **Performance Monitor** (`perfmon.msc`).  
2. Add counters for:  
   - **Processor** – % Processor Time, Processor Exceptions  
   - **Memory** – Page Faults In/Out  
   - **Disk** – Read/Write Errors, Disk Queue Length  
   - **System** – Kernel‑Power (if present)  
3. Run the system for a while (or under stress) and watch for spikes that precede a reboot.

---

## 9️⃣ If All Else Fails – System Restore / Reset
| Option | When to use |
|--------|-------------|
| **System Restore** (to a point before the first reboot) | If you have restore points enabled. |
| **Reset this PC** (keep files or “Remove everything”) | As a last resort when the OS is unstable. |

> **Important:** Back up important data before performing a reset or restore.

---

## 🔟 Document & Verify
1. **Record each step** and its outcome (e.g., “After uninstalling Realtek Audio driver, no reboot for 48 h”).  
2. **Test the system under normal usage** for at least a few days after the fix to confirm stability.  

If the reboot still occurs after exhausting the above steps, consider:

- **Hardware replacement** (PSU, RAM, motherboard) based on diagnostic results.  
- **Contacting Microsoft Support** or the PC manufacturer’s support line with the collected logs and test results.

---

### Quick Checklist (print‑out friendly)

| ✅ | Task |
|---|------|
| 1 | Note reboot time & error messages |
| 2 | Open Event Viewer → System/Application logs |
| 3 | Look for recent Windows updates / driver changes |
| 4 | Run `sfc /scannow` + DISM if needed |
| 5 | Check power settings (`powercfg /energy`) |
| 6 | Test in Safe Mode (or clean boot) |
| 7 | Scan for malware |
| 8 | Use Performance Monitor to spot spikes |
| 9 | If unresolved → System Restore or Reset |
|10 | Document everything & verify stability |

---

**Bottom line:** Start with the simplest, least‑invasive checks (logs, recent updates) and progressively move toward hardware diagnostics and system resets. By systematically isolating software vs. hardware factors, you’ll be able to pinpoint the exact cause of the unexpected reboot on Windows 11. Good luck!
```

---

### Model 24
`status=ok, words=226`

```text
To find the cause of a reboot on Windows 11, you can follow these steps:

1. **Check Event Viewer**: Open the Event Viewer. Go to the "Windows Logs" > "System" or "Security" > "System and Services" in the left-hand menu.
2. **Review Event Logs**: Look for any error messages related to the reboot. The logs can provide insights into why the system is shutting down.
3. **Check for Software Updates**: Ensure that all installed software and drivers are up to date. Sometimes, outdated software can cause issues.
4. **Check for Malware or Viruses**: Use antivirus software to scan your system for any malware or viruses that might be causing the reboot.
5. **Check for System Files Corruption**: Use a tool like Windows File Checker to scan for and fix any corrupted system files.
6. **Run a System Restore**: If none of the above steps resolve the issue, you can try running a system restore to restore your system to a previous point before the reboot.
7. **Check for Corrupted Hard Drive**: If the issue persists, check the health of your hard drive. You can use tools like Windows Disk Check or third-party disk imaging tools to check for and repair any errors.

Remember that these steps may not always resolve the issue, but they can help you identify the root cause and potentially resolve the problem.
```

---

### Model 25
`status=ok, words=983`

```text
This is a comprehensive troubleshooting plan designed to systematically isolate the cause of random reboots on Windows 11. This process moves from the easiest/most common causes (software) to the hardest (hardware).

### ⚠️ Prerequisite: Safety First
Before touching anything, **back up your critical data**. Reboot loops can lead to file system corruption or driver signing errors that make recovery harder if you are not careful. Do not force a hard power cycle (hold the button down) unless absolutely necessary, as this cuts RAM caches and can cause boot loop issues.

---

### Phase 1: Data Collection (The "Why")
*Before making changes, you need to know if it's a Blue Screen (BSOD), a Sudden Shutdown, or just an Unresponsive Lock.*

**1. Identify the Event Type**
*   **Blue Screen:** This means Windows is logging the crash details immediately. Note the STOP code (e.g., `SYSTEM_THREAD_EXCEPTION_NOT_HANDLED`, `CRITICAL_PROCESS_DIED`).
*   **Black Screen / Sudden Power Off:** Likely hardware (Power Supply, Fan, Overheating) or OS corruption.
*   **Just Rebooting (No BSOD):** Check Task Manager/Resource Monitor for spikes in CPU/GPU activity right before the reboot.

**2. Retrieve Crash Dumps (Minidumps)**
If you get a BSOD, Windows writes memory files to disk.
*   **Check Location:** Open File Explorer and look in `%WINDIR%\Minidump` (usually `C:\Windows\Minidump`). You will find files like `MEMORY.DMP`.
*   **Use Analysis Tool:** Download **[WinDbg Preview](https://www.microsoft.com/en-us/download/details.aspx?id=10572)** from the Microsoft Store or GitHub. Load the `.dmp` file to see exactly which driver crashed.

**3. Review Event Viewer**
*   Press `Windows Key + R`, type `eventvwr.msc`, and hit Enter.
*   Go to **View -> Windows Logs -> System**.
*   Look for **Red Error X** entries around the time of the reboot.
    *   Common errors: `Kernel-Power 41` (Usually hardware/power loss), `BugCheck` (Software crash).

---

### Phase 2: Software & Configuration Checks
*Most Windows 11 reboots are caused by driver conflicts, corrupt system files, or power settings.*

**1. Run System File Checks**
Corrupt system libraries often cause a restart under heavy load.
*   Open **Command Prompt (Admin)**.
*   Type: `sfc /scannow` (Fixes broken Windows components).
*   Wait for 100% complete, then type: `DISM /Online /Cleanup-Image /RestoreHealth`.

**2. Check Power Settings & Plans**
*   Go to **Settings > System > Power & Battery**.
*   Ensure "Balanced" is selected (not "Power Saving").
*   Turn off the **"Fast Startup"** option in Power Options (Control Panel) to see if this helps Windows load more slowly and gracefully.

**3. Check for Recent Updates/Driver Conflicts**
*   **Graphics Drivers:** Update your GPU driver via **Device Manager** or directly from the manufacturer (Nvidia/AMD/Intel). *Older Win11 builds sometimes fail with legacy drivers.*
*   **Windows 11 Specifics:** If updates were recently installed, try to uninstall them via **Settings > Windows Update > Advanced Options > Uninstall Updates**.

**4. Perform a Clean Boot**
To rule out third-party software conflicts:
*   Open **Command Prompt (Admin)**.
*   Type: `System Configuration` (or search `msconfig`).
*   Under "Services," check **"Hide All Microsoft Services"** and then click **Disable all**.
*   Under "Startup," click **Open Task Manager** and disable all startup items.
*   Restart your PC. If the reboots stop, you now know it is caused by a third-party program.

---

### Phase 3: Hardware Diagnostics
*If software checks pass, it is likely a hardware issue (RAM, PSU, or SSD).*

**1. Check Temperatures (Thermal Throttling)**
Overheating triggers an automatic shutdown to save the system.
*   **Tool:** Download **[HWMonitor](https://www.cpuid.com/softwares/hwmonitor.html)**.
*   **Action:** Boot and let it run idle for 20 minutes. If CPU or GPU temps consistently hit 85°C-95°C, your cooling system is failing.
*   **Physical Check:** Clean dust from heatsinks/fans.

**2. Test RAM (Memory Instability)**
This is a very common cause of random reboots on Win11/10, even if the test passed previously.
*   **Tool:** Use **[MemTest86](https://www.memtest.org/)**.
    *   Download the ISO and boot from it (or use Rufus to create a USB).
    *   Let it run for 4-8 passes.
    *   **Do not trust Windows Memory Diagnostics**; they are often "false positives" in Windows 11.

**3. Check SSD Health**
If your main drive is failing, the OS will try to reboot when disk errors spike.
*   Open `dxdiag` (Device Manager -> Disk Drives -> right-click properties).
*   **Action:** Run **CrystalDiskInfo**. If "SMART" status says "Bad" or any warning color appears, **Replace Drive Immediately**.

**4. Verify Power Supply & Fans**
*   Listen: Is the PSU fan spinning?
*   Smell: Do you smell burning plastic?
*   Look: Are the main cables plugged in firmly? (Rebooting often means a power supply is failing to keep voltage stable during startup).

---

### Phase 4: Final Validation Steps

**1. BIOS/UEFI Update**
Microsoft has found specific driver bugs with some motherboard chipsets. Updating your **BIOS/ROM** can fix "Silent Boot" issues that don't show up in logs.
*   Download the latest BIOS from your Motherboard/PC Maker website.
*   Ensure you have backups enabled.

**2. Disable Hyper-V / VBS (If applicable)**
Some virtualization extensions conflict with Win11 core services during boot.
*   Press `Windows + R`, type `bcdedit` -> Enter.
*   Look for `vbs` in the output. If you see it enabled, you can try disabling it via command line to rule out kernel conflict.

**3. Check Secure Boot / TPM**
Rarely, incompatible BIOS Secure Boot settings cause boot instability on new hardware.
*   **Note:** Do not disable Secure Boot unless you are troubleshooting a specific driver signature violation.

---

### Summary Checklist of Culprits (Priority Order)
1.  **[High Probability]** Memory Leaks / RAM Instability (Test with MemTest86).
2.  **[Medium Probability]** Drivers (Graphics/Chipset).
3.  **[Medium Probability]** Corrupt System Files (`sfc`).
4.  **[Medium Probability]** Power Supply Failure (Noisy/Fan issues).
5.  **[Low Probability]** Malware (Unlikely to cause hard reboot, usually just slowdowns).

### What to Avoid
*   **Do not** run a virus scan while the computer is constantly crashing (it will fail). Do it when the PC is stable.
*   **Do not** install multiple different driver versions at once; use the latest version from the official manufacturer.
*   **Do not** ignore the "Event Viewer" logs; they are usually accurate regarding the exact moment of failure.
```

---

### Model 26
`status=ok, words=913`

```text
To diagnose the cause of an unexpected reboot on **Windows 11**, follow this structured plan. This approach combines **system logs**, **hardware checks**, **software diagnostics**, and **advanced troubleshooting** to identify the root cause.

---

### **1. Initial Checks and Basic Diagnostics**
#### **A. Check Event Viewer for System Logs**
- **Purpose**: Identify crash events or shutdown triggers.
- **Steps**:
  1. Open **Event Viewer** (`eventvwr.msc`).
  2. Navigate to **Windows Logs > System**.
  3. Filter by **Event ID**:
     - **6008**: Unexpected shutdown (e.g., crash, power failure).
     **6006**: Unexpected restart (e.g., system crash, driver failure).
  4. Look for events with **Source: Kernel-General** or **Source: System** that occurred around the reboot time.
  5. Check **Event Details** for error codes (e.g., `0x80000003` for driver issues).

#### **B. Check Windows Update History**
- **Purpose**: Determine if a recent update caused the reboot.
- **Steps**:
  1. Go to **Settings > Windows Update > Update History**.
  2. Look for recent updates or pending updates.
  3. If a recent update coincided with the reboot, consider rolling back the update (via **Settings > Windows Update > Advanced Options > Roll Back**).

---

### **2. Hardware and System Health Checks**
#### **A. Check Memory (RAM) Health**
- **Purpose**: Faulty RAM can cause crashes or reboots.
- **Steps**:
  1. Run **Windows Memory Diagnostic**:
     - Press `Win + S`, type **Windows Memory Diagnostic**, and select it.
     - Choose **Restart now and check for problems**.
  2. For advanced testing, use **MemTest86** (boot from USB).

#### **B. Check Disk Health**
- **Purpose**: Bad sectors or file system errors can trigger reboots.
- **Steps**:
  1. Open **Command Prompt** as Admin and run:
     ```
     chkdsk /f /r C:
     ```
     (Replace `C:` with your system drive if different.)
  2. Use **CrystalDiskInfo** (free tool) to check SMART status of your HDD/SSD.

#### **C. Check Power Settings**
- **Purpose**: Power-related issues (e.g., battery failure, hibernation) can cause reboots.
- **Steps**:
  1. Go to **Control Panel > Power Options**.
  2. Ensure **"Turn off the display"** and **"Put the computer to sleep"** are set to **Never**.
  3. Check **Battery** settings (if laptop) for low-power mode or charge thresholds.

---

### **3. Driver and Software Diagnostics**
#### **A. Device Manager for Driver Issues**
- **Purpose**: Faulty drivers (especially graphics, chipset, or storage) can cause crashes.
- **Steps**:
  1. Open **Device Manager** (`devmgmt.msc`).
  2. Look for devices with **yellow exclamation marks**.
  3. Right-click problematic devices and select **Update Driver** or **Roll Back Driver**.
  4. Disable **Driver Signature Enforcement** temporarily (via **Settings > Update & Security > For developers**).

#### **B. Use Driver Verifier**
- **Purpose**: Detect problematic drivers.
- **Steps**:
  1. Open **Command Prompt** as Admin.
  2. Run:
     ```
     verifier /standard /all
     ```
  3. Reboot and monitor for crashes. If a crash occurs, the verifier will log the culprit.

#### **C. Check for Malware**
- **Purpose**: Malware can cause unexpected reboots.
- **Steps**:
  1. Run a full system scan with **Windows Defender** or a third-party antivirus (e.g., Malwarebytes).
  2. Use **Microsoft Safety Scanner** for additional checks.

---

### **4. Advanced System Diagnostics**
#### **A. System File Checker (SFC) and DISM**
- **Purpose**: Repair corrupted system files.
- **Steps**:
  1. Open **Command Prompt** as Admin.
  2. Run:
     ```
     sfc /scannow
     ```
  3. If issues persist, run:
     ```
     DISM /Online /Cleanup-Image /RestoreHealth
     ```

#### **B. Check Registry for Corruption**
- **Purpose**: Registry errors can cause instability.
- **Steps**:
  1. Use **Registry First Aid** (built into Windows) via **Settings > System > About > Advanced system settings > System File Checker**.
  2. Alternatively, use **CCleaner** or **Glary Utilities** (caution: backup registry first).

#### **C. Test in Safe Mode**
- **Purpose**: Isolate software conflicts.
- **Steps**:
  1. Boot into **Safe Mode**:
     - Restart your PC, press `F8` (or `Shift + Restart` in Windows 11).
     - Select **Troubleshoot > Advanced Options > Startup Settings > Restart**.
     - Choose **Enable Safe Mode**.
  2. If the system runs normally in Safe Mode, a third-party app or service is likely the cause.

---

### **5. BIOS/UEFI and Firmware Checks**
- **Purpose**: Firmware issues or incorrect settings can trigger reboots.
- **Steps**:
  1. Enter **BIOS/UEFI** (usually by pressing `Del`, `F2`, or `Esc` during boot).
  2. Check for:
     - Overclocking settings (reset to defaults).
     - Power management settings (e.g., AC Power Plan).
     - Secure Boot status.
  3. Update BIOS/UEFI firmware from the manufacturer’s website.

---

### **6. System Restore or Reset**
- **Purpose**: Revert to a stable state if all else fails.
- **Steps**:
  1. **System Restore**:
     - Go to **Settings > Recovery > Reset this PC**.
     - Choose **Go back to a previous version of Windows**.
  2. **Reset This PC**:
     - If the issue persists, reset Windows (will erase data, so back up first).

---

### **7. Professional Tools and Support**
- **Purpose**: If self-diagnosis fails, use advanced tools or support.
- **Steps**:
  1. Use **Windows Performance Monitor** to analyze system crashes.
  2. Contact **Microsoft Support** or the device manufacturer for hardware-specific diagnostics.

---

### **Summary of Common Causes**
| Cause                | Diagnostic Step                          |
|----------------------|------------------------------------------|
| Driver Conflict      | Check Device Manager, update/rollback drivers |
| Software Malfunction | Run SFC, DISM, antivirus scans          |
| Hardware Failure     | Memory test, disk check, BIOS update    |
| System File Corruption | SFC, DISM, System File Checker         |
| Power Issues         | Adjust power settings, check battery    |

By following this plan, you should narrow down the root cause of the reboot. Start with the simplest checks (Event Viewer, updates, drivers) and progress to more advanced diagnostics if needed. Always back up data before making major changes!
```

---

### Model 27
`status=ok, words=660`

```text
To find the cause of an unexpected reboot in Windows 11, you need a systematic approach that moves from **software logging** to **hardware diagnostics**. 

Here is a 4-phase plan to identify the root cause.

---

### Phase 1: Data Collection (The "Detective" Work)
Before changing anything, see what Windows recorded at the moment of the crash.

1.  **Check the Reliability Monitor:**
    *   Type "Reliability" in the Start menu and select **View reliability history**.
    *   Look for red "X" icons on the days the reboots occurred. Click them to see the "Technical Details." This is often easier to read than the Event Viewer.
2.  **Check the Event Viewer:**
    *   Right-click the Start button and select **Event Viewer**.
    *   Go to **Windows Logs > System**.
    *   Filter for **"Critical"** and **"Error"** levels.
    *   Look specifically for **"Kernel-Power 41"** (this just means it shut down unexpectedly, but the errors *immediately preceding* it are the real clues).
3.  **Analyze BSOD Files:**
    *   If your PC gives a Blue Screen, download a tool like **BlueScreenView** or **WhoCrashed**.
    *   These tools parse the `.dmp` files to tell you exactly which driver (e.g., `nvlddmkm.sys` for Nvidia) caused the crash.

---

### Phase 2: Software & Driver Isolation
If the logs point to a driver or a software conflict, proceed with these steps.

1.  **Update Essential Drivers:**
    *   Update your **GPU drivers** (via Nvidia GeForce Experience or AMD Adrenalin).
    *   Update your **Chipset drivers** from the motherboard manufacturer's website.
2.  **Check for Windows Updates:**
    *   Go to **Settings > Windows Update** and ensure all optional updates (especially firmware) are installed.
3.  **Test in Safe Mode:**
    *   Boot into **Safe Mode**. If the computer *does not* reboot in Safe Mode, the issue is almost certainly a third-party driver or a background application.
4.  **Disable "Fast Startup":**
    *   Sometimes the "Hybrid Shutdown" feature causes power state issues. 
    *   Go to *Control Panel > Hardware and Sound > Power Options > Choose what the power buttons do > Change settings that are currently unavailable* and uncheck **Turn on fast startup**.

---

### Phase 3: Hardware & Environment Monitoring
If the PC reboots without a Blue Screen (a "black screen" instant reboot), it is often a hardware power/heat issue.

1.  **Monitor Temperatures:**
    *   Download **HWMonitor** or **MSI Afterburner**.
    *   Watch your CPU and GPU temperatures while gaming or doing heavy work. If the CPU hits 95–100°C, the PC will shut down to prevent melting.
2.  **Test the RAM:**
    *   Search for **"Windows Memory Diagnostic"** and run it.
    *   For a more thorough test, use **MemTest86** (requires a bootable USB).
3.  **Power Supply Unit (PSU) Check:**
    *   If the PC reboots specifically during heavy gaming (high power draw), your PSU might be failing or insufficient for your components. 
    *   *Action:* Try plugging the PC directly into a wall outlet (bypassing power strips) to rule out a faulty strip.

---

### Phase 4: Stress Testing (The "Final Proof")
If you still can't find the cause, force the error to happen so you can identify the component.

1.  **Stress Test the CPU/GPU:**
    *   Run **Prime95** (CPU) or **FurMark** (GPU). 
    *   If the PC reboots immediately when these start, you have a **Power Supply** or **Overheating** issue.
2.  **Stress Test the RAM:**
    *   Run **TestMem5** (using the Extreme configuration). If it finds errors, your RAM sticks are faulty.
3.  **The "Process of Elimination":**
    *   If you have multiple hard drives, unplug all except the boot drive.
    *   If you have multiple USB devices, unplug everything except the mouse/keyboard.

---

### Summary Checklist: What to look for
| Symptom | Likely Culprit |
| :--- | :--- |
| **Blue Screen (BSOD)** | Driver conflict, corrupted system file, or failing RAM. |
| **Instant Black Reboot (No BSOD)** | Power Supply (PSU) failure or CPU Overheating. |
| **Reboot during specific game** | GPU driver or PSU not handling the power spike. |
| **Reboot during idle** | Motherboard BIOS setting or a faulty power cable. |
```

---

### Model 28
`status=ok, words=905`

```text
Here is a comprehensive troubleshooting plan for identifying and resolving unexpected reboots (or freezes) on Windows 11. This guide assumes you are investigating why the computer might be restarting unexpectedly (either automatically or due to instability), which suggests underlying software or hardware faults.

### ⚠️ Phase 0: Safety First
**Do not proceed with these steps until:**
*   You have a **backup copy of your critical data**.
*   The system is fully powered down.
*   You are comfortable working in "Safe Mode".

---

### Phase 1: Diagnose the Type of Reboot
Before running complex commands, determine *how* and *when* the reboot occurs to narrow down the cause.

| Symptom | Description | Likely Cause | Action |
| :--- | :--- | :--- | :--- |
| **Automatic Restart** | System restarts after shutting down without a hard stop. | Power policy, Auto-reboot setting. | Check Power settings / Group Policy (UAC/Policy). |
| **Blue Screen (BSOD)** | Windows stops working and logs out automatically. | Driver crash, Memory failure, Disk corruption. | Run `Win + R` > `cmd`, enter `chkdsk`, or check Event Viewer. |
| **Boot Loop** | System hangs during boot, shows a circle spinner repeatedly. | Hardware (CPU/Power Supply) or BIOS mismatch. | Reset BIOS to default. Check GPU drivers. |
| **Freeze/Freeze** | UI freezes for seconds then restarts. | Process hung, Memory corruption. | Scan Disk, Run `sfc /scannow`. Check Hardware Diagnostics. |

---

### Phase 2: Collect Diagnostic Data (Crucial)
If the reboot is persistent or frequent, gather evidence to pinpoint the culprit.

1.  **Check Event Viewer for Errors:**
    *   Open **Event Viewer** (Press `Win + R`, type `eventvwr.msc`).
    *   Navigate to **System > System Log**.
    *   Look for errors labeled **Critical**, **Error**, or **Warning** related to:
        *   `Kernel-Power` (0x46) -> Hardware/Power.
        *   `System Failure` (Blue Screen).
2.  **Check Boot Configuration:**
    *   Run `msconfig`. Ensure the **Boot Order** isn't stuck on a problematic device.
    *   If you use a specific boot drive, ensure it is not corrupted.

---

### Phase 3: Memory & Hardware Diagnostics
This is where most hardware-related reboots live. Windows doesn't usually crash due to RAM alone without other errors, but memory can cause instability.

1.  **Memory Diagnostic:**
    *   Press `Win + R`, type `mdx` (or `systemcfg` on older systems).
    *   Navigate to **Windows Diagnostics** > **Memory**.
    *   *Note:* Windows 11 does not have a built-in memory diagnostic utility like older versions, but you can run the official `dmgdiagnose` tool or use external tools like MemTest86 (if hardware is clean).
2.  **Check GPU/Storage Drivers:**
    *   Go to **Device Manager** (`Win + R` > `devmgmt.msc`).
    *   Expand **Display adapters** and check for red warning signs.
    *   Run **Device Manager** > Right-click your GPU (NVIDIA/AMD) > Select **Uninstall Device** -> Restart Windows 11 to trigger a driver reinstall.
3.  **Check Disk Health:**
    *   Open Command Prompt as Admin.
    *   Type `chkdsk C: /f /r` and press Enter. This scans your hard drive for file system errors.

---

### Phase 4: Software & System Corruption Fixes
If hardware is stable, it's often software glitches causing the system to think it needs a reboot or crash to recover.

1.  **Run System File Checker (SFC):**
    *   Open Command Prompt as Admin.
    *   Type `sfc /scannow` and press Enter. This fixes corrupted system files.
2.  **Scan for Corrupted Windows Updates:**
    *   If reboots happened after updating Windows, you may have a corrupt installation state.
    *   Open Command Prompt as Admin > Type `DISM /Online /Cleanup-Image /RestoreHealth`.
3.  **Disable Third-Party Security Apps:**
    *   Some antivirus (especially paid) or firewall plugins can trigger an automatic reboot on Windows updates.
    *   Temporarily disable them to test if the reboot stops.

---

### Phase 5: BIOS & Power Configuration (Advanced)
If software is clean, check how the power settings allow/restrict reboots.

1.  **Check Power Plan:**
    *   Press `Win + R`, type `powercfg`.
    *   Run this command to view current settings: `powercfg -c`
2.  **Reset BIOS Settings:**
    *   Unplug the charger, press the power button for a few seconds (to clear residual charge).
    *   Reconnect and boot. Some systems have a "Restore Defaults" button on the main menu.
3.  **Check USB Selective Suspend:**
    *   If your computer restarts after using USB peripherals that are plugged in, this is often related to power supply settings.
    *   Go to Control Panel > Power Options > Change Plan Settings > Change what power settings you do for the PC > **Change advanced settings** (or `Win + X` -> Select `powercfg`).

---

### Phase 6: The Last Resort (Reset / Factory Reset)
If the cause cannot be determined or fixed through diagnostics, a full reset may be needed. This will restore the OS but delete personal data (ensure you have backups first).

*   **Windows Recovery:** Use "Troubleshoot" -> "Advanced Startup Options" -> "Reset this PC".
*   **Factory Reset:** Choose "Reset this PC" and "Keep my files" (for a clean install if needed) or "Remove all files".

---

### Summary Checklist for Final Troubleshooting
1.  [ ] Backup all personal data (external drive).
2.  [ ] Run `chkdsk` to check disk integrity.
3.  [ ] Update GPU and Network Drivers.
4.  [ ] Run Windows Memory Diagnostic.
5.  [ ] Check Event Viewer for Kernel-Power errors.
6.  [ ] Verify BIOS has valid firmware.

**If the system still refuses to stay on after these steps, it may indicate a deeper hardware fault (specifically power supply or motherboard RAM) that requires a technician.**
```

---

### Model 29
`status=ok, words=319`

```text
To identify the cause of a Windows 11 reboot, follow this organized approach:

1. **Check for Updates:**
   - Ensure all Microsoft Office 365, Word, and PowerPoint are up to date on Windows 11. Use the Update Management Center (UMC) to install updates and resolve any bugs.

2. **Assess System Stability:**
   - Check for slow performance metrics or crashes. Use the Task Manager or Activity Monitor to assess system stability.

3. **Inspect Third-Party Software:**
   - Test third-party programs like Microsoft 365, Office, or third-party drivers to ensure they're up to date and functioning correctly.

4. **Review User Profile Settings:**
   - Examine user profile files for any corrupted settings or system issues that might cause a reboot.

5. **Investigate Device Issues:**
   - Check if the hard drive or storage is functioning correctly. Some devices may have unmounted services or corrupted drivers.

6. **Test Installation of Microsoft 365:**
   - If any Microsoft 365 services are installed, test the installation process, especially for Word and PowerPoint, to ensure they are functioning as expected.

7. **Use Windows 11 Update Diagnostics:**
   - Enable the Update Management Center in Start > Settings > Update Management to access tools for diagnosing the issue.

8. **Check for Corrupted Files or Drivers:**
   - Ensure any third-party software is corrupted or requires installation. Use the Update Management Center to verify the integrity of installed files.

9. **Run a Full Windows 11 Install Process:**
   - Attempt to install Windows 11 from the official source to check for corrupted files or misconfigured settings.

10. **Consider Alternative Versions:**
    - If the issue persists, consider re-downgrading to Windows 10 or Windows 11.3 to rule out any version-specific issues.

11. **Seek Official Support:**
    - If none of the above steps resolve the issue, refer to Windows 11 documentation or official support channels for further assistance.

By systematically following these steps, you can identify the cause of the Windows 11 reboot and address the issue effectively.
```

---

### Model 30
`status=ok, words=1023`

```text
Here's a **step-by-step, logical plan** to diagnose unexpected reboots on Windows 11. I've ordered it from **simplest to most complex** (and least disruptive to your system), so you can rule out easy causes first. **Always back up important data before deep troubleshooting.**

---

### 🛠️ **Phase 0: Preparation (Do This First!)**
1. **Note the exact timing** of reboots (e.g., "reboots every 2 hours at 3:00 AM," "after gaming for 30 mins," "randomly").
2. **Check for patterns**:
   - Does it happen during specific tasks (gaming, video editing, updates)?
   - Is it tied to **external devices** (USB drives, printers)?
   - Does it occur **only when plugged in** (laptop) or **only on battery**?
3. **Backup critical data** (use File History or an external drive).

---

### 🔍 **Phase 1: Rule Out Obvious Causes (5-10 Minutes)**
| Cause                | How to Check                                                                 | Fix                                                                 |
|----------------------|------------------------------------------------------------------------------|---------------------------------------------------------------------|
| **Power Issues**     | - Laptop: Is the battery swollen? Is the charger faulty? <br> - Desktop: Test with a different power strip/cable. | Replace charger/battery or use a UPS for unstable power.            |
| **Overheating**      | - Check CPU/GPU temps with **HWMonitor** (free tool). <br> - Reboot while monitoring temps (if possible). | Clean dust from vents, reapply thermal paste, ensure airflow.       |
| **Windows Updates**  | - Go to **Settings > Windows Update > Update history**. <br> - Look for **recent updates** that triggered reboots. | **Uninstall recent updates** (in "Update history" > "Uninstall updates"). |
| **Scheduled Tasks**  | - Open **Task Scheduler** > `Task Scheduler Library` > Check for tasks set to reboot. | Disable suspicious tasks.                                           |

> ⚠️ **If reboots happen *immediately* after booting**, skip to Phase 2. If they happen *during use*, proceed to Phase 3.

---

### 📝 **Phase 2: Analyze System Logs (Critical!)**
*Windows logs are your #1 clue. Do this first!*
1. **Open Event Viewer**:
   - Press `Win + R`, type `eventvwr.msc`, hit Enter.
2. **Check these logs** (look for events **within 5 mins BEFORE reboot**):
   - **Windows Logs > System**:
     - Filter for **Event ID 41** ("The system has rebooted without a shutdown...") → **This means a crash, not a normal shutdown**.
     - Filter for **Event ID 6008** ("The previous system shutdown was unexpected").
     - **Note the exact time** of the reboot.
   - **Windows Logs > Application**:
     - Look for crashes from apps (e.g., `Application Error`).
   - **Windows Logs > Setup**:
     - Check for failed updates or installations.

> 💡 **Key Insight**:  
> - **Event ID 41** = Hardware/OS crash (most common).  
> - **Event ID 6008** = Forced reboot (e.g., by user or malware).  
> - *If you see no logs, the reboot might be from BIOS/UEFI (hardware issue).*

---

### 🧪 **Phase 3: Diagnose Drivers & Hardware (Most Common Causes)**
#### A. **Driver Issues** (Top cause for random reboots)
1. **Check for faulty drivers**:
   - Open **Device Manager** (`Win + X` > Device Manager).
   - Look for **yellow exclamation marks** (especially under `Display adapters`, `Network adapters`, `Storage controllers`).
2. **Update critical drivers**:
   - Right-click device > **Update driver** > "Search automatically."
   - **For GPU/Chipset**: Download latest drivers **directly from manufacturer** (NVIDIA/AMD/Intel), *not* Windows Update.
3. **Roll back recent drivers**:
   - If reboots started after a driver update, go to Device Manager > device > **Properties > Driver > Roll Back Driver**.

#### B. **Hardware Diagnostics**
1. **Test RAM**:
   - Press `Win + R`, type `mdsched.exe`, hit Enter.
   - Choose **"Restart now and check for problems"** (takes 1-2 hours).
2. **Test Disk Health**:
   - Open **Command Prompt as Admin** > Type `chkdsk /f /r` > Restart.
   - Check for errors in **Event Viewer** > `Windows Logs > System` (look for `Disk` errors).
3. **Check Power Supply** (Desktops only):
   - If using a low-wattage PSU, it may fail under load. Test with a known-good PSU.

---

### ⚙️ **Phase 4: Advanced Checks**
#### A. **Corrupted System Files**
1. **Run System File Checker**:
   - Open **Command Prompt as Admin** > Type `sfc /scannow`.
2. **Run DISM** (if SFC fails):
   - Type `DISM /Online /Cleanup-Image /RestoreHealth` (requires internet).

#### B. **Malware/Rootkits**
- Run **Windows Security** > **Virus & threat protection** > **Full scan**.
- *If suspicious*, boot into **Safe Mode** (hold `Shift` while clicking Restart) and scan.

#### C. **BIOS/UEFI Settings**
- **Reset BIOS to defaults** (enter BIOS at startup, press `Del/F2`).
- **Disable overclocking** (if you’ve modified CPU/GPU speeds).

---

### 📋 **Summary: What to Do Based on Your Logs**
| Log Evidence                     | Likely Cause               | Next Step                                                                 |
|----------------------------------|----------------------------|---------------------------------------------------------------------------|
| **Event ID 41** + GPU driver crash | Faulty GPU driver          | Update GPU driver from [NVIDIA/AMD](https://www.nvidia.com/drivers) or **uninstall** it. |
| **Event ID 6008** + no apps running | Malware / Scheduled task   | Run full scan; check Task Scheduler.                                      |
| **Disk errors** in logs          | Failing hard drive         | Replace HDD/SSD; use `chkdsk` first.                                      |
| **RAM errors** from `mdsched.exe` | Faulty RAM                 | Test RAM sticks individually; replace if faulty.                          |
| **No logs** (reboot happens instantly) | Power supply / Motherboard | Test with a known-good PSU; check for physical damage.                    |

---

### 🛠️ **If All Else Fails**
1. **Perform a Clean Boot**:
   - `msconfig` > **Services** > Check "Hide all Microsoft services" > **Disable all** > Restart.
   - If reboots stop, a 3rd-party app is the culprit (enable services 1-by-1 to find it).
2. **Reset Windows 11** (last resort):
   - **Settings > System > Recovery > Reset this PC** (keep files, remove apps).
   - *Do this only after backing up everything*.

---

### 💡 **Pro Tips**
- **Use "Event Viewer" logs to find the *exact* time** – then check your activity at that moment (e.g., "I was gaming at 8:15 PM when it rebooted").
- **Avoid "registry cleaners"** – they often cause more problems.
- **Check your motherboard's BIOS for known issues** (search "[Your Motherboard Model] Windows 11 reboot bug").

> ✅ **Final Note**: 90% of random reboots are **driver-related** (especially GPU/network drivers) or **overheating**. Start with **Event Viewer** and **driver updates** – that’s where the fix usually is.

If you share **specific log entries** (Event IDs/times), I can give you a more targeted solution! Let me know how it goes. 🔧
```

---

### Model 31
`status=ok, words=1077`

```text
Here is a comprehensive, step-by-step troubleshooting plan to identify and resolve unexpected reboots on Windows 11. This plan is designed to move from **least invasive** (logs/settings) to **most invasive** (hardware replacement), ensuring you do not replace parts unnecessarily.

---

### Phase 0: Preparation & Safety
*Before beginning, protect your data.*
1.  **Backup Critical Data:** Since the PC reboots unpredictably, a drive failure could corrupt your files. Copy important documents/photos to an external drive or cloud immediately.
2.  **Document the Symptoms:** Note exactly what happens before the reboot:
    *   Does it crash to a "Blue Screen of Death" (BSOD)? If so, write down the error code (e.g., `CRITICAL_PROCESS_DIED`, `SYSTEM_SERVICE_EXCEPTION`).
    *   Does the PC just restart instantly with no screen output? (Likely hardware/overheat).
    *   How frequently does it happen? (Under load? While sleeping? Immediately after waking?)

---

### Phase 1: Gathering Evidence (No Cost)
*Identify the trigger using built-in Windows diagnostics.*

**1. Analyze Event Viewer Logs**
*   **Action:** Press `Win + X` > Select **Event Viewer**.
*   **Path:** `Windows Logs` > `System`.
*   **Look for:** Events marked with a **Red Error icon** or **Warning**, particularly codes like:
    *   `Kernel-Power 41 (97)`: This indicates the system shut down unexpectedly. Look at events *just before* this timestamp to see if a specific service crashed or the kernel panicked.
    *   `BugCheck`: If it was a BSOD, these logs contain crash dump info.
    *   `WHEA-Logger` (Hardware Errors): Often indicates CPU/RAM voltage or thermal issues.

**2. Review Reliability Monitor**
*   **Action:** Search "Reliability Monitor" in the Start Menu and open it.
*   **Look for:** A red X mark. Clicking on the X usually links directly to the Event Viewer event described above. This is often easier to read than raw logs.

**3. Check BlueScreenDump (If BSOD occurs)**
*   If you see a blue screen, open `C:\Windows\Minidump`.
*   Download a tool like **BlueScreenView** or use the built-in **BugCheck** in Windows Update > Options > Reliability Monitor to read the `dump` files. These tell you exactly which driver failed.

---

### Phase 2: Software & Driver Checks (Low Cost)
*Rule out software conflicts and driver corruption.*

**1. System Integrity Check**
*   **Action:** Open Command Prompt as Administrator (`Win + X` > Terminal/Command Prompt).
*   **Run:**
    ```cmd
    sfc /scannow
    DISM /Online /Cleanup-Image /RestoreHealth
    chkdsk C: /f /r
    ```
*   **Note:** `chkdsk` may require a restart. The system will run at 0% speed during the reboot, but it is necessary to check disk health.

**2. Update Graphics Drivers (Most Common Culprit)**
*   Windows 11 often has issues with AMD/Intel/NVIDIA drivers.
*   **Action:** Do not use `Windows Update` for graphics drivers. Go directly to the manufacturer's site (Nvidia, AMD, Intel). Download the latest *stable* driver, install in **Clean Install** mode if offered.

**3. Disable "Fast Startup"**
*   Fast Startup can cause kernel issues or boot loops on Windows 11 after an update.
*   **Action:** Control Panel > Power Options > Choose what power buttons do > Change settings currently unavailable > Uncheck `Turn on fast startup`. Restart PC.

**4. Identify Problematic App/Service**
*   **Action:** Check if the reboot happens only when running a specific program (e.g., a game or video editor). If yes, update that software's anti-cheat drivers or disable "Hardware Overlay" acceleration in apps like OBS/Chrome.
*   **Action:** Uninstall recently installed software (30-60 days prior to the first crash) and check if stability returns.

---

### Phase 3: Hardware Diagnostics (Medium Cost)
*If logs indicate hardware failure or if there are no software errors, test components.*

**1. Thermal Monitoring**
*   **Tool:** Download **HWMonitor** (free).
*   **Check:** While idle and under load, monitor CPU and GPU temperatures.
*   **Warning:** If CPU hits 90°C+ under load, or reaches max limit while idle, you have overheating issues.
*   **Action:** Clean dust from fans/vents, repaste CPU/GPU, ensure airflow.

**2. Windows Memory Diagnostic**
*   **Action:** Press `Win + R`, type `mdsched.exe`, press Enter. Choose "Restart now". It will reboot into a test to check RAM sticks for bad sectors.

**3. Stress Test Hardware (If you are technically inclined)**
*   **GPU:** Run **FurMark** or **Unigine Heaven**. If the PC crashes here, it is likely a GPU fault or overheating.
*   **RAM:** Download and run **MemTest86** from a USB drive. Leave it running overnight (1-2 passes). Even one red error means RAM failure.
*   **PSU (Power Supply):** This is difficult to test without opening the case. However, if you hear "fans spinning up" then immediate shutdown when a heavy program loads, your PSU may be failing (unable to handle voltage spikes).

---

### Phase 4: The Nuclear Options (High Effort)
*If all diagnostics pass and instability remains.*

**1. Clean Boot / Startup Reset**
*   If third-party software is causing conflicts:
    *   **Action:** `Win + R` > Type `msconfig`.
    *   Go to the **Services** tab > Check "Hide all Microsoft services" > Click "Disable all".
    *   Restart. If the problem stops, re-enable services in batches to find the culprit app.

**2. System Restore / Reset**
*   If a driver or update recently caused this:
    *   Go to `Settings` > `System` > `Recovery`.
    *   Select "Restore system to previous" (Roll back).
    *   If you must start fresh, use `Reset This PC` but choose **Keep My Files** (this reinstalls Windows without wiping documents, clearing corrupted OS files).

---

### Phase 5: Summary Checklist for Reporting
When reporting the issue to IT support or a repair shop, provide this summary based on your investigation:
1.  **Crash Type:** BSOD code (e.g., `WHEA_UNCORRECTABLE_ERROR`) or silent reboot?
2.  **Timing:** Under load? Idle? After specific update?
3.  **Thermals:** CPU Temps recorded at crash?
4.  **Hardware Diagnostics:** Did MemTest86 pass? Did Event Viewer show a WHEA-Logger error?

### Quick Reference Table

| Symptom | Most Likely Cause | Quick Fix Attempt |
| :--- | :--- | :--- |
| **BSOD with `MEMORY_MANAGEMENT`** | RAM Failure | Run `mdsched.exe` or MemTest86. |
| **BSOD with `WHEA_UNCORRECTABLE_ERROR`** | CPU/GPU/Overheating | Check Temps, repaste thermal compound. |
| **Instant Reboot (No BSOD)** | Power Supply (PSU) | Test different power cable; consider PSU replacement. |
| **Blue Screen after Update** | Driver Conflict | Revert Driver version via Device Manager > Driver Tab. |
| **Reboot during Sleep/Wake** | Windows 11 Fast Startup | Disable "Fast Startup" in Power Options. |

### Recommendation
If you are not comfortable opening the PC, **start with Phase 2**. Most reboot issues on Windows 11 are resolved by updating drivers or disabling problematic features like "Fast Startup." Only move to hardware testing (Phase 3) if software checks yield no results.
```

---

### Model 32
`status=ok, words=961`

```text
Here's a **step-by-step troubleshooting plan** to diagnose unexpected reboots on Windows 11. Follow these steps **in order**, starting with the simplest checks and progressing to advanced diagnostics. Always prioritize safety: unplug the PC before opening the case, and back up critical data first.

---

### 🔍 **Phase 1: Basic Checks (5 minutes)**
1. **Rule out accidental triggers**  
   - Did you press the physical power/reset button?  
   - Is the power cable loose? Check for flickering lights or intermittent power.  
   - Is the keyboard stuck? (e.g., `Ctrl+Alt+Del` or `Win+L` might trigger a reboot in rare cases).  

2. **Check for recent updates or installations**  
   - Go to **Settings > Windows Update > Update history**.  
   - Look for updates installed just before the reboot.  
   - Temporarily pause updates: **Settings > Windows Update > Advanced options > Pause updates for 7 days**.  

3. **Verify shutdown events**  
   - Open **Command Prompt as Admin** (`Win + X > Terminal (Admin)`) and run:  
     ```bash
     shutdown /a
     ```  
     *(This cancels pending shutdowns. If it succeeds, a scheduled task/update was the cause)*.  
   - Check scheduled tasks: **Task Scheduler > Task Scheduler Library** (look for tasks triggering reboots).  

---

### 📋 **Phase 2: System Logs & Event Viewer (10–15 minutes)**  
*This is the **most critical step**—Windows logs reboot causes here.*  
1. Open **Event Viewer**:  
   - Press `Win + R`, type `eventvwr.msc`, and hit Enter.  
2. Navigate to:  
   - **Windows Logs > System**  
3. **Filter for critical events around the reboot time**:  
   - Right-click **System** > **Filter Current Log...**  
   - Under **Event levels**: Check **Critical**, **Error**, **Warning**.  
   - Under **Event sources**: Select **Kernel-Power**, **BugCheck**, **User32**, **Service Control Manager**.  
   - Click **OK**.  
4. **Key events to look for**:  
   - **Event ID 41**: "The system has rebooted without cleanly shutting down first." (Indicates power loss, crash, or forced reboot).  
   - **Event ID 6008**: "The previous system shutdown was unexpected." (Confirms an abnormal shutdown).  
   - **Event ID 1001**: "Windows has recorded a bug check." (Points to a BSOD crash).  
   - **Event ID 1074**: "The system is shutting down." (Shows *why*—e.g., "User initiated restart" or "Windows Update").  
5. **Note the timestamp, source, and description** of each relevant event.  

> 💡 **Pro Tip**: If you see a **BugCheck** event, note the **STOP code** (e.g., `0x0000007B`). Search online for this code + "Windows 11" for specific fixes.

---

### ⚠️ **Phase 3: Check for BSODs (5 minutes)**  
Even if you didn’t see a blue screen, Windows may have crashed silently:  
1. Go to **Settings > System > About > System information**.  
2. Click **System Report** > **System Information** > **Software Environment** > **Problem Reports**.  
3. Look for recent **Windows Error Reporting** entries.  
4. Alternatively, check `C:\Windows\Minidump` for `.dmp` files. Use **BlueScreenView** (free tool) to analyze them.  

---

### 🛠️ **Phase 4: Driver & Software Issues (10–20 minutes)**  
1. **Check for driver conflicts**:  
   - Open **Device Manager** (`Win + X > Device Manager`).  
   - Look for yellow exclamation marks (!) or red Xs.  
   - Right-click devices > **Properties > Driver > Driver details**.  
   - Focus on **display adapters**, **storage controllers**, and **network adapters**.  
2. **Roll back recent drivers**:  
   - If a driver was updated recently, right-click the device > **Properties > Driver > Roll Back Driver**.  
3. **Test for malware**:  
   - Run a full scan with **Windows Security** (`Win + S > Virus & threat protection > Quick scan`).  
   - Use **Malwarebytes Free** for a second opinion.  
4. **Check for software conflicts**:  
   - Perform a **clean boot**:  
     - Press `Win + R`, type `msconfig`, go to **Services** tab > check **Hide Microsoft services** > **Disable all**.  
     - Go to **Startup** tab > **Open Task Manager** > disable all startup items.  
     - Restart. If reboots stop, re-enable services/startup items in batches to find the culprit.  

---

### 🔌 **Phase 5: Hardware Diagnostics (15–30 minutes)**  
*If software checks fail, hardware is likely the cause. **Power off and unplug the PC before opening the case.***  

| Issue          | How to Check                                                                 |
|----------------|------------------------------------------------------------------------------|
| **Overheating** | - Use **HWMonitor** or **Open Hardware Monitor** to check CPU/GPU temps during idle and load. <br> - Clean dust from fans/heatsinks. <br> - Ensure airflow isn’t blocked. |
| **Power Supply** | - Listen for buzzing/clicking sounds. <br> - Test with a known-good PSU (if possible). <br> - Check for bulging capacitors on the motherboard. |
| **RAM**         | - Run **Windows Memory Diagnostic**: Type `mdsched.exe` in `Win + R` > **Restart now and check for problems**. <br> - Alternatively, use **MemTest86** (bootable USB). |
| **Storage**     | - Open **Command Prompt (Admin)** and run: `chkdsk /f /r` (requires reboot). <br> - Check SSD/HDD health with **CrystalDiskInfo**. |
| **Motherboard** | - Look for physical damage (burnt components, swollen capacitors). <br> - Reset CMOS: Remove the motherboard battery for 5 minutes. |

---

### 🧪 **Phase 6: Advanced Fixes (If all else fails)**  
1. **System File Check**:  
   - Run in Admin Command Prompt:  
     ```bash
     sfc /scannow
     dism /online /cleanup-image /restorehealth
     ```  
2. **Reset Windows**:  
   - Go to **Settings > System > Recovery > Reset this PC** (keep files).  
   - *This reinstalls Windows without touching personal files but removes apps*.  
3. **Reinstall Windows**:  
   - Create a bootable USB via **Media Creation Tool** and do a **clean install**.  

---

### 📌 **When to Seek Professional Help**  
- If hardware tests (RAM, PSU, storage) show failures but you’re uncomfortable replacing parts.  
- If the PC reboots **during POST** (before Windows loads)—this is likely a hardware fault.  
- If you see **burnt smells**, **visible damage**, or **no power at all**.  

> ✅ **Key Takeaway**: Always start with logs (Event Viewer) and updates—**80% of reboot issues are software-related** (drivers, updates, malware). Hardware issues usually have physical symptoms (overheating, noise, visual damage).

**Save all findings** (screenshots of Event Viewer, crash dumps, hardware readings) to share with a technician if needed. Good luck! 🛠️
```

---

### Model 33
`status=ok, words=1524`

```text
Below is a **step‑by‑step troubleshooting playbook** that will help you locate the root cause of an unexpected reboot on a Windows 11 system.  
It is broken into three high‑level phases, each with concrete actions, tools, and decision points.

| Phase | Goal | Key Actions | Tools | What to look for |
|-------|------|-------------|-------|------------------|
| 1. **Collect evidence** | Build a timeline and gather the raw data that Windows produced when the reboot happened. | - Verify the reboot was *unexpected* (i.e. no “System shutting down” prompt)<br>- Note the time and any surrounding activity (software you were using, Windows updates, etc.) | Event Viewer, Reliability Monitor, PowerShell (`Get-WinEvent`) | Event IDs 41, 1074, 1076, 6008, 1015, 4104, etc. |
| 2. **Identify software‑side triggers** | Is there a software or driver that told Windows to reboot? | - Check *Kernel‑Power* (ID 41) <br>- Look for “Shutdown” tasks or auto‑restart triggers in Task Scheduler <br>- Scrutinize Windows Update logs (`Get-WindowsUpdateLog`) and the *Update History* view <br>- Inspect drivers and system file integrity (`sfc /scannow`, `DISM /Online /Cleanup-Image /RestoreHealth`) <br>- Use `Autoruns` or `msconfig` to spot auto‑start applications | Event Viewer, Reliability Monitor, `Get-WinEvent`, Sysinternals Autoruns, PowerShell, SFC, DISM | ① A driver crash (IRQL_NOT_LESS_OR_EQUAL, PAGE_FAULT_IN_NONPAGED_AREA)<br>② A system update that forces a reboot<br>③ A scheduled reboot task (e.g., Windows Defender, antivirus, backup software) |
| 3. **Rule out hardware or firmware causes** | Eliminate overheating, power, firmware, or memory problems. | - Run hardware diagnostics (MemTest86, CHKDSK, SMART tests for HDD/SSD) <br>- Update BIOS/UEFI and critical firmware (GPU, NIC) <br>- Verify PSU and voltage with a multimeter or alternative power supply <br>- Monitor temperatures (HWMonitor, CoreTemp) with a log enabled | MemTest86, CHKDSK, Disk Management, SMART tools (`wmic diskdrive get status`), BIOS update utility, HWMonitor, PowerShell, Windows‑built Power‑Shell `Get-WmiObject -Class Win32_TemperatureProbe` | ① Cold‑boot or abrupt shutdown due to thermal arrest or power delivery failure <br>② Firmware that performs a “reset” after a configuration change |

> **Tip:**  If the reboot never leaves a BSOD but just drops you to the Windows login screen, *Event ID 41* is usually the first clue.  A crash‑dump (minidump) file in `C:\Windows\Minidump` can give a deeper look (load it with **WinDbg** or **BlueScreenView**).

## Detailed Playbook

Below are actionable steps in sequence.  Follow until a probable root cause is identified; you may loop back if a later clue contradicts earlier assumptions.

---

### 1. Verify the Reboot was Unexpected

| Task | How |
|------|-----|
|Check “Last boot up time” | Open *Reliability Monitor* (`control /name Microsoft.Repair.RepairMgr` → *View reliability history*). The **Time of the last restart** should match your observation. |
|Confirm whether Windows requested the restart | In *Event Viewer* → **Windows Logs → System**, look for **Event ID 1074** that says “The operation was performed by the user. The event was initiated by [someApp].” A reboot with no such event is likely unplanned. |

---

### 2. Gather Core Windows Logs

| Log | What to filter | Command / Where |
|-----|----------------|-----------------|
| **System** | Event ID 41 (Kernel‑Power) – system rebooted without proper shutdown; Event ID 6008 – unexpected shutdown; Event ID 1001 – BUGCHECK (BSOD) | `Get-WinEvent -LogName System -FilterXPath '*[System[EventID=41 or EventID=6008 or EventID=1001]]' | Format-List -Property *` |
| **Application** | Errors with stack traces or frequent crashes around the same time | `Get-WinEvent -LogName Application -After (Get-Date).AddHours(-4)` |
| **Security** | “Shutdown” events from Event ID 1074 | `Get-WinEvent -FilterXPath '*[System/EventID=1074]'` |
| **Reliability** | Timeline of events and crash‑dump info | `Get-reliability()` |
| **Windows Update** | Update‑generated reboots | `Get-WinEvent -FilterXPath '*[System[Provider[@Name="Microsoft-Windows-WindowsUpdateClient"]] and (EventID=2010 or EventID=2005)]'` |

**Why:**  
- Event 41 often signals a power loss or a forced kernel reset.  
- Event 6008 indicates the system did not shut down cleanly.  
- Event 1074 tells you why Windows decided to shut down.  

---

### 3. Inspect Scheduled Tasks & Auto‑Launches

| Task | Where to find | How to analyze |
|------|---------------|----------------|
| **Task Scheduler Reboots** | `Control Panel` → *Task Scheduler*, filter for tasks containing "shutdown" or "reboot" | Identify triggers: e.g., “At a specific time daily”, “After idle” |
| **Auto‑start programs** | `msconfig` → *Startup tab* or **Autoruns** | Check if any third‑party program has "Shutdown" in its command line |
| **Windows Defender / Antivirus** | Defender → *Troubleshoot* → *Check if the defender automatically restarts the system after installation* | Some antivirus suites will request a reboot on a full scan or download. |

---

### 4. Review Driver & System Integrity

1. **Update Driver Catalog**  
   ```powershell
   Get-WindowsDriver -All | Where-Object {$_.Status -ne 'Installed'} | Export-Csv C:\drivers.csv
   ```
2. **Check for Kernel crashes**  
   - Look for **EVENT ID 1015** with *“File system failure”* or driver‑related error codes.  
   - Open the **Minidump** file (`C:\Windows\Minidump\*.dmp`) in **WinDbg** and run `!analyze -v`.  
3. **Run SFC & DISM**  
   ```powershell
   sfc /scannow
   DISM /Online /Cleanup-Image /RestoreHealth
   ```

---

### 5. Determine if Hardware Is at fault

| Diagnostic | Tools | What to Look for |
|------------|-------|------------------|
| **Memory Faults** | **MemTest86** (bootable ISO) | Any *spurious* faults or “bad” blocks in a test that is repeated twice. |
| **Disk Errors** | `CHKDSK /F /R`, `wmic diskdrive get status` | *SMART* status “Pred Fail” or the `STATUS` column showing “Bad block”. |
| **BIOS/Firmware** | OEM update tool, firmware‑update commands | Reboot logs that say “Firmware update successful”; old BIOS with known reboot bugs. |
| **Power Supply** | Multimeter or external PSU test | Dropping voltage, frequent brown‑outs, or a sudden loss of power. |
| **CPU/Graphics Temperatures** | **HWMonitor**, **CoreTemp**, or `Get-WmiObject -Class Win32_TemperatureProbe` | Over‑threshold temps > 90 °C, throttling messages. |

---

### 6. Correlate and Narrow

| Step | Decision Logic |
|------|----------------|
| **If Event 41 + no driver crash** | Likely power‑related. Check PSU & BIOS. |
| **If Event 1074 with “Windows Update”** | Update may be forcing reboot; investigate pending updates (`wuauclt /detectnow /updatenow`). |
| **If Event 1001 (BSOD)** | Analyze crash dump; look for driver or kernel error code. |
| **If Event 1074 with a custom application** | That application is deliberately restarting the machine. |
| **If no trace in logs but repeated** | Consider hardware failures (PSU, overheating) or external triggers (UPS, remote management). |

---

## Example Practical Flow

1. **Launch Event Viewer**
   - Filter System → Event ID 41 (look at the date & time).  
   - If present → note the *MachineName* & *Task* that triggered it.

2. **Open Reliability Monitor**
   - The *graph* will show “Unexpected Shutdowns”; double‑click the time to see the event chain.

3. **PowerShell quick check**
   ```powershell
   # List the 3 most recent kernel crashes
   Get-WinEvent -LogName System -FilterXPath '*[System[EventID=41 or EventID=1001]]' | Select-Object -First 3 | Format-List TimeCreated, ProviderName, Id, LevelDisplayName, Message
   ```

4. **Check Windows Update**
   ```
   (Get-AppxPackage -AllUsers).Name | Where-Object {$_ -like "*WindowsStore*"} # no.
   Get-WindowsUpdateLog
   ```

5. **Run a full disk check**
   ```powershell
   chkdsk C: /f /r
   ```

6. **Scan memory**
   - Reboot with MemTest86 until you confirm no faults.

7. **Update BIOS**
   - Download the official BIOS file; flash it; monitor for a `reboot` after update.

8. **If step 1 indicates a driver error**:  
   - Use WinDbg to inspect the minidump’s `!analyze -v`; look up the referenced driver’s name and see if a newer version exists.

9. **If no software culprit**:  
   - Open Power Shell and run `Get-CimInstance -ClassName Win32_Processor | Select-Object LoadPercentage, Temperature`.  
   - Look at the *PowerShell* `Get-BootStatus` to see if there’s a “Power cycle” in the logs.

---

## Optional Advanced Investigations

| Tool | What It Gives | When to Use |
|------|----------------|------------|
| **Microsoft Sysinternals Process Monitor** | Real‑time file/registry I/O; will catch any program that initiates a shutdown. | If you suspect a software is forcing an “ExitWindows” call. |
| **Windows Performance Recorder** (`wpr.exe`) | Capture a short diagnostic session around the time of reboot. | When the cause is non‑deterministic. |
| **Boot Configuration Data (BCDEdit)** | Flags like `shutdownReason`, `rebootReason` | Rare, but useful with advanced BIOS or UEFI drivers. |

---

## Quick Reference Checklist

| Issue | Most Likely Event ID | What to check |
|-------|----------------------|---------------|
| Power loss / abrupt reboot | 41 | Power, PSU, cooling, BIOS updates |
| Windows Update forced reboot | 1074 | Update settings, *WindowsUpdateClient* events |
| Scheduled reboot (e.g., maintenance) | 1074 | Task Scheduler, *shutdown* tasks |
| Driver crash (BSOD) | 1001 | Minidump, Event ID 1015 |
| User‑initiated restart | 1074 | Look at process that called `InitiateShutdown` |
| Hardware fault (RAM / Disk) | 1001 | Check minidumps for memory faults; run chkdsk, memtest |

---

## Final Note

Troubleshooting a *reboot* can feel like detective work. The power of Windows 11’s built‑in diagnostics is that the **Event Viewer** and **Reliability Monitor** usually give you a reliable starting point. From there, combine *log‑based evidence* with *hardware diagnostics* to zero in on the problem.  If the cause remains elusive after following this playbook, consider capturing a full system dump (`bcdedit /set {current} bootstatuspolicy ForceFullRecovery`) and getting a deeper analysis from Microsoft support or a professional technician.
```

---

### Model 34
`status=ok, words=769`

```text
Here's a structured plan to identify the cause of a reboot on **Windows 11**:

---

### **Step 1: Check System Logs via Event Viewer**
1. **Open Event Viewer**:
   - Press `Win + S`, type **Event Viewer**, and open it.
2. **Navigate to System Logs**:
   - Go to **Windows Logs > System**.
3. **Filter for Reboot Events**:
   - Look for events around the time of the reboot (e.g., **Event ID 6006** for service start, **Event ID 41** for unexpected shutdown, or **Event ID 1074** for planned reboots).
   - Check for **critical errors** (red icons) or **warnings** (yellow icons) near the reboot time.
4. **Look for Patterns**:
   - Check for recurring errors (e.g., driver failures, system crashes, or hardware issues).

---

### **Step 2: Analyze Windows Error Reports**
1. **Check Windows Error Reporting**:
   - Press `Win + S`, type **Windows Error Reporting**, and open the app.
   - Review any recent error reports (e.g., blue screen dumps or application crashes).
2. **Check the "Problem Reports" Folder**:
   - Navigate to:  
     `C:\ProgramData\Microsoft\Windows\WER\ReportArchive`  
     (Look for `.cab` files or logs related to the reboot).

---

### **Step 3: Use Reliability Monitor**
1. **Open Performance Monitor**:
   - Press `Win + S`, type **Performance Monitor**, and open it.
2. **Check Reliability Monitor**:
   - Go to **Reliability Monitor** tab.
   - Look for **critical issues** (red icons) or **system crashes** around the time of the reboot.
   - Check for patterns (e.g., driver failures, application crashes, or hardware errors).

---

### **Step 4: Check for Hardware Issues**
1. **Run Windows Memory Diagnostic**:
   - Press `Win + S`, type **Windows Memory Diagnostic**, and select **Restart now and check for problems**.
   - If memory errors are found, replace the RAM.
2. **Check Disk Health**:
   - Open **Command Prompt** as admin and run:  
     ```bash
     chkdsk C: /f /r
     ```
   - Check SMART status using tools like **CrystalDiskInfo** or **HD Tune**.
3. **Monitor Temperatures**:
   - Use tools like **HWMonitor**, **Open Hardware Monitor**, or **MSI Afterburner** to check for overheating (e.g., CPU/GPU temperatures).
   - Check BIOS/UEFI settings for thermal protection thresholds.

---

### **Step 5: Investigate Software Conflicts**
1. **Check Recently Installed Software/Updates**:
   - Go to **Settings > Apps > Installed Apps** and uninstall recently added programs.
   - Check for **Windows Update history** (Settings > Update & Security > Windows Update > View update history).
2. **Boot into Safe Mode**:
   - Restart the PC and press `F8` or `Shift + Restart` to enter Safe Mode.
   - If the reboot does not occur in Safe Mode, the issue is likely software/drivers.
3. **Scan for Malware**:
   - Run a full system scan using **Windows Defender** or a third-party tool like **Malwarebytes**.

---

### **Step 6: Check for Driver Issues**
1. **Open Device Manager**:
   - Press `Win + X` and select **Device Manager**.
2. **Look for Errors**:
   - Check for devices with a **yellow exclamation mark** (driver issues).
   - Right-click the device and select **Update driver** or **Roll back driver**.
3. **Check Driver Logs**:
   - Look in **Event Viewer > System** for events related to driver failures (e.g., **Event ID 10000** for driver issues).

---

### **Step 7: Check System File Integrity**
1. **Run System File Checker**:
   - Open **Command Prompt** as admin and run:  
     ```bash
     sfc /scannow
     ```
   - If errors are found, run:  
     ```bash
     DISM /Online /Cleanup-Image /RestoreHealth
     ```
2. **Check Windows Update Logs**:
   - Navigate to:  
     `C:\Windows\Logs\WindowsUpdate`  
     and review logs for failed updates or errors.

---

### **Step 8: BIOS/UEFI Settings**
1. **Check BIOS/UEFI for Updates**:
   - Visit the manufacturer’s website (e.g., Dell, HP, ASUS) and check for BIOS/UEFI updates.
2. **Review BIOS Settings**:
   - Look for **Power Management** settings (e.g., "Power On After Power Failure" or "Wake on LAN").
   - Disable any aggressive power-saving features if they’re causing reboots.

---

### **Step 9: Power Supply and Hardware Diagnostics**
1. **Test Power Supply**:
   - Use a **PSU tester** or replace the power supply temporarily if the PC is old.
2. **Run Manufacturer Diagnostics**:
   - Use tools like **Dell Diagnostics**, **HP PC Health Check**, or **Lenovo Vantage** to scan for hardware issues.

---

### **Step 10: Advanced Troubleshooting**
1. **Analyze Memory Dumps (if a BSOD occurred)**:
   - Use **Windows Debugger (WinDbg)** to analyze memory dump files (`.dmp` files in `C:\Windows\Minidump`).
2. **Check for Corrupted System Files**:
   - Rebuild the system files using:  
     ```bash
     DISM /Online /Cleanup-Image /ScanHealth
     DISM /Online /Cleanup-Image /CheckHealth
     ```

---

### **Final Notes**
- **Backup Data**: Before performing major repairs or reboots.
- **Document Findings**: Keep a log of all steps and results for troubleshooting.
- **Replace Faulty Hardware**: If hardware issues (e.g., failing RAM, disk, or PSU) are confirmed.

If the issue persists after these steps, consider **reinstalling Windows** or contacting **Microsoft Support**.
```

---

### Model 35
`status=ok, words=640`

```text
To diagnose the cause of a reboot on Windows 11, you can follow this structured plan:

### 1. **Check Event Viewer Logs**
   - **Access Event Viewer**:
     - Press `Win + X` and select `Event Viewer`.
   - **Navigate to Windows Logs**:
     - Go to `Windows Logs` > `System`.
   - **Filter for Reboot Events**:
     - Click on the `Filter Current Log` button on the right side.
     - Enter the following in the `Event Sources` field: `User32, EventLog, Kernel-Power, Power-Troubleshooter, System`.
     - Set the `Event IDs` to `1074, 6006, 6008, 6009`.
   - **Review Event Details**:
     - Look for events with Event ID 6008, which indicates a system shutdown and reboot. The message should provide details on the cause, such as the reason for shutdown and the time of last shutdown.
     - Event ID 1074 indicates a system shutdown initiated by a user or system process. Review the details to understand who or what caused the shutdown.

### 2. **Check the Power Settings**
   - **Access Power Options**:
     - Right-click on the Start button and select `Power Options`.
   - **View Plan Details**:
     - Click on `Choose what the power buttons do` and then select `Change plan settings` for the active power plan.
     - Go to `Change advanced power settings`.
   - **Review Sleep Settings**:
     - Check if the system is set to sleep or hibernate. These settings can sometimes cause unexpected reboots.

### 3. **Check for Software Conflicts**
   - **Run a Full System Scan**:
     - Use Windows Defender (built-in antivirus) to run a full system scan.
     - Alternatively, if you have another antivirus program installed, run a full scan with that software.
   - **Check for Running Processes**:
     - Use Task Manager (`Ctrl + Shift + Esc`) to see if any unexpected processes are running that might be causing instability.
     - Look for processes with high CPU or memory usage that could be causing the system to restart.

### 4. **Check for Hardware Issues**
   - **Run Hardware Diagnostic Tests**:
     - Use built-in Windows Hardware Diagnostic to check for hardware issues.
     - Go to `Settings` > `Update & Security` > `Troubleshoot` > `Additional troubleshooters` > `Windows hardware diagnostics`.
   - **Check for Overheating**:
     - Ensure that the system is not overheating. You can use software like HWMonitor to check temperatures.
   - **Check RAM and Storage**:
     - Use the Memory Diagnostic tool (`Windows Memory Diagnostic`) to check for RAM issues.
     - Use the Storage Check tool (`chkdsk`) to check for disk errors.

### 5. **Check System Updates and Drivers**
   - **Check for Windows Updates**:
     - Go to `Settings` > `Windows Update` and check for any pending updates. Install any available updates.
   - **Update Device Drivers**:
     - Use Device Manager (`Win + X` > `Device Manager`) to check for outdated or missing drivers. Update drivers if necessary.

### 6. **Check for Scheduled Tasks and Maintenance**
   - **Review Scheduled Tasks**:
     - Use Task Scheduler (`Win + R`, type `taskschd.msc`, and press Enter) to review any scheduled tasks that might be causing reboots.
   - **Check Windows Maintenance Tasks**:
     - Windows 11 runs maintenance tasks automatically, which might cause reboots. Review the settings in `Settings` > `System` > `Power & sleep` to see if any maintenance settings are causing unexpected reboots.

### 7. **Check for Recent Changes**
   - **Review Recent Changes**:
     - Consider any recent changes made to the system, such as installing new software, updating drivers, or making changes to system settings. Revert or troubleshoot any recent changes that might be causing the issue.

### 8. **Consult the Windows Support Community**
   - **Search Online Forums**:
     - Search online forums like Reddit’s r/Windows11 or Microsoft’s community forums for similar issues and potential solutions.
   - **Contact Microsoft Support**:
     - If the issue persists, consider reaching out to Microsoft Support for further assistance.

By following this plan, you should be able to identify the cause of the reboot and take appropriate action to resolve the issue.
```

---

### Model 36
`status=ok, words=293`

```text
To diagnose and fix the issue causing your Windows 11 computer to reboot unexpectedly, follow this organized plan:

1. **Check for Windows Updates:**
   - Review installed updates in the Windows Update section under Settings.
   - Consider rolling back a problematic update via Control Panel.

2. **Analyze Event Viewer Logs:**
   - Open Event Viewer and examine System and Application logs for errors around reboot times.
   - Search online for specific error codes found.

3. **Run System File Checker (SFC):**
   - Use Command Prompt to execute `sfc /scannow` to check for corrupted system files.
   - Run DISM command `dism /online /cleanup-image /restorehealth` to repair the Windows image.

4. **Check for Hardware Issues:**
   - Monitor CPU and GPU temperatures using tools like HWMonitor.
   - Test RAM with the built-in Memory Diagnostic Tool.

5. **Review Power Settings:**
   - Adjust power management settings in Control Panel to avoid unintended reboots.

6. **Inspect and Update Drivers:**
   - Use Device Manager to check for devices with issues (yellow exclamation marks).
   - Update or reinstall drivers, focusing on chipset, graphics, and network drivers.

7. **Scan for Malware:**
   - Perform a full system scan with Windows Security and additional antivirus software.

8. **Run Hardware Tests:**
   - Utilize built-in tests for memory, storage, and other components to identify hardware failures.

9. **Consider Fresh Install:**
   - Backup data and perform a clean install of Windows if issues persist.

10. **Enable and Schedule Updates:**
    - Set automatic updates with scheduled timings to minimize disruption.

11. **Check for Software Conflicts:**
    - Look through logs for mentions of specific applications causing reboots.

12. **Monitor System Post-Troubleshooting:**
    - Observe if reboots cease after each step to identify the resolution.

By systematically addressing each potential cause, you can identify and resolve the issue causing your computer to reboot unexpectedly.
```

---

### Model 37
`status=ok, words=949`

```text
# Plan: Diagnose an Unexpected Reboot on Windows 11

## Phase 1 – Gather Evidence (do this *before* rebooting again)

1. **Open Event Viewer** (`eventvwr.msc`)
   - **System log → last few hours of the incident**
     - Look for **Event ID 41** (Kernel-Power: *"The system has rebooted without cleanly shutting down"*) – confirms an unclean reboot.
     - Look for **Event ID 1074** (User-Initiated) – tells you *who/what* issued the shutdown (e.g., a service, a user session, `shutdown.exe`).
     - Look for **Event ID 6008 / 6006 / 1001** – abnormal shutdown, clean shutdown, unexpected shutdown.
     - Note the **BugcheckCode** field in Event 41 if present (e.g., `0x000000D1` → driver fault).
   - **Application log** – check for `Application Error` or `.NET Runtime` crashes right before the reboot.

2. **Check for dump files**
   - `C:\Windows\Minidump\` → any `.dmp` files from the timestamp?
   - `C:\Windows\MEMORY.DMP` → full dump?
   - `C:\Windows\System32\config\` – check `hiveloop` or `regback` for corruption signs.
   - If dumps exist, you'll analyse them in Phase 4.

3. **Quick command-line check**
   ```
   wevtutil qe System /q:"*[System[(EventID=41 or EventID=1074 or EventID=6008)]]" /c:10 /rd:true /f:text
   wmic logfile get /format:list
   ```
   Also run `dism /online /get-startupinfo` and `sfc /scannow` while you're in a terminal.

---

## Phase 2 – Isolate the Trigger Category

Pick the branch that matches your findings:

| Clue | Likely cause | Go to |
|---|---|---|
| Event 41, **no** Bugcheck, no dump | Hard power loss / PSU / thermal | § 3 A |
| Event 41, **with** Bugcheck code | Driver / kernel crash | § 3 B |
| Event 1074 present | Someone/something called `shutdown` | § 3 C |
| No events at all, instant reboot | BIOS/firmware or PSU | § 3 A |
| Reboot only after heavy GPU/CPU load | Thermal or power delivery | § 3 A |

### A – Power / Thermal / Hardware
- **BIOS/UEFI log** (if your motherboard exposes one via `ipmitool` or vendor utility – e.g. ASUS, MSI, Dell iDRAC). Look for thermal-trip or power-fault entries.
- **Hardware Monitor**: `hwinfo64` or `OCCT` – review last-session CPU/GPU temps, voltages.
- **PSU sanity**: swap in a known-good PSU, or check for 12 V rail sag under load.
- **RAM**: `mdsched.exe` (Windows Memory Diagnostic) → restart → run full test.
- **Disk**: `chkdsk C: /f /r` (scheduled on next boot) and check SMART with CrystalDiskInfo.
- **Thermal**: check for dust, dried thermal paste, blocked intake.

### B – Driver / Kernel Crash
- Open the `.dmp` / `MEMORY.DMP` in **WinDbg** (free from MS Store or WDK):
  ```
  !analyze -v
  ```
  Note the **faulting driver** (e.g., `nvlddmkm.sys`, `rtwlanu.sys`).
- Cross-reference the driver with the **bugcheck code** in Microsoft's list.
- Update or roll back that driver. Check **Device Manager → Driver events** and **System log for `driverPowerStateFailure` / `driverWarning`**.
- Temporarily disable third-party kernel drivers (antivirus, VPN, RivaTuner, etc.) one by one.

### C – User / Software / Update Initiated
- Event 1074 tells you the **initiating process & user**.
- Check **Task Scheduler** for any `shutdown /r /f` tasks.
- Check **Windows Update history** (`Settings → Windows Update → Update history`) – was a feature update or driver install right before the reboot?
- Look in **Group Policy** (`gpedit.msc`) under *Computer Config → Admin Templates → Windows Components → Windows Update* for "No auto reboot with logged on users" settings.
- Check for **third-party "update" agents** (Intel ME, Dell Command Update, OEM utilities) that schedule reboots.

### D – Malware / WMI Persistence
- `wmic /namespace:\\root\subscription process list`
- Review `C:\ProgramData\Microsoft\Windows\WMI` and WMI event subscribers.
- Run a full **Microsoft Defender Offline scan** or Malwarebytes.

---

## Phase 3 – Reproduce / Observe (if the issue is intermittent)

- Install **Windows Performance Recorder (WPR)** or **xperf** to capture a 60-second kernel trace around the next reboot.
- Enable **Page File = system managed** and ensure **Write down debug info = Small memory dump** so you *always* get a minidump.
  `Sysdm.cpl → Advanced → Startup and Recovery`
- Keep a **hand-written log** of what you were doing (apps, load, network) in the 5 min before each event.

---

## Phase 4 – Analyse Dumps (if Phase 1 produced any)

1. Install **WinDbg Preview** (Microsoft Store).
2. Open the `.dmp`, run `!analyze -v`.
3. Read the **MODULE_NAME**, **IMAGE_NAME**, **BUGCHECK_CODE**, and **STACK_TEXT**.
4. If it's a third-party driver → update/rollback/uninstall.
5. If it's a Microsoft kernel component → check for the latest cumulative update; search the bugcheck code + Windows build on Microsoft's known-issue page.
6. For RAM-related codes (`0x9F`, `0x117`): re-run memory diagnostics, test each stick individually.

---

## Phase 5 – Rule Out the OS Itself

- `sfc /scannow`
- `DISM /Online /Cleanup-Image /RestoreHealth`
- Boot from a **Win11 USB installer → Troubleshoot → Command Prompt → `chkdsk /f /r`**
- Create a **new local admin account**; reproduce. If it stops → profile/corruption.
- Last resort: **in-place repair install** (keeps files & apps) or a clean install.

---

## Phase 6 – Document & Close

- Write down: timestamp, Event IDs, bugcheck code, faulting module, hardware changes, software changes.
- If it's a **recurring** problem, open a ticket with the hardware vendor (motherboard/PSU) or the driver vendor with the dump file attached.
- If it was a **one-off** (e.g., a bad Windows Update), confirm the fix is applied and monitor for 1–2 weeks via Event Viewer before closing.

---

> **Rule of thumb:** 80 % of "mystery reboots" on Win 11 are (1) a GPU/NIC driver fault, (2) a power/thermal trip, or (3) a Windows Update / OEM utility forcing a restart. The Event Log entry almost always points you to which one it is before you touch any hardware.
```
