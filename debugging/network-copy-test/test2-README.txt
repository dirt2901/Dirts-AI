test2 - download CinebenchR23.zip into Downloads with live progress and error report
==================================================================================

WHAT IT DOES
  Downloads the file that keeps failing: Z:\software\CinebenchR23.zip (fallback
  \\dirty1\share\software\CinebenchR23.zip) from the network share into the real
  Downloads folder on this machine:
      C:\Users\<you>\Downloads\CinebenchR23.zip
  (the actual Downloads folder is looked up, so OneDrive/relocated Downloads
  also works). On success the file is kept there and verified by SHA-256
  (fff6d34b...7c42 for CinebenchR23.zip, 249.82 MB).

  While it downloads it prints live progress every second to the screen AND the
  report: percent, MB done / total, current MB/s and average MB/s. Any PAUSE
  (>= 1 s with no data), STALL (no data for 6 s -> aborts and deletes the
  partial file), TIME_LIMIT, read/write error or SHA-256 mismatch is recorded
  immediately in the report and listed in an ERRORS RECORDED section. It retries
  up to 3 times (2 s apart) and stops as soon as one attempt succeeds. If the
  file is already in Downloads and matches the expected hash it says so and
  skips the download.

  It also shows the active link (Wi-Fi or Ethernet, adapter, speed, driver),
  Wi-Fi signal when Windows allows it, Tailscale/virtual adapters, WLAN
  AutoConfig events during each attempt, and NIC error/discard deltas.

FILES
  test2.bat          Double-click launcher (no admin needed)
  test2.ps1          The script
  test2-README.txt   This file

HOW TO RUN (on the RYZEN5600GT machine)
  1. Open Z:\niah (or the folder you copied test2.* into).
  2. Double-click test2.bat while the copy problem is happening (or just before
     you would normally try the download). Takes roughly 10-60 seconds.
  3. The file, when the download succeeds, is in your Downloads folder:
     C:\Users\dirt\Downloads\CinebenchR23.zip
  4. Copy the new test2-report-*.txt back into Z:\niah for review.
  5. If it fails on Wi-Fi, plug in an Ethernet cable so Ethernet becomes the
     active route, then run test2.bat again for comparison.

OPTIONS
  -Attempts 5                 More download attempts before giving up (default 3;
                              stops early on success).
  -StallSeconds 10            Wait longer before calling a stall (default 6).
  -MaxSecondsPerCopy 600      Longer per-attempt limit (default 300; 0 = no limit).
  -Source "<path>"            Download a different file (clear the hash check with
                              -ExpectedSha256 "" if it is not CinebenchR23.zip).
  -Dest "<file or folder>"    Different destination (default: Downloads\CinebenchR23.zip).
  -ExpectedSha256 "<hex>"     Expected SHA-256 (empty string disables the check).
  -OutputDirectory "<path>"   Folder for the report (default: script folder).

WHAT THE OUTPUT MEANS
  - [OK] Download complete ... File saved to C:\Users\...\Downloads\CinebenchR23.zip:
    the download worked; the file is in Downloads and the SHA-256 matched.
  - PAUSE / STALL / ERROR / TIME_LIMIT: the failure reproduced; the report shows
    the second-by-second progress and how much arrived before it stopped, and
    the partial file is removed so Downloads is never left with a half file.
  - ERRORS RECORDED: every failed attempt with time, outcome, bytes copied and
    the exact error text (or "No errors recorded.").
  - WLAN events during the download window: 10002 = MediaTek WLAN Extensibility
    Module stopped, 10001 = started, 8001/8002/8003 = Wi-Fi connect / fail /
    disconnect. A stop or disconnect during a failed download points at the
    Wi-Fi driver/radio (MediaTek RZ616, driver 3.4.0.1063 is old;
    MediaTek_WLAN(v3.4.0.1063).zip on the share is the same version, not newer).

Windows 10/11, Windows PowerShell 5.1 (built in) or PowerShell 7. Read-only for
the source file; the only files written are the downloaded file in Downloads and
the report test2-report-<COMPUTERNAME>-<timestamp>.txt (beside the script, or
fallback: current folder, %TEMP%, user profile - final path printed at end).
