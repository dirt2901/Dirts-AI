Network download diagnostic (Windows) - portable
================================================

WHAT IT IS
  A read-only, portable PowerShell diagnostic for a Windows 10/11 machine whose
  downloads stop and start, then hang and time out. It writes a plain-text
  report and changes nothing on the machine.

PORTABLE
  - No install and no fixed paths: copy the folder anywhere (local disk, USB
    stick, mapped network drive, or a UNC share like \\server\share\niah) and
    run it from there.
  - Runs as a normal user by default; no administrator rights or UAC prompt are
    required. The report notes Administrator: False/True.
  - Windows 10/11 only (not Linux/macOS). Uses only built-in Windows
    PowerShell 5.1 (falls back to PowerShell 7 if powershell.exe is missing).
    Handles folder names with spaces.
  - The report is written next to the script. If that folder is read-only, it
    falls back to the current folder, then %TEMP%, then your user folder; the
    final path is printed at the end.
  - Report name includes the computer name so runs from several machines can
    share one folder:
      network-diag-report-<COMPUTERNAME>-<YYYYMMDD-HHMMSS>.txt

FILES
  Network-Diag.bat    Double-click launcher (no admin needed)
  network-diag.ps1    The diagnostic script
  README.txt          This file

HOW TO RUN
  1. On the machine with the problem, open this folder (for example the shared
     Z:\niah / \\dirty1\share\niah, or copy the folder anywhere first).
  2. Double-click Network-Diag.bat (or from a prompt:
     Network-Diag.bat -Url "https://example.com/big-file.iso").
  3. Wait about 30-60 seconds for a default run. You will see live progress,
     pauses (!! PAUSE) and stalls (!! STALL) as they happen.
  4. Copy the new network-diag-report-*.txt file back to Chief for review.

  Prefer running from PowerShell directly?
      powershell -NoProfile -ExecutionPolicy Bypass -File .\network-diag.ps1

BEST RUN
  Pass the URL that actually fails (the file you were downloading):
      Network-Diag.bat -Url "https://example.com/big-file.iso"
  Or run it while the problem is happening in your browser/downloader.
  A failed run is the most useful run: the report shows exactly where it hung.

  Copying a file from a network share and it fails (for example a NAS file)?
      Network-Diag.bat -CopySource "Z:\software\CinebenchR23.zip" -SkipDownload
  This copies the file to %TEMP%\network-diag-copy\ while timing every second,
  flags PAUSE/STALL, reports WLAN events in the copy window, reports the copied
  file's SHA-256 and deletes the temp copy unless -KeepCopy is given. Use
  -CopyDest <path> to save the copy elsewhere, -CopySha256 <hex> to verify an
  expected hash, and -CopyMaxSeconds <n> for a time limit (default 300; 0 = none).

  Other examples:
      Network-Diag.bat -Quick
      Network-Diag.bat -SkipDownload
      Network-Diag.bat -Attempts 5 -SizeMB 50 -StallSeconds 10
      Network-Diag.bat -Url "https://example.com/file.bin" -Attempts 3
      Network-Diag.bat -CopySource "Z:\software\CinebenchR23.zip" -CopyDest "C:\Users\Public\Downloads" -KeepCopy

OPTIONAL ADMINISTRATOR RUN
  Normal runs already collect nearly everything. To run elevated (extra adapter
  power/advanced details on some machines), add -Admin:
      Network-Diag.bat -Admin
      Network-Diag.bat -Admin -Url "https://example.com/big-file.iso"
  It asks for UAC. If you run from a mapped drive letter it resolves the folder
  to its UNC path first. If you decline UAC it continues without admin rights.

