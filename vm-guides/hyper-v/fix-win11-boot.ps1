# Fix Win11 VM boot: turn it off, clear automatic checkpoint, put DVD first,
# then open a fresh VMConnect window so the owner can press Start.
$ErrorActionPreference = 'Stop'
$log = 'C:\VMs\Win11\fix-boot.log'
function Say($m) { Write-Host $m; try { $m | Out-File $log -Append -Encoding utf8 } catch { } }

"fix-win11-boot $(Get-Date -Format s)" | Out-File $log -Encoding utf8
try {
    $vm = Get-VM -Name Win11
    Say "VM state before: $($vm.State)"

    if ($vm.State -ne 'Off') {
        Stop-VM -Name Win11 -TurnOff -Force
        Start-Sleep -Milliseconds 800
        Say "Stopped VM (forced)."
    }

    $cks = @(Get-VMCheckpoint -VMName Win11 -ErrorAction SilentlyContinue)
    Say "Checkpoints found: $($cks.Count)"
    foreach ($c in $cks) {
        Say "  Removing checkpoint: $($c.Name) [$($c.CheckpointType)]"
        Remove-VMCheckpoint -VMName Win11 -Name $c.Name -Force
    }
    Start-Sleep -Milliseconds 800
    Say "Checkpoints after: $(@(Get-VMCheckpoint -VMName Win11 -ErrorAction SilentlyContinue).Count)"

    Set-VM -Name Win11 -AutomaticCheckpointsEnabled $false
    Say "AutomaticCheckpointsEnabled: $((Get-VM -Name Win11).AutomaticCheckpointsEnabled)"

    $dvd = Get-VMDvdDrive -VMName Win11
    $hd  = Get-VMHardDiskDrive -VMName Win11
    Say "DVD: $($dvd.Path)"
    Say "HD : $($hd.Path)"
    Set-VMFirmware -VMName Win11 -BootOrder $dvd, $hd
    $fw = Get-VMFirmware -VMName Win11
    Say "BootOrder now: $(($fw.BootOrder | ForEach-Object { $_.BootType }) -join ', ')  (DVD first, disk second)"
    Say "SecureBoot: $($fw.SecureBoot) Template: $($fw.SecureBootTemplate)"
    Say "State now: $((Get-VM -Name Win11).State)"

    Stop-Process -Name vmconnect -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 300
    Start-Process -FilePath 'vmconnect.exe' -ArgumentList 'localhost','Win11'
    Start-Sleep -Seconds 4
    $vc = Get-Process vmconnect -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
    if ($vc) { Say "VMConnect opened: PID $($vc.Id) title '$($vc.MainWindowTitle)'" }
    else { Say "WARNING: VMConnect window not found - open Hyper-V Manager and connect to Win11." }

    Say ""
    Say "NEXT: in the Win11 VMConnect window, click inside it, HOLD SPACEBAR,"
    Say "then click the green Start button. Keep holding spacebar for 15 seconds."
} catch {
    Say "FAILED: $($_.Exception.Message)"
    exit 1
}
