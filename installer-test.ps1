#Requires -Version 5.1
<#
.SYNOPSIS
    Test the Finder installers inside the ai-vm-framework Hyper-V VMs.

.DESCRIPTION
    installer-test creates a pre-test Hyper-V checkpoint (snapshot) on each
    selected VM, starts the VM with the ai-vm-framework Default Switch network,
    opens VMConnect, and pauses so the owner can log in. After the owner presses
    Enter, the script serves the local Finder installer scripts over a temporary
    restricted HTTP endpoint, types the short bootstrap command into the guest
    terminal, waits for the guest installer result, records the outcome and
    screenshot, closes the VM, restores the pre-test checkpoint, and verifies
    the VM is Off again.

    Built-in VM order (same as the ai-vm-framework Hyper-V guides and the
    grade-vm-testing workflow):
        Win11, Linux, GhostBSD

    -Mode Run      Actual Hyper-V run (must be elevated; installer-test.bat
                   self-elevates).
    -Mode DryRun   Validate local files and print the plan; no VM changes.
    -Mode SelfTest Validate the HTTP result server, guest bootstrap scripts,
                   report parser and file serving locally; no Hyper-V needed.

.PARAMETER Mode
    Run (default), DryRun, or SelfTest.

.PARAMETER VMNames
    Ordered VM names. Built-ins: Win11, Linux, GhostBSD.

.PARAMETER SnapshotPrefix
    Prefix for the generated pre-test checkpoint name. The default includes a
    timestamp unique to this run.

.PARAMETER SnapshotName
    Explicit pre-test checkpoint name (overrides SnapshotPrefix/timestamp).

.PARAMETER WorkRoot
    Results/work root. Default: installer-test-results next to this script.
    Each run writes a timestamped subfolder containing http files, logs,
    screenshots, per-VM outcomes, summary.csv and summary.json.

.PARAMETER Port
    Host HTTP bootstrap port. Default 8766. Keep it free when running.

.PARAMETER ResultTimeoutSec
    Seconds to wait for each guest to POST/GET its installer outcome. Default
    1800 (30 minutes) to allow prerequisite downloads/installs.

.PARAMETER TypeDelayMs
    Delay between synthetic keystrokes sent to VMConnect. Default 10 ms.

.PARAMETER SkipLoginPrompt
    Skip the owner login pause (only for unattended/repeat runs when the guest
    is already logged in at the desktop).

.PARAMETER DeleteSnapshotAfterRestore
    Remove the temporary pre-test checkpoint after a verified restore. Default
    is to keep it for owner review, matching the existing VM test workflow.

.EXAMPLE
    .\installer-test.bat
    .\installer-test.ps1 -Mode DryRun
    .\installer-test.ps1 -Mode SelfTest
    .\installer-test.ps1 -Mode Run -VMNames Win11,Linux,GhostBSD
#>
[CmdletBinding()]
param(
    [ValidateSet('Run', 'DryRun', 'SelfTest')]
    [string]$Mode = 'Run',
    [string[]]$VMNames = @('Win11', 'Linux', 'GhostBSD'),
    [string]$SnapshotPrefix = 'pre-installer-test',
    [string]$SnapshotName = '',
    [string]$WorkRoot = '',
    [int]$Port = 8766,
    [int]$ResultTimeoutSec = 1800,
    [int]$TypeDelayMs = 10,
    [switch]$SkipLoginPrompt,
    [switch]$DeleteSnapshotAfterRestore
)

$ErrorActionPreference = 'Stop'

$script:FirewallRule = 'Finder-Installer-Test-HTTP'
$script:LogPath = $null
$script:RunDir = $null
$script:HttpRoot = $null
$script:IncomingDir = $null
$script:OutcomesDir = $null
$script:ScreenshotDir = $null
$script:OpenedVmConnectIds = @()
$script:ConsoleInputInitialized = $false

function Write-Log {
    param([string]$Message, [string]$Level = 'INFO')
    $stamp = Get-Date -Format 'HH:mm:ss'
    $line = ('[{0}] [{1}] {2}' -f $stamp, $Level, $Message)
    if ($script:LogPath) {
        try { Add-Content -LiteralPath $script:LogPath -Value $line -Encoding UTF8 } catch { }
    }
    $color = switch ($Level) {
        'ERROR' { 'Red' }
        'WARN' { 'Yellow' }
        'PASS' { 'Green' }
        default { 'Gray' }
    }
    Write-Host $line -ForegroundColor $color
}

function Write-Utf8NoBom {
    param([string]$Path, [string]$Text)
    $parent = Split-Path -Parent $Path
    if ($parent) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    $lfText = ($Text -replace "`r`n", "`n")
    [IO.File]::WriteAllText($Path, $lfText, (New-Object Text.UTF8Encoding($false)))
}

function Assert-Administrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        throw 'Administrator rights are required for -Mode Run. Use installer-test.bat (self-elevates) or run from an elevated PowerShell.'
    }
}

function Get-FreeTcpPort {
    $listener = New-Object Net.Sockets.TcpListener([Net.IPAddress]::Loopback, 0)
    $listener.Start()
    try { return ([Net.IPEndPoint]$listener.LocalEndpoint).Port } finally { $listener.Stop() }
}

function Find-HostPython {
    $candidates = New-Object System.Collections.Generic.List[object]
    foreach ($name in @('python', 'python.exe', 'python3', 'python3.exe')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cmd -and $cmd.Source) { $candidates.Add($cmd.Source) }
    }
    $pyLauncher = Get-Command py -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($pyLauncher -and $pyLauncher.Source) {
        try {
            $out = @(& $pyLauncher.Source -3 -c 'import sys; print(sys.executable)' 2>$null)
            if ($LASTEXITCODE -eq 0 -and $out.Count -gt 0) {
                $exe = ([string]$out[-1]).Trim()
                if ($exe -and (Test-Path -LiteralPath $exe -PathType Leaf)) { $candidates.Add($exe) }
            }
        } catch { }
    }
    if ($env:LOCALAPPDATA) {
        foreach ($root in @((Join-Path $env:LOCALAPPDATA 'Programs\Python'), (Join-Path $env:LOCALAPPDATA 'Python'))) {
            if (Test-Path -LiteralPath $root -PathType Container) {
                foreach ($dir in @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending)) {
                    $exe = Join-Path $dir.FullName 'python.exe'
                    if (Test-Path -LiteralPath $exe -PathType Leaf) { $candidates.Add($exe) }
                }
            }
        }
    }
    $seen = @{}
    foreach ($candidate in $candidates) {
        if (-not $candidate) { continue }
        $key = ([string]$candidate).ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        try {
            $out = @(& $candidate -c 'import sys; print(sys.executable); print(sys.version_info[0], sys.version_info[1])' 2>$null)
            if ($LASTEXITCODE -eq 0 -and $out.Count -ge 2) {
                $exeOut = ([string]$out[0]).Trim()
                $parts = ([string]$out[-1]).Trim() -split '\s+'
                if ($parts.Count -ge 2 -and ([int]$parts[0] -gt 3 -or ([int]$parts[0] -eq 3 -and [int]$parts[1] -ge 7))) {
                    if ($exeOut -and (Test-Path -LiteralPath $exeOut -PathType Leaf)) { return [IO.Path]::GetFullPath($exeOut) }
                    return [IO.Path]::GetFullPath($candidate)
                }
            }
        } catch { }
    }
    return $null
}

function Get-VmDefinitions {
    return @(
        [pscustomobject]@{
            Name = 'Win11'; GuestOs = 'windows'; Installer = 'install.ps1'
            Target = '%LOCALAPPDATA%\Programs\Finder'
            Bootstrap = 'windows'
        },
        [pscustomobject]@{
            Name = 'Linux'; GuestOs = 'linux'; Installer = 'install.sh'
            Target = '$HOME/.local/opt/finder'
            Bootstrap = 'linux'
        },
        [pscustomobject]@{
            Name = 'GhostBSD'; GuestOs = 'bsd'; Installer = 'install.sh'
            Target = '$HOME/Applications/Finder'
            Bootstrap = 'bsd'
        }
    )
}

