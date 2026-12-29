---
type: advice
job: advisor
observed_at: 2026-12-28T11:53:49-06:00
updated: 2026-12-28
as_of: 2026-12-28
claim_status: draft
outcome: partial
matter: RYZEN5600GT network download stalls
prior: none
sources:
  - Z:/niah/network-diag-report-RYZEN5600GT-20261228-115125.txt (22,417 bytes, SHA-256
    afa5923c049a222827be6d81a1f044adae0e5447cbbaaaa032aeae9a174a7fa5; machine report copied to
    Z:\niah; report's own path line says it ran from C:\Users\dirt\Downloads\niah\network-diag-report-RYZEN5600GT-20261228-115125.txt)
tags: [advice, network, download, stall, wifi, mediatek, rz616, windows11, ryzen5600gt]
---
# Advice: RYZEN5600GT network download report - first read

## Bottom line

**The fault did not reproduce in this 27-second run.** All three 50 MB downloads completed at
29.7-32.0 MB/s with no pause >= 1 s (max gap 0.08 s), gateway/internet ping was clean, path MTU
was 1500, DNS and TCP connects were fast, and NIC error/discard deltas were 0. That only shows the
path was healthy at 11:51; it does not clear the machine.

**Strongest lead: the MediaTek Wi-Fi driver on the active link.** The only route is Wi-Fi
(`RZ616 Wi-Fi 6E 160MHz`, MediaTek driver `3.4.0.1063`, dated 2024-06-29) while Ethernet is
disconnected. The System log shows the MediaTek WLAN Extensibility Module (`mtkihvx.dll`)
stopping and restarting: **2026-12-28 11:02:45 -> 11:02:47** (about 49 minutes before the run)
and 2026-12-26 18:37:20 (around a service stop/start at boot). If a download stalled around
11:02 today, that 2-second module reset is the best candidate in this report.

## What the report says (evidence)

- Machine: `RYZEN5600GT`, `To Be Filled By O.E.M. B550M-C R2.0`, Windows 11 Pro build 26300;
  last boot 2026-12-26 18:37:49; run elevated (Administrator: True); report elapsed 27 s.
- Active adapter: **Wi-Fi** `RZ616 Wi-Fi 6E 160MHz`, 2.4 Gbps, ifIndex 10, MediaTek, Inc.
  `3.4.0.1063`, driver date `2024-06-29`; IPv4 `192.168.0.207/24`, gateway `192.168.0.1`,
  DNS `192.168.0.1`, interface metric 30, MTU 1500. Wi-Fi advanced settings: Power Saving
  Disabled, U-APSD Disabled, Roaming Aggressiveness Medium-Low, 802.11ax, highest transmit power.
- **Ethernet** `Realtek PCIe GbE Family Controller` is **Disconnected** (0 bps). **Tailscale**
  tunnel is Up (100.123.240.99/32, IPv6 ULA, MTU 1280, metric 5) but is not a default route; the
  only IPv4 default route is Wi-Fi via 192.168.0.1 (effective metric 30). No IPv6 default route.
- Downloads: URL `https://speed.cloudflare.com/__down?bytes=52428800` (50 MiB), 3 attempts all
  `OK`: 1.68 s / 29.71 MB/s (headers 0.24 s, first data 0.26 s); 1.59 s / 31.47 MB/s (0.15 /
  0.16 s); 1.56 s / 32.04 MB/s (0.16 / 0.17 s). Pauses 0 each, max gap 0.08 s.
- NIC deltas: Wi-Fi received 150.82 MB, discarded 0, errors 0 (recv and send); Tailscale 0.
- Ping: gateway 10/10, 3 ms, jitter 0; 1.1.1.1 10/10, avg 35 ms, max 38 ms; 8.8.8.8 10/10,
  avg 45 ms, max 47 ms. Traceroute 6 hops to 1.1.1.1 in ~35 ms. Path MTU: all DF payloads
  1200-1472 succeeded (estimated MTU 1500).
- DNS: cloudflare.com A 63 ms, AAAA 46 ms; microsoft.com A 39 ms. TCP connect: cloudflare IPv4
  49 ms OK, 1.1.1.1:443 40 ms, 8.8.8.8:443 48 ms. **IPv6 TCP connect failed**: "A socket operation
  was attempted to an unreachable network" (expected with no IPv6 default route; low priority,
  but broken IPv6 can stall apps that try IPv6 first).
