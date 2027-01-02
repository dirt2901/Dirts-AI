# Reference answer: plan to find the cause of a reboot on Windows 11

Assume the reboot is unexpected. If it was user- or update-initiated, confirm that first and look for the triggering schedule/update instead.

1. **Capture the basic facts.** Note the exact date and time of each reboot, whether it is recurring, and whether a blue screen or error code appeared. Record what was running, any recent Windows updates, driver or hardware changes, overheating, power/battery problems, and whether the restart happened during sleep, idle, startup, or heavy load.

2. **Build a timeline from Windows logs.** Open Event Viewer (`eventvwr.msc`) and review **Windows Logs > Application and System** around the reboot time. Look especially for:
   - Kernel-Power Event ID 41 (unexpected power loss/restart with no clean shutdown)
   - Event ID 6008 (unexpected shutdown)
   - Event IDs 1074/1076 (a process requested the restart and its stated reason)
   - BugCheck Event ID 1001 and WHEA-Logger errors
   - Startup/shutdown events 6005, 6006, and 6009
   Also use a custom view or filter by the reboot timestamp rather than scanning the entire log.

3. **Check Reliability Monitor.** Run `perfmon /rel` (or open Reliability Monitor) and inspect the timeline for red errors, Windows Update activity, driver installs, application crashes, and repeated patterns.

4. **Review recent changes.** Check **Settings > Windows Update > Update history**, installed applications, Device Manager (devices with warnings/errors), startup programs, and scheduled tasks. Correlate anything installed or changed shortly before the first reboot; roll it back or disable it to test.

5. **Inspect crash data if a bug check occurred.** Check `C:\Windows\Minidump` (and `C:\Windows\MEMORY.DMP`), read the dump with WinDbg or BlueScreenView, and temporarily disable automatic restart on system failure so the stop code remains visible. Use Event ID 1001 to confirm the bug-check code.

6. **Check power and hardware health.** Look at temperatures and cooling, power supply/battery, RAM seating, and cables. Run Windows Memory Diagnostic (`mdsched.exe`) or MemTest86 and check disk health with vendor tools/SMART and `chkdsk`. Review WHEA events and use `powercfg /lastwake`, `powercfg /requests`, and `powercfg /sleepstudy` where relevant. Test disabling Fast Startup and check wake timers/power settings.

7. **Isolate software causes.** Test in Safe Mode or perform a clean boot, update or roll back suspect drivers, run `sfc /scannow` and `DISM /Online /Cleanup-Image /RestoreHealth`, and scan for malware. Only use tools such as Driver Verifier when a driver is suspected and a recovery path is available.

8. **Correlate, test one change at a time, and verify.** Record findings, reproduce only if safe, and change one variable at a time before monitoring for another reboot. Back up important data and keep BitLocker recovery keys available. If the logs point to hardware, escalate to the PC manufacturer or Microsoft Support with the collected event and dump details.