function Get-SelectedVms {
    param([string[]]$Names)
    $defs = @(Get-VmDefinitions)
    $selected = @()
    $expanded = @()
    foreach ($entry in $Names) {
        foreach ($part in ([string]$entry -split ',')) {
            $trimmed = $part.Trim()
            if ($trimmed) { $expanded += $trimmed }
        }
    }
    foreach ($name in $expanded) {
        $def = @($defs | Where-Object { $_.Name -eq $name })
        if ($def.Count -eq 0) {
            throw ("Unknown VM name '{0}'. Built-in VMs: {1}" -f $name, (($defs | ForEach-Object { $_.Name }) -join ', '))
        }
        $selected += $def[0]
    }
    if ($selected.Count -eq 0) { throw 'No VMs selected.' }
    return $selected
}

function Get-DefaultSwitchNetwork {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop |
        Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } |
        Select-Object -First 1
    if (-not $h) { throw 'Could not find host vEthernet (Default Switch) IPv4 address.' }
    $p = [int]$h.PrefixLength
    $m = [uint32]0
    if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }
    $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($b)
    $n = [BitConverter]::ToUInt32($b, 0) -band $m
    $nb = [BitConverter]::GetBytes([uint32]$n); [array]::Reverse($nb)
    $network = (New-Object System.Net.IPAddress(,$nb)).ToString()
    return [pscustomobject]@{ Ip = $h.IPAddress; Prefix = $p; Network = $network; Subnet = "$network/$p" }
}

# ---------------------------------------------------------------------------
# Embedded restricted HTTP server (adapted from the Step-3 server process)
# ---------------------------------------------------------------------------
$script:ServerPython = @'
#!/usr/bin/env python3
"""Restricted local HTTP server for the Finder installer VM test."""
import argparse
import base64
import mimetypes
import re
import sys
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, unquote, urlparse

SAFE_ID = re.compile(r"^[A-Za-z0-9._-]{1,80}$")
MAX_BODY = 5 * 1024 * 1024


class Server(ThreadingHTTPServer):
    allow_reuse_address = True
    daemon_threads = True

    def __init__(self, addr, handler, root):
        super().__init__(addr, handler)
        self.root = Path(root).resolve()


class Handler(BaseHTTPRequestHandler):
    server_version = "FinderInstallerTest/1.0"

    def log_message(self, fmt, *args):
        stamp = datetime.now().strftime("%H:%M:%S")
        print("[%s] %s" % (stamp, fmt % args), flush=True)

    def send_bytes(self, code, body=b"", ctype="text/plain; charset=utf-8"):
        if isinstance(body, str):
            body = body.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def store_result(self, test_id, raw):
        incoming = self.server.root / "incoming"
        incoming.mkdir(parents=True, exist_ok=True)
        target = incoming / (test_id + ".txt")
        target.write_bytes(raw)
        print("stored result %s (%d bytes)" % (target.name, len(raw)), flush=True)

    def do_GET(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)
        if path == "/health":
            return self.send_bytes(200, "ok\n")
        if path.startswith("/result/"):
            test_id = path[len("/result/"):].strip("/")
            if not SAFE_ID.match(test_id):
                return self.send_bytes(400, "bad test id\n")
            query = parse_qs(parsed.query)
            if "data" not in query:
                return self.send_bytes(404, "nothing stored under this GET URL\n")
            try:
                raw_b64 = query["data"][0]
                raw = base64.urlsafe_b64decode(raw_b64 + "=" * (-len(raw_b64) % 4))
                self.store_result(test_id, raw)
                return self.send_bytes(200, "stored %s (%d bytes)\n" % (test_id, len(raw)))
            except Exception as exc:
                return self.send_bytes(400, "bad data: %s\n" % exc)
        rel = path.lstrip("/")
        if not rel:
            return self.send_bytes(404, "not found\n")
        rel_path = Path(rel)
        if ".." in rel_path.parts or any(part.startswith(".") for part in rel_path.parts) or rel_path.parts[0].lower() == "incoming":
            return self.send_bytes(404, "not found\n")
        target = (self.server.root / rel_path).resolve()
        try:
            target.relative_to(self.server.root)
        except ValueError:
            return self.send_bytes(404, "not found\n")
        if not target.is_file():
            return self.send_bytes(404, "not found: /%s\n" % rel)
        ctype = mimetypes.guess_type(target.name)[0] or "application/octet-stream"
        if target.suffix.lower() in (".ps1", ".sh", ".bat", ".cmd", ".txt", ".json", ".md"):
            ctype = "text/plain; charset=utf-8"
        return self.send_bytes(200, target.read_bytes(), ctype)

    def do_POST(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)
        if not path.startswith("/result/"):
            return self.send_bytes(404, "not found\n")
        test_id = path[len("/result/"):].strip("/")
        if not SAFE_ID.match(test_id):
            return self.send_bytes(400, "bad test id\n")
        try:
            length = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            length = 0
        if length <= 0 or length > MAX_BODY:
            return self.send_bytes(400, "bad content length\n")
        raw = self.rfile.read(length)
        self.store_result(test_id, raw)
        return self.send_bytes(200, "stored %s (%d bytes)\n" % (test_id, len(raw)))