OPTIONS
  -Url <url>                 URL to download for the transfer test.
                             Default: https://speed.cloudflare.com/__down?bytes=<SizeMB>
  -SizeMB <n>                Size requested from the default test URL (default 50;
                             capped at 50 - the public Cloudflare test file returns
                             HTTP 403 for larger requests). Use -Url for larger files.
  -Attempts <n>              Number of download attempts (default 3).
  -MaxSecondsPerAttempt <n>  Stop an attempt after n seconds even if data still
                             arrives (default 90; such an attempt is marked TIME_LIMIT).
  -StallSeconds <n>          Abort an attempt and mark it STALLED if no data arrives
                             for n seconds (default 6).
  -ConnectTimeoutSeconds <n> Abort an attempt if no HTTP headers arrive in n seconds
                             (default 20).
  -PingCount <n>             Pings per target, gateway / 1.1.1.1 / 8.8.8.8 (default 10).
  -Quick                     Short run: 1 attempt, 10 MB, 25 s max, 4 pings, no traceroute.
  -SkipDownload              Static checks, DNS, TCP, MTU, ping and events only.
  -SkipTraceRoute            Skip the traceroute.
  -IncludeTcpStats           Also sample TCP segment/retransmission counters before
                             and after the download test. Off by default because
                             netstat -s takes 1-2 minutes on some Windows 11 systems.
  -CopySource <path>         Source file to copy as a file-copy test (network
                             share, mapped drive or UNC path welcome). Same PAUSE/
                             STALL detection as the download test.
  -CopyDest <path>           Destination file or folder for the copy test
                             (default: %TEMP%\network-diag-copy\<pid>-<filename>).
  -CopySha256 <hex>          Expected SHA-256 of the source; compared with the
                             copied file's hash after a completed copy.
  -CopyMaxSeconds <n>        Stop the copy test after n seconds (default 300; 0 = no limit).
  -CopyBufferKB <n>          Copy buffer size in KB (default 256).
  -KeepCopy                  Keep the copied test file (default: deleted afterwards).
  -OutputDirectory <path>    Folder for the report (default: the script's folder).
  -Admin                     Only for the .bat: request administrator rights.

WHAT IT TESTS (all read-only)
  - System, OS build, uptime; problem devices in Device Manager
  - Every network adapter: driver provider/version/date, link speed, IP settings,
    interface metric/MTU, DNS servers, enabled bindings/filter drivers (VPN etc.),
    power management, advanced properties (offloads, power saving, roaming)
  - Wi-Fi: netsh wlan status, signal strength, channel/rates
  - Default routes, proxy settings (WinHTTP, Internet Settings, env vars),
    netsh TCP global settings, checksum/LSO/RSC offload settings
  - DNS lookups with timing (IPv4 and IPv6)
  - TCP connect timing to the download host (IPv4 and IPv6), 1.1.1.1:443, 8.8.8.8:443
  - Path MTU (ping with do-not-fragment, 1200-1472 byte payloads)
  - Ping to gateway and internet: loss, min/avg/max latency, jitter, timeouts
  - Traceroute to 1.1.1.1 (skipped with -Quick)
  - Download attempts: HTTP status, time to headers, time to first byte,
    per-second throughput timeline, pauses (>= 1 s with no data), hard stall
    (no data for StallSeconds -> aborted), truncated transfer, connect timeout,
    HTTP errors
  - Optional file-copy test (-CopySource): copies the file with the same
    per-second timeline and PAUSE / STALL / TIME_LIMIT detection, reports WLAN
    module events during the copy window, SMB connections, SHA-256 of the copy
    and NIC counter deltas during the copy
  - NIC error and discard counter deltas during the test (TCP retransmission
    delta too, when -IncludeTcpStats is given)
  - System event log: network/Wi-Fi/driver/TCP warnings and errors (48 h),
    Wi-Fi connect/disconnect events from the WLAN-AutoConfig Operational channel
    (48 h), storage/crash events such as stornvme 129 resets, BugCheck,
    Kernel-Power 41, WHEA (72 h)
  - FINDINGS section at the end: tagged [HIGH] / [WARN] / [OK] / [INFO] hints
    derived only from this run's observations

  The only network traffic is pings, DNS lookups, TCP connection tests, the
  download attempts and (when -CopySource is given) the file copy. The only
  files written are the report .txt and, for -CopySource, the temporary copied
  file (deleted afterwards unless -KeepCopy is given).

HOW TO READ THE REPORT
  The last section, FINDINGS AND LIKELY CAUSES, is the short version; the
  sections above hold the raw evidence. Typical signals:
  - [HIGH] Download ... STALLED / CONNECT_TIMEOUT: the problem reproduced.
    Look at the attempt timeline and the pauses just before the failure.
  - [HIGH] File copy test failed, or WLAN events during the copy window:
    the replayed copy failed; check whether the MediaTek WLAN module stopped
    during it, and compare the same copy over Ethernet.
  - Gateway ping loss/latency while internet is fine or vice versa: local link
    (Wi-Fi/driver/cable/router) versus upstream/ISP clue.
  - Path MTU below 1472: large transfers stall while small pages load -> MTU.
  - NIC error/discard counters or TCP retransmissions rising: frames/segments
    are being lost or retried.
  - MediaTek Wi-Fi or Wi-Fi reconnect events: suspect the Wi-Fi driver/radio;
    run the same test on Ethernet for comparison.
  - stornvme 129 / BugCheck / Kernel-Power 41 in the event log: NVMe resets or
    bugchecks freeze disk I/O and can stall downloads (known Morefine issue).
  - No findings and all downloads OK: the fault did not reproduce during this
    run; rerun with -Url "<failing URL>" or during the problem.

OPTIONAL PACKET TRACE (only if Chief asks for it)
  In an elevated Command Prompt while reproducing the problem:
      netsh trace start capture=yes tracefile=C:\net-diag.etl maxsize=512 filemode=circular overwrite=yes
      ...reproduce the failed download...
      netsh trace stop
  Then copy C:\net-diag.etl (and the .cab file if created) back for review.
  The script itself does NOT start a trace.

EXIT CODE
  0 = run finished and the report was written (findings may still be warnings/errors).