- Wi-Fi signal: **unknown** - `netsh wlan show interfaces` was blocked: "Network shell commands
  need location permission to access WLAN information"; `WlanQueryInterface` returned error 5
  (Access is denied).
- Problem device: Display **Microsoft Basic Display Adapter**, Error, `CM_PROB_FAILED_START`
  (`PCI\VEN_1002&DEV_683F...`, AMD graphics device not starting). Separate from networking, but
  a machine/driver health issue; the AMD display driver is not working.
- Event log (System):
  - Network/Wi-Fi warnings last 48 h: 2 x `Microsoft-Windows-WLAN-AutoConfig` **10002** Warning,
    "WLAN Extensibility Module has stopped. Module Path: C:\WINDOWS\system32\mtkihvx.dll" at
    2026-12-28 11:02:45 and 2026-12-26 18:37:20. Companion 10001 starts at 11:02:47 and
    18:38:02; service started 4000 18:38:02 and stopped 4001 18:37:20 on 12-26.
  - No 8001/8002/8003 WLAN connect/disconnect events appear in the report because the script
    only searched the System log; those events live in the WLAN-AutoConfig/Operational channel
    (script gap, so "connected 0 / failed 0 / disconnected 0" is incomplete).
  - Storage/crash last 72 h: 6 x FilterManager 11 warnings for file-system filters
    `file_protector` and `ngscan` ("does not support bypass IO"), 1 x Volsnap 36 error on
    2026-12-26 04:07:14 (shadow copies of C: aborted, user-imposed limit). No stornvme 129,
    BugCheck, Kernel-Power 41, or WHEA events.

## Limits of this run

- Each 50 MB attempt lasted only ~1.6 s at ~30 MB/s - far too short to catch an intermittent
  stall, and the default test URL was used rather than the URL that actually fails.
- No `-IncludeTcpStats` (TCP retransmission delta not measured); no Wi-Fi signal due to Location
  permission; no WLAN operational-channel connect/disconnect log; no packet trace.
- Report content is machine-generated evidence only; conclusions here are inferences from that
  one run.

## View and next steps (in order)

1. **Catch the failure with the real URL and a longer run** (ideally while it is happening):
   `Network-Diag.bat -Url "<the URL that fails>" -Attempts 5 -MaxSecondsPerAttempt 300`
   (use the actual large/failing download, or a multi-GB public file). A longer failing
   transfer is what will show PAUSE/STALL and where it hangs.
2. **Compare on Ethernet**: plug in a cable (currently disconnected) and run the same test.
   Clean on Ethernet + stalls on Wi-Fi points at Wi-Fi/driver/radio/router wireless.
3. **Update the RZ616 (MediaTek MT7922) Wi-Fi driver** (3.4.0.1063 is dated 2024-06-29) from
   the motherboard vendor / AMD / Windows Update optional drivers; then re-run. Check whether
   the stall time matched the 11:02:45 `mtkihvx.dll` module stop, and look for new 10002/10001
   entries after the next stall.
4. **Test with Tailscale off/disconnected** for comparison if the failing download only happens
   while it is connected (no exit node was routing at test time, but Tailscale was up).
5. Turn on **Location services** (Settings > Privacy & security > Location, including desktop
   apps) temporarily so `netsh wlan` can report signal/channel in the next report.
6. Separately: install/repair the **AMD Radeon graphics driver** (Basic Display Adapter is in
   error) and note the `file_protector` / `ngscan` file-system filters if downloads stall while
   saving to disk.

What would change this view: a rerun with the failing URL showing STALL/PAUSE on Wi-Fi but none
on Ethernet (confirms Wi-Fi/driver), or stalls also on Ethernet (points to router/ISP/path or
host TCP), or stalls only for files saved to disk (points to filter drivers/antivirus/storage).