def main(argv=None):
    parser = argparse.ArgumentParser(description="Finder installer VM test HTTP server")
    parser.add_argument("--bind", required=True)
    parser.add_argument("--port", type=int, required=True)
    parser.add_argument("--root", required=True)
    args = parser.parse_args(argv)
    root = Path(args.root).resolve()
    root.mkdir(parents=True, exist_ok=True)
    (root / "incoming").mkdir(exist_ok=True)
    server = Server((args.bind, args.port), Handler, root)
    print("Finder installer-test server http://%s:%d/ root=%s" % (args.bind, args.port, root), flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
'@

# ---------------------------------------------------------------------------
# Guest bootstrap templates
# ---------------------------------------------------------------------------
$script:BootPsTemplate = @'
$ErrorActionPreference = 'Continue'
$Base = '@@BASE@@'
$VmName = '@@VM@@'
$GuestOs = 'windows'
$Target = Join-Path $env:LOCALAPPDATA 'Programs\Finder'
$Work = Join-Path $env:TEMP ('finder-installer-test-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $Work -Force | Out-Null
$Installer = Join-Path $Work 'install.ps1'
$Started = (Get-Date).ToUniversalTime().ToString('o')
Write-Host "FINDER_INSTALLER_TEST: downloading installer..."
try {
    Invoke-WebRequest -UseBasicParsing -Uri "$Base/install.ps1" -OutFile $Installer -TimeoutSec 60
} catch {
    Write-Host ("FINDER_INSTALLER_TEST: download failed: " + $_.Exception.Message)
    $Installer = $null
}
$Code = 97
if ($Installer) {
    Write-Host "FINDER_INSTALLER_TEST: running installer for $Target"
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $Installer -InstallDir $Target -Yes
    $Code = $LASTEXITCODE
    if ($null -eq $Code) { $Code = 0 }
}
$Finished = (Get-Date).ToUniversalTime().ToString('o')
$MarkerPath = Join-Path $Target 'install.json'
$MarkerPresent = 0
$MarkerProduct = ''
$MarkerPython = ''
$MarkerFossil = ''
$FileCount = ''
if (Test-Path -LiteralPath $MarkerPath -PathType Leaf) {
    $MarkerPresent = 1
    try {
        $m = Get-Content -LiteralPath $MarkerPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $MarkerProduct = [string]$m.product
        $MarkerPython = [string]$m.python_version
        $MarkerFossil = [string]$m.fossil_version
        if ($m.files) { $FileCount = [string]@($m.files).Count }
    } catch { }
}
$Report = @(
    "vm=$VmName",
    "guest_os=$GuestOs",
    "installer=install.ps1",
    "target=$Target",
    "exit_code=$Code",
    "marker_present=$MarkerPresent",
    "marker_product=$MarkerProduct",
    "python_version=$MarkerPython",
    "fossil_version=$MarkerFossil",
    "file_count=$FileCount",
    "started_at=$Started",
    "finished_at=$Finished"
) -join "`n"
$Report = $Report + "`n"
[IO.File]::WriteAllText((Join-Path $Work 'report.txt'), $Report, (New-Object Text.UTF8Encoding($false)))
$Posted = $false
for ($i = 0; $i -lt 3 -and -not $Posted; $i++) {
    try {
        Invoke-WebRequest -UseBasicParsing -Method Post -Uri "$Base/result/$VmName" -ContentType 'text/plain' -Body $Report -TimeoutSec 15 | Out-Null
        $Posted = $true
    } catch { Start-Sleep -Seconds 1 }
}
if (-not $Posted) {
    try {
        $b = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($Report)).TrimEnd('=').Replace('+','-').Replace('/','_')
        Invoke-WebRequest -UseBasicParsing -Uri ("$Base/result/$VmName?data=" + $b) -TimeoutSec 15 | Out-Null
        $Posted = $true
    } catch { }
}
if ($Posted) { Write-Host 'FINDER_INSTALLER_TEST: result uploaded' }
else { Write-Host 'FINDER_INSTALLER_TEST: result upload failed' }
Write-Host "FINDER_INSTALLER_TEST: exit_code=$Code marker_present=$MarkerPresent"
'@

$script:BootShTemplate = @'
#!/bin/sh
set -u
BASE='@@BASE@@'
VM='@@VM@@'
GUEST_OS='@@GUEST_OS@@'
INSTALLER='install.sh'
TARGET="@@TARGET@@"
WORK=$(mktemp -d "${TMPDIR:-/tmp}/finder-installer-test.XXXXXX" 2>/dev/null || mktemp -d) || exit 1
cleanup() { rm -rf "$WORK" 2>/dev/null || true; }
trap cleanup 0 1 2 15
INSTALLER_FILE="$WORK/install.sh"
REPORT="$WORK/report.txt"
STARTED=$(date -u +%Y-%m-%dT%H:%M:%SZ)
echo "FINDER_INSTALLER_TEST: downloading installer..."
DOWNLOAD_FAILED=0
if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$BASE/install.sh" -o "$INSTALLER_FILE" || DOWNLOAD_FAILED=1
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$INSTALLER_FILE" "$BASE/install.sh" || DOWNLOAD_FAILED=1
elif command -v fetch >/dev/null 2>&1; then
    fetch -q -o "$INSTALLER_FILE" "$BASE/install.sh" || DOWNLOAD_FAILED=1
else
    echo "FINDER_INSTALLER_TEST: no downloader (curl/wget/fetch)"
    DOWNLOAD_FAILED=1
fi
CODE=97
if [ "$DOWNLOAD_FAILED" -eq 0 ] && [ -s "$INSTALLER_FILE" ]; then
    echo "FINDER_INSTALLER_TEST: running installer for $TARGET"
    /bin/sh "$INSTALLER_FILE" --dir "$TARGET" --yes
    CODE=$?
else
    echo "FINDER_INSTALLER_TEST: download failed"
fi
FINISHED=$(date -u +%Y-%m-%dT%H:%M:%SZ)
MARKER_PATH="$TARGET/install.json"
MARKER_PRESENT=0
MARKER_PRODUCT=''
MARKER_PYTHON=''
MARKER_FOSSIL=''
FILE_COUNT=''
marker_value() {
    [ -f "$MARKER_PATH" ] || return 0
    sed -n "s/^[[:space:]]*\"$1\"[[:space:]]*:[[:space:]]*\"\\([^\"]*\\)\".*$/\\1/p" "$MARKER_PATH" | sed -n '1p'
}
if [ -f "$MARKER_PATH" ]; then
    MARKER_PRESENT=1
    MARKER_PRODUCT=$(marker_value product)
    MARKER_PYTHON=$(marker_value python_version)
    MARKER_FOSSIL=$(marker_value fossil_version)
    FILE_COUNT=$(awk '/"files"[[:space:]]*:/{f=1;next} f&&/^[[:space:]]*\]/{f=0} f&&/"/{c++} END{print c+0}' "$MARKER_PATH" 2>/dev/null || true)
fi
cat > "$REPORT" <<EOF
vm=$VM
guest_os=$GUEST_OS
installer=install.sh
target=$TARGET
exit_code=$CODE
marker_present=$MARKER_PRESENT
marker_product=$MARKER_PRODUCT
python_version=$MARKER_PYTHON
fossil_version=$MARKER_FOSSIL
file_count=$FILE_COUNT
started_at=$STARTED
finished_at=$FINISHED
EOF
UPLOADED=0
if command -v curl >/dev/null 2>&1; then
    if curl -fsS -X POST -H 'Content-Type: text/plain' --data-binary "@$REPORT" "$BASE/result/$VM" >/dev/null 2>&1; then
        UPLOADED=1
    fi
fi
if [ "$UPLOADED" -eq 0 ]; then
    B64=""
    if command -v base64 >/dev/null 2>&1; then
        B64=$(base64 "$REPORT" 2>/dev/null | tr -d '\r\n' | tr '+/' '-_' | tr -d '=')
    fi
    if [ -n "$B64" ]; then
        URL="$BASE/result/$VM?data=$B64"
        if command -v curl >/dev/null 2>&1 && curl -fsS "$URL" >/dev/null 2>&1; then
            UPLOADED=1
        elif command -v wget >/dev/null 2>&1 && wget -qO /dev/null "$URL" 2>/dev/null; then
            UPLOADED=1
        elif command -v fetch >/dev/null 2>&1 && fetch -q -o /dev/null "$URL" 2>/dev/null; then
            UPLOADED=1
        fi
    fi
fi
if [ "$UPLOADED" -eq 1 ]; then
    echo "FINDER_INSTALLER_TEST: result uploaded"
else
    echo "FINDER_INSTALLER_TEST: result upload failed"
fi
echo "FINDER_INSTALLER_TEST: exit_code=$CODE marker_present=$MARKER_PRESENT"
'@

function Write-HttpHostFiles {
    param([string]$HttpRoot, [string]$HostIp, [int]$Port, [object[]]$Vms)
    $base = "http://${HostIp}:${Port}"
    foreach ($name in @('install.ps1', 'install.cmd', 'install.bat', 'install.sh', 'install.mac')) {
        $src = Join-Path $PSScriptRoot $name
        if (-not (Test-Path -LiteralPath $src -PathType Leaf)) {
            if ($name -in @('install.ps1', 'install.sh')) { throw ("Missing installer file: {0}" -f $src) }
            continue
        }
        Copy-Item -LiteralPath $src -Destination (Join-Path $HttpRoot $name) -Force
    }
    foreach ($vm in $Vms) {
        if ($vm.GuestOs -eq 'windows') {
            $bootPs = $script:BootPsTemplate.Replace('@@BASE@@', $base).Replace('@@VM@@', $vm.Name)
            Write-Utf8NoBom -Path (Join-Path $HttpRoot ("boot-{0}.ps1" -f $vm.Name)) -Text $bootPs
        } else {
            $bootSh = $script:BootShTemplate.Replace('@@BASE@@', $base).Replace('@@VM@@', $vm.Name).Replace('@@GUEST_OS@@', $vm.GuestOs).Replace('@@TARGET@@', $vm.Target)
            Write-Utf8NoBom -Path (Join-Path $HttpRoot ("boot-{0}.sh" -f $vm.Name)) -Text $bootSh
        }
    }
}

function Wait-HttpHealthy {
    param([string]$Url, [int]$TimeoutSec = 10)
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-Date) -lt $deadline) {
        try { return Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2 } catch { Start-Sleep -Milliseconds 300 }
    }
    return $null
}

