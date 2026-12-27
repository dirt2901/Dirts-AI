#Requires -Version 5.1
$ErrorActionPreference = 'Continue'
$PlansRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$HttpRoot = Join-Path $PlansRoot 'http-server'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$logDir = Join-Path $PlansRoot 'debug-runs'
if (-not (Test-Path -LiteralPath $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
$log = Join-Path $logDir ("cleanup-step6-$stamp.log")
"cleanup-step6 $stamp" | Out-File -LiteralPath $log -Encoding UTF8
function Say {
    param([string]$Message)
    Write-Host $Message
    $Message | Out-File -LiteralPath $log -Append -Encoding UTF8
}

$id = [Security.Principal.WindowsIdentity]::GetCurrent()
$pr = New-Object Security.Principal.WindowsPrincipal($id)
if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Say 'ERROR: cleanup-step6.ps1 must run elevated (Administrator).'
    exit 1
}

# Stop any still-running debug/test batch or PowerShell script processes.
Say '--- stopping leftover test-vm-grading script processes ---'
$scriptProcs = @(Get-CimInstance Win32_Process | Where-Object {
    ($_.Name -match '^powershell\.exe$' -and ($_.CommandLine -match 'test-vm-grading\.ps1' -or $_.CommandLine -match 'grade-vm-testing\.ps1')) -or
    ($_.Name -eq 'cmd.exe' -and ($_.CommandLine -match 'test-vm-grading\.bat' -or $_.CommandLine -match 'grade-vm-testing\.bat'))
})
if ($scriptProcs.Count -eq 0) { Say 'No leftover test-vm-grading script processes.' } else {
    foreach ($sp in $scriptProcs) {
        Say ("Stopping leftover script process PID {0} ({1})" -f $sp.ProcessId, $sp.Name)
        & taskkill.exe /PID $sp.ProcessId /T /F 2>$null | Out-Null
    }
}

# Stop any listener on port 8765 used by step-2/step-3/test-vm-grading.
Say '--- stopping step HTTP listeners ---'
$listeners = @(Get-NetTCPConnection -LocalPort 8765 -State Listen -ErrorAction SilentlyContinue)
if ($listeners.Count -eq 0) { Say 'No listener on port 8765.' }
foreach ($l in $listeners) {
    $p = Get-Process -Id $l.OwningProcess -ErrorAction SilentlyContinue
    if ($p) {
        Say ("Stopping PID {0} ({1}) listening on {2}" -f $p.Id, $p.ProcessName, $l.LocalAddress)
        try { Stop-Process -Id $p.Id -Force -ErrorAction Stop; Say '  stopped' } catch { Say ("  stop failed: " + $_.Exception.Message) }
    }
}

Say '--- closing VMConnect windows ---'
$vc = @(Get-Process vmconnect -ErrorAction SilentlyContinue)
if ($vc.Count -eq 0) { Say 'No VMConnect processes.' } else {
    foreach ($p in $vc) { try { Stop-Process -Id $p.Id -Force -ErrorAction Stop; Say ("Stopped vmconnect PID {0}" -f $p.Id) } catch { Say ("vmconnect stop failed: " + $_.Exception.Message) } }
}

Say '--- removing temporary scheduled tasks ---'
$tasks = @(Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { $_.TaskName -like 'AIVM-*' })
if ($tasks.Count -eq 0) { Say 'No AIVM scheduled tasks.' } else {
    foreach ($t in $tasks) { try { Unregister-ScheduledTask -TaskName $t.TaskName -Confirm:$false -ErrorAction Stop; Say ("Unregistered task {0}" -f $t.TaskName) } catch { Say ("task removal failed: " + $_.Exception.Message) } }
}

Say '--- removing temporary firewall rules ---'
foreach ($rule in @('VM-Grading-HTTP-8765','VM-Grading-Verify-Test')) {
    try {
        $existing = Get-NetFirewallRule -DisplayName $rule -ErrorAction SilentlyContinue
        if ($existing) { Remove-NetFirewallRule -DisplayName $rule -ErrorAction Stop; Say ("Removed firewall rule {0}" -f $rule) }
        else { Say ("Firewall rule {0} absent" -f $rule) }
    } catch { Say ("firewall removal {0} failed: {1}" -f $rule, $_.Exception.Message) }
}

Say '--- closing Hyper-V VMs and reverting/removing debug checkpoints ---'
try { Import-Module Hyper-V -ErrorAction Stop } catch { Say ("Hyper-V module import failed: " + $_.Exception.Message); exit 1 }
$hadError = $false
foreach ($name in @('Win11','Linux','GhostBSD')) {
    Say ("=== {0} ===" -f $name)
    try { $vm = Get-VM -Name $name -ErrorAction Stop } catch { Say ("  VM not found: " + $_.Exception.Message); continue }
    Say ("  state: {0}" -f $vm.State)
    $cks = @(Get-VMCheckpoint -VMName $name -ErrorAction SilentlyContinue)
    foreach ($c in $cks) { Say ("  checkpoint: '{0}' type={1} created={2} state={3}" -f $c.Name, $c.CheckpointType, $c.CreationTime, $c.State) }
    $dbg = @($cks | Where-Object { $_.Name -like 'debug-pre-gforth-tests-*' -or $_.Name -like 'pre-gforth-tests-*' } | Sort-Object CreationTime -Descending)
    if ($dbg.Count -gt 0 -and $vm.State -ne 'Off') {
        Say '  stopping VM before restore...'
        try { Stop-VM -Name $name -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
        $deadline = (Get-Date).AddSeconds(45)
        while ((Get-VM -Name $name).State -ne 'Off' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
        if ((Get-VM -Name $name).State -ne 'Off') { try { Stop-VM -Name $name -TurnOff -Force -ErrorAction Stop; Start-Sleep -Seconds 2 } catch { } }
    }
    if ($dbg.Count -gt 0) {
        $latest = $dbg[0]
        Say ("  restoring debug checkpoint '{0}' ..." -f $latest.Name)
        try {
            Restore-VMCheckpoint -VMName $name -Name $latest.Name -Confirm:$false -ErrorAction Stop
            for ($i = 0; $i -lt 30; $i++) {
                Start-Sleep -Seconds 1
                $st = [string](Get-VM -Name $name).State
                $ck = @(Get-VMCheckpoint -VMName $name -Name $latest.Name -ErrorAction SilentlyContinue)
                if ($st -eq 'Off' -and $ck.Count -ge 1) { break }
            }
            Say ("  restored: state={0}" -f (Get-VM -Name $name).State)
        } catch { Say ("  restore failed: " + $_.Exception.Message); $hadError = $true }
        # Remove all debug checkpoints newest-first.
        foreach ($c in $dbg) {
            try {
                Remove-VMCheckpoint -VMName $name -Name $c.Name -Confirm:$false -ErrorAction Stop
                for ($i = 0; $i -lt 60; $i++) {
                    Start-Sleep -Seconds 1
                    if (@(Get-VMCheckpoint -VMName $name -Name $c.Name -ErrorAction SilentlyContinue).Count -eq 0) { break }
                }
                Say ("  removed debug checkpoint '{0}'" -f $c.Name)
            } catch { Say ("  remove checkpoint '{0}' failed: {1}" -f $c.Name, $_.Exception.Message); $hadError = $true }
        }
    }
    # Ensure VM is Off.
    $vmNow = Get-VM -Name $name
    if ($vmNow.State -ne 'Off') {
        Say '  stopping VM...'
        try { Stop-VM -Name $name -Force -ErrorAction SilentlyContinue | Out-Null } catch { }
        $deadline = (Get-Date).AddSeconds(45)
        while ((Get-VM -Name $name).State -ne 'Off' -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
        if ((Get-VM -Name $name).State -ne 'Off') { try { Stop-VM -Name $name -TurnOff -Force -ErrorAction Stop; Start-Sleep -Seconds 2 } catch { Say ("  stop failed: " + $_.Exception.Message); $hadError = $true } }
    }
    $final = Get-VM -Name $name
    Say ("  final state: {0}" -f $final.State)
    $left = @(Get-VMCheckpoint -VMName $name -ErrorAction SilentlyContinue)
    if ($left.Count -eq 0) { Say '  remaining checkpoints: none' } else { foreach ($c in $left) { Say ("  remaining checkpoint: '{0}'" -f $c.Name) } }
}

Say '--- cleaning temporary files ---'
$incoming = Join-Path $HttpRoot 'incoming'
if (Test-Path -LiteralPath $incoming) {
    $files = @(Get-ChildItem -LiteralPath $incoming -File -ErrorAction SilentlyContinue)
    if ($files.Count -eq 0) { Say 'No incoming upload files.' } else {
        foreach ($f in $files) { Remove-Item -LiteralPath $f.FullName -Force -ErrorAction SilentlyContinue; Say ("Removed incoming file {0}" -f $f.Name) }
    }
}
$step5Temp = Join-Path $logDir '_step5_build'
if (Test-Path -LiteralPath $step5Temp) { Remove-Item -LiteralPath $step5Temp -Recurse -Force -ErrorAction SilentlyContinue; Say 'Removed _step5_build temp folder' }
else { Say '_step5_build temp folder absent' }

Say '--- final process/listener check ---'
foreach ($port in @(8765,8766)) {
    $ls = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    Say ("listeners on {0}: {1}" -f $port, $ls.Count)
}
Say ("vmconnect processes: {0}" -f @(Get-Process vmconnect -ErrorAction SilentlyContinue).Count)
Say ("step python processes: {0}" -f @(Get-CimInstance Win32_Process | Where-Object { $_.Name -match '^pythonw?\.exe$' -and $_.CommandLine -match 'step-3-server|http\.server' }).Count)
Say ("log file: {0}" -f $log)
if ($hadError) { Say 'CLEANUP COMPLETED WITH ERRORS'; exit 1 }
Say 'CLEANUP COMPLETE'
exit 0