function Start-EndpointServer {
    param([string]$BindIp, [string]$Subnet, [int]$Port, [string]$HttpRoot, [string]$LogRoot, [string]$PythonExe, [switch]$NoFirewall)
    $existing = @(Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue)
    if ($existing.Count -gt 0) { throw ("Port {0} is already in use. Stop the other server or pass a different -Port." -f $Port) }
    $serverPy = Join-Path $LogRoot 'finder-installer-test-server.py'
    Write-Utf8NoBom -Path $serverPy -Text $script:ServerPython
    if (-not $NoFirewall) {
        Remove-NetFirewallRule -DisplayName $script:FirewallRule -ErrorAction SilentlyContinue
        New-NetFirewallRule -DisplayName $script:FirewallRule -Direction Inbound -Protocol TCP -LocalPort $Port -LocalAddress $BindIp -RemoteAddress $Subnet -Action Allow | Out-Null
    }
    $outLog = Join-Path $LogRoot 'http-server.out.log'
    $errLog = Join-Path $LogRoot 'http-server.err.log'
    $proc = $null
    try {
        $proc = Start-Process -FilePath $PythonExe -ArgumentList @('-u', $serverPy, '--bind', $BindIp, '--port', [string]$Port, '--root', $HttpRoot) -PassThru -WindowStyle Hidden -RedirectStandardOutput $outLog -RedirectStandardError $errLog
        $health = Wait-HttpHealthy -Url ("http://${BindIp}:${Port}/health") -TimeoutSec 12
        if ($null -eq $health) { throw ("HTTP endpoint server did not become healthy on http://{0}:{1}/health. See {2}" -f $BindIp, $Port, $errLog) }
        return $proc
    } catch {
        if ($proc) { try { if (-not $proc.HasExited) { Stop-Process -Id $proc.Id -Force } } catch { } }
        if (-not $NoFirewall) { try { Remove-NetFirewallRule -DisplayName $script:FirewallRule -ErrorAction SilentlyContinue } catch { } }
        throw
    }
}

function Stop-EndpointServer {
    param($Proc, [switch]$NoFirewall)
    if ($Proc) {
        try { if (-not $Proc.HasExited) { Stop-Process -Id $Proc.Id -Force -ErrorAction SilentlyContinue } } catch { }
        try { $Proc.WaitForExit(3000) | Out-Null } catch { }
    }
    if (-not $NoFirewall) {
        try { Remove-NetFirewallRule -DisplayName $script:FirewallRule -ErrorAction SilentlyContinue } catch { }
    }
}

# ---------------------------------------------------------------------------
# Hyper-V snapshot / VM control
# ---------------------------------------------------------------------------
function Get-HyperVSnapshot {
    param([string]$VmName, [string]$Name)
    return @(Get-VMCheckpoint -VMName $VmName -ErrorAction Stop | Where-Object { $_.Name -eq $Name })
}

function New-PreTestSnapshot {
    param([string]$VmName, [string]$Name)
    $vm = Get-VM -Name $VmName -ErrorAction Stop
    $state = [string]$vm.State
    if ($state -ne 'Off') {
        throw ("VM {0} is {1}; all VMs must be Off before the pre-test snapshot. Stop it cleanly first." -f $VmName, $state)
    }
    $existingAll = @(Get-VMCheckpoint -VMName $VmName -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    Write-Log ("{0}: existing checkpoints: {1}" -f $VmName, (($existingAll -join ', ')))
    $existing = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
    if ($existing.Count -gt 0) { throw ("Checkpoint '{0}' already exists on {1}; refusing to overwrite/delete it." -f $Name, $VmName) }
    Write-Log ("{0}: Checkpoint-VM -CheckpointName '{1}'" -f $VmName, $Name)
    Checkpoint-VM -Name $VmName -CheckpointName $Name | Out-Null
    $verified = @()
    for ($i = 0; $i -lt 30; $i++) {
        Start-Sleep -Seconds 1
        $verified = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
        if ($verified.Count -ge 1) { break }
    }
    if ($verified.Count -lt 1) { throw ("Checkpoint '{0}' was not found on {1} after creation." -f $Name, $VmName) }
    Write-Log ("{0}: snapshot verified: {1} (created {2})" -f $VmName, $Name, $verified[0].CreationTime) 'PASS'
}

function Restore-PreTestSnapshot {
    param([string]$VmName, [string]$Name, [switch]$DeleteAfterRestore)
    Write-Log ("{0}: stopping and restoring checkpoint '{1}'" -f $VmName, $Name)
    try { Stop-VM -Name $VmName -TurnOff -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
    Restore-VMCheckpoint -VMName $VmName -Name $Name -Confirm:$false | Out-Null
    $vm2 = $null; $snap = @()
    for ($i = 0; $i -lt 30; $i++) {
        Start-Sleep -Seconds 1
        $vm2 = Get-VM -Name $VmName
        $snap = @(Get-HyperVSnapshot -VmName $VmName -Name $Name)
        if ([string]$vm2.State -eq 'Off' -and $snap.Count -ge 1) { break }
    }
    if ([string]$vm2.State -ne 'Off') { throw ("VM {0} is {1} after Restore-VMCheckpoint (expected Off)." -f $VmName, $vm2.State) }
    if ($snap.Count -lt 1) { throw ("Snapshot '{0}' missing from {1} after restore." -f $Name, $VmName) }
    if ($DeleteAfterRestore) {
        Remove-VMCheckpoint -VMName $VmName -Name $Name -Confirm:$false | Out-Null
        for ($i = 0; $i -lt 30; $i++) {
            Start-Sleep -Seconds 1
            if (@(Get-HyperVSnapshot -VmName $VmName -Name $Name).Count -eq 0) { break }
        }
        if (@(Get-HyperVSnapshot -VmName $VmName -Name $Name).Count -ne 0) {
            throw ("Temporary snapshot '{0}' still present on {1} after delete." -f $Name, $VmName)
        }
        Write-Log ("{0}: restored and verified State=Off; temporary snapshot '{1}' removed." -f $VmName, $Name) 'PASS'
    } else {
        Write-Log ("{0}: restored and verified State=Off; snapshot '{1}' retained." -f $VmName, $Name) 'PASS'
    }
}

function Initialize-VmNetworkForTests {
    param([string]$VmName)
    $switch = 'Default Switch'
    $adapters = @(Get-VMNetworkAdapter -VMName $VmName -ErrorAction SilentlyContinue)
    if ($adapters.Count -eq 0) {
        Write-Log ("{0}: Add-VMNetworkAdapter -SwitchName '{1}'" -f $VmName, $switch)
        Add-VMNetworkAdapter -VMName $VmName -Name Ethernet -SwitchName $switch | Out-Null
    } elseif (-not (@($adapters | Where-Object { [string]$_.SwitchName -eq $switch }).Count -gt 0)) {
        Write-Log ("{0}: Connect-VMNetworkAdapter -SwitchName '{1}'" -f $VmName, $switch)
        Connect-VMNetworkAdapter -VMName $VmName -SwitchName $switch | Out-Null
    }
    Start-Sleep -Milliseconds 500
    foreach ($a in @(Get-VMNetworkAdapter -VMName $VmName -ErrorAction SilentlyContinue)) {
        Write-Log ("{0}: NIC {1}: switch='{2}' status='{3}'" -f $VmName, $a.Name, $a.SwitchName, $a.Status)
    }
}

function Start-VmAndWait {
    param([string]$VmName, [int]$TimeoutSec = 90)
    $vm = Get-VM -Name $VmName -ErrorAction Stop
    if ([string]$vm.State -eq 'Paused') { Resume-VM -Name $VmName | Out-Null }
    elseif ([string]$vm.State -ne 'Running') { Start-VM -Name $VmName | Out-Null }
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    while ((Get-VM -Name $VmName).State -ne 'Running' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
    $stateNow = [string](Get-VM -Name $VmName).State
    if ($stateNow -ne 'Running') { throw ("{0} did not reach Running state (state={1})." -f $VmName, $stateNow) }
    Write-Log ("{0}: VM running." -f $VmName)
}

# ---------------------------------------------------------------------------
# VMConnect window and synthetic input (same process as grade-vm-testing)
# ---------------------------------------------------------------------------
function Initialize-ConsoleInput {
    if ($script:ConsoleInputInitialized) { return }
    Add-Type -AssemblyName System.Drawing
    if (-not ('FinderInstallerTest32' -as [type])) {
        Add-Type @"
using System;
using System.Runtime.InteropServices;
public class FinderInstallerTest32 {
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern bool SetCursorPos(int X, int Y);
    [DllImport("user32.dll")] public static extern void mouse_event(uint dwFlags, uint dx, uint dy, uint dwData, UIntPtr dwExtraInfo);
    [DllImport("user32.dll")] public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);
    [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern short VkKeyScan(char ch);
}
"@
    }
    $script:ConsoleInputInitialized = $true
}

function Get-ConsoleWindow {
    param([string]$VmName)
    $all = @(Get-Process vmconnect -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 })
    if ($all.Count -eq 0) { return $null }
    $match = @($all | Where-Object { $_.MainWindowTitle -like "*$VmName*" })
    if ($match.Count -gt 0) { return $match[0] }
    return $all[0]
}

function Get-ConsoleRect {
    param($Proc)
    $r = New-Object FinderInstallerTest32+RECT
    [void][FinderInstallerTest32]::GetWindowRect($Proc.MainWindowHandle, [ref]$r)
    return $r
}

function Focus-Console {
    param($Proc)
    [void][FinderInstallerTest32]::ShowWindow($Proc.MainWindowHandle, 9)
    [void][FinderInstallerTest32]::BringWindowToTop($Proc.MainWindowHandle)
    [FinderInstallerTest32]::keybd_event(0x12, 0, 0, [UIntPtr]::Zero); [FinderInstallerTest32]::keybd_event(0x12, 0, 2, [UIntPtr]::Zero)
    [void][FinderInstallerTest32]::SetForegroundWindow($Proc.MainWindowHandle)
    Start-Sleep -Milliseconds 350
}

function Click-ConsoleRel {
    param($Proc, [int]$X, [int]$Y)
    $r = Get-ConsoleRect $Proc
    [void][FinderInstallerTest32]::SetCursorPos($r.Left + $X, $r.Top + $Y)
    Start-Sleep -Milliseconds 150
    [FinderInstallerTest32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 40
    [FinderInstallerTest32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
}

function Send-VmKey {
    param([byte]$VK)
    [FinderInstallerTest32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
    [FinderInstallerTest32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds ([Math]::Max(10, $TypeDelayMs))
}

function Send-VmChord {
    param([string[]]$Mods, [byte]$VK)
    $codes = @()
    foreach ($m in $Mods) {
        switch ($m.ToLowerInvariant()) {
            'ctrl' { $codes += 0xA2 }
            'alt' { $codes += 0xA4 }
            'shift' { $codes += 0xA0 }
            'win' { $codes += 0x5B }
        }
    }
    foreach ($c in $codes) { [FinderInstallerTest32]::keybd_event([byte]$c, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
    [FinderInstallerTest32]::keybd_event($VK, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 40
    [FinderInstallerTest32]::keybd_event($VK, 0, 2, [UIntPtr]::Zero)
    [array]::Reverse($codes)
    foreach ($c in $codes) { [FinderInstallerTest32]::keybd_event([byte]$c, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds 30 }
}

function Type-VmText {
    param([string]$Text)
    foreach ($ch in $Text.ToCharArray()) {
        $v = [FinderInstallerTest32]::VkKeyScan($ch)
        if ($v -eq -1) { continue }
        $vk = [byte]($v -band 0xFF); $mods = ($v -shr 8) -band 0xFF; $shift = ($mods -band 1) -ne 0
        if ($shift) { [FinderInstallerTest32]::keybd_event(0xA0, 0, 0, [UIntPtr]::Zero) }
        [FinderInstallerTest32]::keybd_event($vk, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        [FinderInstallerTest32]::keybd_event($vk, 0, 2, [UIntPtr]::Zero); Start-Sleep -Milliseconds $TypeDelayMs
        if ($shift) { [FinderInstallerTest32]::keybd_event(0xA0, 0, 2, [UIntPtr]::Zero) }
        Start-Sleep -Milliseconds $TypeDelayMs
    }
}

function Save-ConsoleScreenshot {
    param([string]$VmName, [string]$NamePrefix)
    try {
        $vc = Get-ConsoleWindow -VmName $VmName
        if (-not $vc) { return $null }
        $path = Join-Path $script:ScreenshotDir $NamePrefix
        $r = Get-ConsoleRect $vc
        $w = $r.Right - $r.Left; $h = $r.Bottom - $r.Top
        if ($w -le 0 -or $h -le 0) { return $null }
        $bmp = New-Object System.Drawing.Bitmap $w, $h
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.CopyFromScreen($r.Left, $r.Top, 0, 0, (New-Object System.Drawing.Size $w, $h))
        $g.Dispose(); $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
        return $path
    } catch {
        Write-Log ("{0}: screenshot failed: {1}" -f $VmName, $_.Exception.Message) 'WARN'
        return $null
    }
}

function Open-VmConsoleWindow {
    param([string]$VmName)
    $before = @(Get-Process vmconnect -ErrorAction SilentlyContinue | ForEach-Object { $_.Id })
    $vmconnect = Join-Path $env:SystemRoot 'System32\vmconnect.exe'
    if (-not (Test-Path -LiteralPath $vmconnect -PathType Leaf)) {
        Write-Log ("VMConnect not found at {0}; connect manually." -f $vmconnect) 'WARN'
        return
    }
    $opened = @()
    try {
        $taskName = "Finder-Installer-Test-VMConnect-$VmName"
        $action = New-ScheduledTaskAction -Execute $vmconnect -Argument ("localhost {0}" -f $VmName)
        $principal = New-ScheduledTaskPrincipal -UserId ("{0}\{1}" -f $env:USERDOMAIN, $env:USERNAME) -LogonType Interactive -RunLevel Highest
        $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
        Register-ScheduledTask -TaskName $taskName -Action $action -Principal $principal -Settings $settings -Force | Out-Null
        Start-ScheduledTask -TaskName $taskName
        Start-Sleep -Seconds 3
        Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue
        $after = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
        $opened = @($after | Where-Object { $_.Id -notin $before } | ForEach-Object { $_.Id })
        if ($opened.Count -eq 0) {
            $allNow = @($after | Where-Object { $_.MainWindowTitle -like "*$VmName*" })
            $opened = @($allNow | ForEach-Object { $_.Id })
        }
        Write-Log ("{0}: opened VMConnect window (new PIDs: {1})" -f $VmName, (($opened -join ', ')))
    } catch {
        Write-Log ("{0}: scheduled-task VMConnect failed ({1}); trying Start-Process." -f $VmName, $_.Exception.Message) 'WARN'
        try {
            $p = Start-Process -FilePath $vmconnect -ArgumentList @('localhost', $VmName) -PassThru
            Start-Sleep -Seconds 2
            if ($p) { $opened = @($p.Id) }
        } catch {
            Write-Log ("{0}: could not open VMConnect automatically: {1}" -f $VmName, $_.Exception.Message) 'WARN'
        }
    }
    $script:OpenedVmConnectIds = @($opened)
}

function Close-OpenedVmConsoles {
    foreach ($id in @($script:OpenedVmConnectIds)) {
        try {
            $p = Get-Process -Id $id -ErrorAction SilentlyContinue
            if ($p) { Stop-Process -Id $id -Force -ErrorAction SilentlyContinue }
        } catch { }
    }
    $script:OpenedVmConnectIds = @()
}

function Wait-ForVmLogin {
    param([string]$VmName, [string]$SnapshotName)
    if ($SkipLoginPrompt) {
        Write-Log ("{0}: login prompt skipped (-SkipLoginPrompt)." -f $VmName)
        return 'continue'
    }
    Write-Host ''
    Write-Host '================ VM LOGIN PAUSE ================' -ForegroundColor Cyan
    Write-Host ('VM: {0}' -f $VmName)
    Write-Host ('Snapshot: {0}' -f $SnapshotName)
    Write-Host '1. Use the VMConnect window to log into the guest.'
    Write-Host '2. Confirm the guest desktop is ready and its Default Switch network is up.'
    Write-Host '3. Return here and press Enter to load and run the Finder installer in the VM.'
    while ($true) {
        $answer = Read-Host ("Press Enter to run the installer on {0}, type 'skip' to skip this VM, or 'abort' to stop" -f $VmName)
        if ($null -eq $answer) { $answer = '' }
        $t = $answer.Trim().ToLowerInvariant()
        if ($t -eq '' -or $t -eq 'continue' -or $t -eq 'c') { return 'continue' }
        if ($t -eq 'skip' -or $t -eq 's') { return 'skip' }
        if ($t -eq 'abort' -or $t -eq 'a' -or $t -eq 'q' -or $t -eq 'quit') { return 'abort' }
        Write-Host "Press Enter to continue, type 'skip' for this VM, or 'abort' to stop."
    }
}

function Get-BootstrapCommand {
    param([string]$VmName, [string]$HostIp, [int]$PortNo)
    if ($VmName -eq 'Win11') { return "iex (iwr http://${HostIp}:${PortNo}/boot-${VmName}.ps1 -UseBasicParsing).Content" }
    if ($VmName -eq 'Linux') { return "(wget -qO /tmp/f.sh http://${HostIp}:${PortNo}/boot-${VmName}.sh || curl -fsS http://${HostIp}:${PortNo}/boot-${VmName}.sh -o /tmp/f.sh) && sh /tmp/f.sh" }
    return "(fetch -q -o /tmp/f.sh http://${HostIp}:${PortNo}/boot-${VmName}.sh || curl -fsS http://${HostIp}:${PortNo}/boot-${VmName}.sh -o /tmp/f.sh) && sh /tmp/f.sh"
}

function Invoke-ConsoleBootstrap {
    param([string]$VmName, [string]$GuestOs, [string]$BootstrapText)
    Initialize-ConsoleInput
    $vc = Get-ConsoleWindow -VmName $VmName
    if (-not $vc) { throw ("No VMConnect window found for {0}." -f $VmName) }
    $before = Save-ConsoleScreenshot -VmName $VmName -NamePrefix ("{0}-00-logged-in.png" -f $VmName)
    Focus-Console $vc
    if ($GuestOs -eq 'windows') {
        Click-ConsoleRel -Proc $vc -X 600 -Y 170
        Send-VmKey -VK 0x5B
        Start-Sleep -Milliseconds 900
        Type-VmText 'powershell'
        Start-Sleep -Milliseconds 1500
        Send-VmKey -VK 0x0D
        Start-Sleep -Seconds 5
    } else {
        Click-ConsoleRel -Proc $vc -X 500 -Y 500
        Send-VmChord -Mods @('ctrl', 'alt') -VK 0x54
        Start-Sleep -Seconds 3
        Click-ConsoleRel -Proc $vc -X 500 -Y 400
    }
    Focus-Console $vc
    Click-ConsoleRel -Proc $vc -X 500 -Y 400
    $ready = Save-ConsoleScreenshot -VmName $VmName -NamePrefix ("{0}-01-terminal-ready.png" -f $VmName)
    Write-Log ("{0}: typing bootstrap command: {1}" -f $VmName, $BootstrapText)
    Type-VmText $BootstrapText
    Start-Sleep -Milliseconds 400
    Send-VmKey -VK 0x0D
    Start-Sleep -Seconds 2
    $started = Save-ConsoleScreenshot -VmName $VmName -NamePrefix ("{0}-02-installer-started.png" -f $VmName)
    return [pscustomobject]@{ Before = $before; TerminalReady = $ready; Started = $started }
}

function Read-InstallerReport {
    param([string]$Path)
    $data = [ordered]@{}
    foreach ($line in @(Get-Content -LiteralPath $Path -Encoding UTF8 -ErrorAction Stop)) {
        if ($line -match '^([A-Za-z0-9_]+)=(.*)$') {
            $data[$Matches[1]] = $Matches[2]
        }
    }
    return $data
}

function ConvertTo-NullableInt {
    param($Value)
    if ($null -eq $Value -or [string]::IsNullOrWhiteSpace([string]$Value)) { return $null }
    try { return [int]([string]$Value).Trim() } catch { return $null }
}

function Wait-ForInstallerResult {
    param([string]$VmName, [int]$TimeoutSec)
    $incomingFile = Join-Path $script:IncomingDir ($VmName + '.txt')
    $deadline = (Get-Date).AddSeconds($TimeoutSec)
    $nextNotice = (Get-Date).AddSeconds(15)
    while ((Get-Date) -lt $deadline) {
        if (Test-Path -LiteralPath $incomingFile -PathType Leaf) {
            Start-Sleep -Milliseconds 300
            try {
                $report = Read-InstallerReport -Path $incomingFile
                if ($report.Count -gt 0) { return $report }
            } catch {
                Start-Sleep -Milliseconds 500
            }
        }
        if ((Get-Date) -ge $nextNotice) {
            $remaining = [int](( $deadline - (Get-Date) ).TotalSeconds)
            Write-Log ("{0}: waiting for installer outcome ({1}s remaining)..." -f $VmName, [Math]::Max(0, $remaining))
            $nextNotice = (Get-Date).AddSeconds(15)
        }
        Start-Sleep -Milliseconds 500
    }
    return $null
}

# ---------------------------------------------------------------------------
# SelfTest / DryRun
# ---------------------------------------------------------------------------
function Assert-InstallerFilesPresent {
    $required = @('install.ps1', 'install.cmd', 'install.bat', 'install.sh', 'install.mac')
    foreach ($name in $required) {
        $path = Join-Path $PSScriptRoot $name
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw ("Missing installer file next to installer-test.ps1: {0}" -f $path) }
    }
}

function Invoke-DryRun {
    $vms = @(Get-SelectedVms -Names $VMNames)
    Assert-InstallerFilesPresent
    $pythonExe = Find-HostPython
    if (-not $pythonExe) { throw 'Host Python was not found (needed for the local HTTP result server).' }
    $snap = if ($SnapshotName) { $SnapshotName } else { '{0}-{1}' -f $SnapshotPrefix, (Get-Date -Format 'yyyyMMdd-HHmmss') }
    Write-Host ''
    Write-Host '=== installer-test DryRun ===' -ForegroundColor Cyan
    Write-Host ("Installer files : OK ({0})" -f $PSScriptRoot)
    Write-Host ("Host Python     : {0}" -f $pythonExe)
    Write-Host ("Snapshot name   : {0}" -f $snap)
    Write-Host ("Result root     : {0}" -f $(if ($WorkRoot) { $WorkRoot } else { Join-Path $PSScriptRoot 'installer-test-results' }))
    Write-Host ("HTTP port       : {0}" -f $Port)
    Write-Host ''
    Write-Host 'Planned VM run:'
    foreach ($vm in $vms) {
        Write-Host ("  {0,-8} {1,-8} installer={2} target={3}" -f $vm.Name, $vm.GuestOs, $vm.Installer, $vm.Target)
    }
    Write-Host ''
    Write-Host 'No VM, snapshot, network, firewall, or result files were changed by DryRun.' -ForegroundColor Green
}

function Invoke-SelfTest {
    Assert-InstallerFilesPresent
    $pythonExe = Find-HostPython
    if (-not $pythonExe) { throw 'Host Python was not found (needed for SelfTest).' }
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('finder-installer-test-selftest-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tmp -Force | Out-Null
    $httpRoot = Join-Path $tmp 'http'
    $incoming = Join-Path $httpRoot 'incoming'
    New-Item -ItemType Directory -Path $incoming -Force | Out-Null
    $proc = $null
    try {
        $vms = @(Get-SelectedVms -Names $VMNames)
        $freePort = Get-FreeTcpPort
        Write-HttpHostFiles -HttpRoot $httpRoot -HostIp '127.0.0.1' -Port $freePort -Vms $vms
        $srv = Start-EndpointServer -BindIp '127.0.0.1' -Subnet '127.0.0.1/32' -Port $freePort -HttpRoot $httpRoot -LogRoot $tmp -PythonExe $pythonExe -NoFirewall
        $proc = $srv
        $h = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/health" -f $freePort) -TimeoutSec 5
        if ($h.Content.Trim() -ne 'ok') { throw 'health endpoint did not return ok' }
        $ps1 = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/install.ps1" -f $freePort) -TimeoutSec 5
        $localPs1 = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'install.ps1'), [Text.Encoding]::UTF8)
        if ($ps1.Content.Length -lt 100 -or $localPs1.Length -lt 100) { throw 'install.ps1 was not served correctly' }
        foreach ($vm in $vms) {
            $bootName = if ($vm.GuestOs -eq 'windows') { "boot-{0}.ps1" -f $vm.Name } else { "boot-{0}.sh" -f $vm.Name }
            $bootResp = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/{1}" -f $freePort, $bootName) -TimeoutSec 5
            if ($bootResp.Content -notmatch 'FINDER_INSTALLER_TEST') { throw ("{0} missing expected marker" -f $bootName) }
            if ($bootResp.Content -match '@@') { throw ("{0} still has unresolved placeholders" -f $bootName) }
            if ($bootResp.Content -match 'http://http') { throw ("{0} has a doubled URL scheme" -f $bootName) }
            if ($bootResp.Content -notmatch ("http://127\.0\.0\.1:{0}" -f $freePort)) { throw ("{0} missing the expected HTTP base URL" -f $bootName) }
            if ($vm.GuestOs -eq 'windows') {
                if ($bootResp.Content -notmatch 'powershell\.exe.*-Yes') { throw ("{0} missing installer -Yes argument" -f $bootName) }
            } else {
                if ($bootResp.Content -notmatch '--yes') { throw ("{0} missing installer --yes argument" -f $bootName) }
                if ($bootResp.Content -notmatch ("GUEST_OS='{0}'" -f $vm.GuestOs)) { throw ("{0} missing guest_os marker" -f $bootName) }
            }
        }

        $sample = "vm=Win11`nguest_os=windows`ninstaller=install.ps1`ntarget=C:\Temp\Finder`nexit_code=0`nmarker_present=1`nmarker_product=Finder`npython_version=3.12.4`nfossil_version=2.28`nfile_count=4`nstarted_at=2026-01-01T00:00:00Z`nfinished_at=2026-01-01T00:00:05Z`n"
        Invoke-WebRequest -UseBasicParsing -Method Post -Uri ("http://127.0.0.1:{0}/result/Win11" -f $freePort) -ContentType 'text/plain' -Body $sample -TimeoutSec 5 | Out-Null
        $reportPost = Read-InstallerReport -Path (Join-Path $incoming 'Win11.txt')
        if ($reportPost['exit_code'] -ne '0' -or $reportPost['marker_present'] -ne '1' -or $reportPost['marker_product'] -ne 'Finder') { throw 'POST report parser mismatch' }
        $sample2 = $sample.Replace('vm=Win11', 'vm=Linux')
        $b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($sample2)).TrimEnd('=').Replace('+','-').Replace('/','_')
        Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/result/Linux?data={1}" -f $freePort, $b64) -TimeoutSec 5 | Out-Null
        $reportGet = Read-InstallerReport -Path (Join-Path $incoming 'Linux.txt')
        if ($reportGet['vm'] -ne 'Linux' -or $reportGet['marker_product'] -ne 'Finder') { throw 'GET report parser mismatch' }
        Write-Host ''
        Write-Host 'SelfTest PASS: server, file serving, POST/GET result upload, bootstrap scripts, and report parser are working.' -ForegroundColor Green
    } finally {
        if ($proc) { Stop-EndpointServer -Proc $proc -NoFirewall }
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
    }
}

# ---------------------------------------------------------------------------
# Real Hyper-V run
# ---------------------------------------------------------------------------
function Invoke-RealRun {
    Assert-Administrator
    Import-Module Hyper-V -ErrorAction Stop
    Assert-InstallerFilesPresent
    $pythonExe = Find-HostPython
    if (-not $pythonExe) { throw 'Host Python was not found (needed for the local HTTP result server).' }
    $vms = @(Get-SelectedVms -Names $VMNames)

    $runStamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $snapName = if ($SnapshotName) { $SnapshotName } else { '{0}-{1}' -f $SnapshotPrefix, $runStamp }
    $root = if ($WorkRoot) { $WorkRoot } else { Join-Path $PSScriptRoot 'installer-test-results' }
    $script:RunDir = Join-Path $root $runStamp
    $script:HttpRoot = Join-Path $script:RunDir 'http'
    $script:IncomingDir = Join-Path $script:HttpRoot 'incoming'
    $script:OutcomesDir = Join-Path $script:RunDir 'outcomes'
    $script:ScreenshotDir = Join-Path $script:RunDir 'screenshots'
    $logDir = Join-Path $script:RunDir 'logs'
    New-Item -ItemType Directory -Path $script:HttpRoot, $script:IncomingDir, $script:OutcomesDir, $script:ScreenshotDir, $logDir -Force | Out-Null
    $script:LogPath = Join-Path $logDir 'installer-test.log'

    Write-Log '=== Finder installer-test ===' 'INFO'
    Write-Log ("Mode=Run VMs={0} snapshot={1} port={2}" -f (($vms | ForEach-Object { $_.Name }) -join ', '), $snapName, $Port)
    Write-Log ("Results folder: {0}" -f $script:RunDir)

    foreach ($vm in $vms) {
        $hv = Get-VM -Name $vm.Name -ErrorAction Stop
        if ([string]$hv.State -ne 'Off') { throw ("VM {0} is {1}; stop it before running installer-test." -f $vm.Name, $hv.State) }
    }

    $network = Get-DefaultSwitchNetwork
    Write-Log ("Host Default Switch IP {0} (subnet {1})" -f $network.Ip, $network.Subnet)
    Write-HttpHostFiles -HttpRoot $script:HttpRoot -HostIp $network.Ip -Port $Port -Vms $vms

    $serverProc = $null
    $outcomes = New-Object System.Collections.Generic.List[object]
    $abortRun = $false
    try {
        $serverProc = Start-EndpointServer -BindIp $network.Ip -Subnet $network.Subnet -Port $Port -HttpRoot $script:HttpRoot -LogRoot $logDir -PythonExe $pythonExe
        Write-Log ("HTTP endpoint: http://{0}:{1}/ (PID={2}); firewall rule {3} scoped to {4}" -f $network.Ip, $Port, $serverProc.Id, $script:FirewallRule, $network.Subnet)

        foreach ($vm in $vms) {
            $vmResult = [ordered]@{
                test = 'installer-test'; vm = $vm.Name; guest_os = $vm.GuestOs
                installer = $vm.Installer; target = $vm.Target
                status = 'error'; exit_code = $null; marker_present = $null; marker_product = ''
                python_version = ''; fossil_version = ''; file_count = ''
                snapshot = $snapName; snapshot_created = $false; restore = 'not_needed'
                started_at = ''; finished_at = ''; duration_seconds = $null
                screenshot_before = ''; screenshot_terminal = ''; screenshot_started = ''; screenshot_after = ''
                outcome_json = (Join-Path $script:OutcomesDir ($vm.Name + '.json'))
                notes = ''
            }
            if ($abortRun) {
                $vmResult.status = 'not_run'
                $vmResult.notes = 'Not run because the owner aborted an earlier VM.'
                $script:OutcomesDir | Out-Null
                Write-Utf8NoBom -Path $vmResult.outcome_json -Text (($vmResult | ConvertTo-Json -Depth 8) + "`n")
                $outcomes.Add([pscustomobject]$vmResult) | Out-Null
                continue
            }

            $snapshotCreated = $false
            $vmStart = Get-Date
            $incomingFile = Join-Path $script:IncomingDir ($vm.Name + '.txt')
            if (Test-Path -LiteralPath $incomingFile) { Remove-Item -LiteralPath $incomingFile -Force -ErrorAction SilentlyContinue }
            Write-Log ("========== {0} ({1}) ==========" -f $vm.Name, $vm.GuestOs)
            try {
                New-PreTestSnapshot -VmName $vm.Name -Name $snapName
                $snapshotCreated = $true
                $vmResult.snapshot_created = $true
                $vmResult.started_at = $vmStart.ToString('o')

                Initialize-VmNetworkForTests -VmName $vm.Name
                Start-VmAndWait -VmName $vm.Name -TimeoutSec 90
                Open-VmConsoleWindow -VmName $vm.Name
                Start-Sleep -Seconds 2

                $loginDecision = Wait-ForVmLogin -VmName $vm.Name -SnapshotName $snapName
                if ($loginDecision -eq 'abort') {
                    $vmResult.status = 'aborted'
                    $vmResult.notes = 'Owner aborted at the VM login prompt.'
                    $abortRun = $true
                    Write-Log ("{0}: aborted by owner." -f $vm.Name) 'WARN'
                } elseif ($loginDecision -eq 'skip') {
                    $vmResult.status = 'skipped'
                    $vmResult.notes = 'Owner skipped this VM at the login prompt.'
                    Write-Log ("{0}: skipped by owner." -f $vm.Name) 'WARN'
                } else {
                    $bootstrap = Get-BootstrapCommand -VmName $vm.Name -HostIp $network.Ip -PortNo $Port
                    $shots = Invoke-ConsoleBootstrap -VmName $vm.Name -GuestOs $vm.GuestOs -BootstrapText $bootstrap
                    $vmResult.screenshot_before = if ($shots.Before) { $shots.Before } else { '' }
                    $vmResult.screenshot_terminal = if ($shots.TerminalReady) { $shots.TerminalReady } else { '' }
                    $vmResult.screenshot_started = if ($shots.Started) { $shots.Started } else { '' }

                    $report = Wait-ForInstallerResult -VmName $vm.Name -TimeoutSec $ResultTimeoutSec
                    if ($null -eq $report) {
                        $vmResult.status = 'timeout'
                        $vmResult.notes = ("No installer outcome received from the guest within {0}s." -f $ResultTimeoutSec)
                        Write-Log ("{0}: TIMEOUT waiting for installer outcome." -f $vm.Name) 'ERROR'
                    } else {
                        $exitCode = ConvertTo-NullableInt $report['exit_code']
                        $markerPresent = if ($report.Contains('marker_present') -and $report['marker_present'] -eq '1') { $true } else { $false }
                        $vmResult.exit_code = $exitCode
                        $vmResult.marker_present = $markerPresent
                        if ($report.Contains('marker_product')) { $vmResult.marker_product = [string]$report['marker_product'] }
                        if ($report.Contains('python_version')) { $vmResult.python_version = [string]$report['python_version'] }
                        if ($report.Contains('fossil_version')) { $vmResult.fossil_version = [string]$report['fossil_version'] }
                        if ($report.Contains('file_count')) { $vmResult.file_count = [string]$report['file_count'] }
                        if ($exitCode -eq 0 -and $markerPresent -and $vmResult.marker_product -eq 'Finder') {
                            $vmResult.status = 'pass'
                            $vmResult.notes = 'Installer exited 0 and install.json reports product Finder.'
                            Write-Log ("{0}: installer test PASS (exit=0, marker=Finder, python={1}, fossil={2})" -f $vm.Name, $vmResult.python_version, $vmResult.fossil_version) 'PASS'
                        } else {
                            $vmResult.status = 'fail'
                            $vmResult.notes = 'Installer outcome did not satisfy pass (exit_code=0, marker_present=1, marker_product=Finder).'
                            Write-Log ("{0}: installer test FAIL (exit={1}, marker_present={2}, marker_product={3})" -f $vm.Name, $exitCode, $markerPresent, $vmResult.marker_product) 'ERROR'
                        }
                    }
                    $afterShot = Save-ConsoleScreenshot -VmName $vm.Name -NamePrefix ("{0}-03-result.png" -f $vm.Name)
                    $vmResult.screenshot_after = if ($afterShot) { $afterShot } else { '' }
                }
            } catch {
                if ($vmResult.status -eq 'error') { $vmResult.notes = $_.Exception.Message }
                Write-Log ("{0}: ERROR: {1}" -f $vm.Name, $_.Exception.Message) 'ERROR'
            } finally {
                $vmResult.finished_at = (Get-Date).ToString('o')
                $vmResult.duration_seconds = [math]::Round(((Get-Date) - $vmStart).TotalSeconds, 1)
                if ($snapshotCreated) {
                    try {
                        Restore-PreTestSnapshot -VmName $vm.Name -Name $snapName -DeleteAfterRestore:$DeleteSnapshotAfterRestore
                        $vmResult.restore = 'ok'
                    } catch {
                        $vmResult.restore = 'failed'
                        $message = ("Restore failed: {0}" -f $_.Exception.Message)
                        if ($vmResult.notes) { $vmResult.notes = $vmResult.notes + ' ' + $message } else { $vmResult.notes = $message }
                        Write-Log ("{0}: {1}" -f $vm.Name, $message) 'ERROR'
                    }
                }
                Close-OpenedVmConsoles
            }

            Write-Utf8NoBom -Path $vmResult.outcome_json -Text (($vmResult | ConvertTo-Json -Depth 8) + "`n")
            $outcomes.Add([pscustomobject]$vmResult) | Out-Null
            Write-Log ("{0}: recorded outcome {1} (restore={2}) -> {3}" -f $vm.Name, $vmResult.status, $vmResult.restore, $vmResult.outcome_json)
        }
    } finally {
        if ($serverProc) { Stop-EndpointServer -Proc $serverProc }
        Close-OpenedVmConsoles
    }

    $summaryRows = @($outcomes | ForEach-Object {
        [pscustomobject]@{
            test = 'installer-test'; vm = $_.vm; guest_os = $_.guest_os
            status = $_.status; exit_code = $_.exit_code; marker_present = $_.marker_present
            marker_product = $_.marker_product; python_version = $_.python_version; fossil_version = $_.fossil_version
            file_count = $_.file_count; restore = $_.restore; snapshot = $_.snapshot
            started_at = $_.started_at; finished_at = $_.finished_at; duration_seconds = $_.duration_seconds
            outcome_json = $_.outcome_json; screenshot_after = $_.screenshot_after
        }
    })
    $csvPath = Join-Path $script:RunDir 'summary.csv'
    $jsonPath = Join-Path $script:RunDir 'summary.json'
    if ($summaryRows.Count -gt 0) {
        $summaryRows | Export-Csv -LiteralPath $csvPath -NoTypeInformation -Encoding UTF8
    }
    $summaryDoc = [ordered]@{
        test = 'installer-test'; mode = 'Run'; run_at = (Get-Date).ToString('o')
        snapshot = $snapName; snapshot_deleted_after_restore = [bool]$DeleteSnapshotAfterRestore
        host_ip = $network.Ip; host_subnet = $network.Subnet; port = $Port
        results_folder = $script:RunDir; outcomes = $summaryRows
    }
    Write-Utf8NoBom -Path $jsonPath -Text (($summaryDoc | ConvertTo-Json -Depth 10) + "`n")

    Write-Host ''
    Write-Host '================ installer-test summary ================' -ForegroundColor Cyan
    if ($summaryRows.Count -gt 0) {
        $summaryRows | Select-Object vm, status, exit_code, marker_present, restore, python_version, fossil_version | Format-Table -AutoSize | Out-String | Write-Host
    }
    Write-Host ("Outcome folder : {0}" -f $script:RunDir)
    Write-Host ("Summary        : {0}" -f $jsonPath)
    $failed = @($summaryRows | Where-Object { $_.status -ne 'pass' -or $_.restore -ne 'ok' })
    if ($failed.Count -eq 0 -and $summaryRows.Count -eq $vms.Count) {
        Write-Host 'All selected VM installer tests passed and all VMs were restored.' -ForegroundColor Green
        return 0
    }
    Write-Host ("Incomplete/failed VMs: {0}" -f (($failed | ForEach-Object { "{0}={1}/restore={2}" -f $_.vm, $_.status, $_.restore }) -join ', ')) -ForegroundColor Yellow
    return 1
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
$rc = 0
try {
    switch ($Mode) {
        'DryRun' { Invoke-DryRun }
        'SelfTest' { Invoke-SelfTest }
        'Run' { $rc = Invoke-RealRun }
    }
} catch {
    Write-Host ("ERROR: {0}" -f $_.Exception.Message) -ForegroundColor Red
    if ($script:LogPath) { Write-Log ("FATAL: {0}" -f $_.Exception.Message) 'ERROR' }
    $rc = 1
}
exit $rc
