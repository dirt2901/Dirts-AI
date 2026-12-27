#Requires -Version 5.1
param()
$ErrorActionPreference = 'Stop'
$PlansRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$HttpRoot = Join-Path $PlansRoot 'http-server'
$script:Failed = 0
$script:Passed = 0
$script:Skipped = 0

function Add-Check {
    param([string]$Step, [string]$Name, [bool]$Pass, [string]$Detail = '')
    if ($Pass) { $script:Passed++; $tag = 'PASS' } else { $script:Failed++; $tag = 'FAIL' }
    Write-Host ("[{0}] {1} - {2}{3}" -f $tag, $Step, $Name, $(if ($Detail) { " :: $Detail" } else { '' }))
}
function Add-Skip {
    param([string]$Step, [string]$Name, [string]$Detail = '')
    $script:Skipped++
    Write-Host ("[SKIP] {0} - {1}{2}" -f $Step, $Name, $(if ($Detail) { " :: $Detail" } else { '' }))
}
function Test-IsAdmin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    $pr = New-Object Security.Principal.WindowsPrincipal($id)
    return $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}
function Get-DefaultSwitchInfo {
    $h = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop | Where-Object { $_.InterfaceAlias -like '*Default Switch*' -and $_.IPAddress -notlike '169.254.*' } | Select-Object -First 1
    if (-not $h) { throw 'No IPv4 address on vEthernet (Default Switch).' }
    $p = [int]$h.PrefixLength
    $m = [uint32]0
    if ($p -gt 0) { $m = [uint32]([uint64]4294967295 - ([uint64]4294967295 -shr $p)) }
    $b = [System.Net.IPAddress]::Parse($h.IPAddress).GetAddressBytes(); [array]::Reverse($b)
    $n = [BitConverter]::ToUInt32($b, 0) -band $m
    $nb = [BitConverter]::GetBytes([uint32]$n); [array]::Reverse($nb)
    $network = (New-Object System.Net.IPAddress(,$nb)).ToString()
    return [pscustomobject]@{ Interface = $h.InterfaceAlias; Ip = $h.IPAddress; Prefix = $p; Network = $network; Subnet = "$network/$p" }
}
function Invoke-BatPaused {
    param([string]$Path, [string]$Arguments = '')
    $cmd = 'echo. | "' + $Path + '" ' + $Arguments
    $out = & cmd.exe /c $cmd 2>&1
    return [pscustomobject]@{ ExitCode = $LASTEXITCODE; Output = (($out | ForEach-Object { [string]$_ }) -join "`n") }
}
function Test-BatPowerShellSyntax {
    param([string]$Path)
    $bad = 0; $count = 0
    foreach ($line in @(Get-Content -LiteralPath $Path -Encoding UTF8)) {
        if ($line -match '^\s*powershell\.exe\s+.*-Command\s+"(.*)"\s*$') {
            $cmd = $Matches[1]
            if ($cmd -match '^\$') {
                $count++
                try { [void][ScriptBlock]::Create($cmd) } catch { $bad++ }
            }
        }
    }
    return [pscustomobject]@{ Count = $count; Bad = $bad }
}
function Wait-Http {
    param([string]$Url, [int]$Seconds = 8)
    $deadline = (Get-Date).AddSeconds($Seconds)
    while ((Get-Date) -lt $deadline) {
        try { return Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 2 } catch { Start-Sleep -Milliseconds 300 }
    }
    return $null
}
function Get-FreePort {
    param([int]$Start = 18765)
    foreach ($p in $Start..($Start + 50)) {
        $l = $null
        try {
            $l = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $p)
            $l.Start(); $l.Stop(); return $p
        } catch { if ($l) { try { $l.Stop() } catch { } } }
    }
    throw 'No free local test port found.'
}

Write-Host "=== Verifying steps 1-5 ==="
Write-Host ("Plans folder : {0}" -f $PlansRoot)
Write-Host ("Elevated     : {0}" -f (Test-IsAdmin))
Write-Host ""

# ---------------- Step 1 ----------------
$step1Path = Join-Path $PlansRoot 'step-1.bat'
Add-Check 'step-1' 'step-1.bat exists' (Test-Path -LiteralPath $step1Path -PathType Leaf) $step1Path
$live = $null
try { $live = Get-DefaultSwitchInfo } catch { }
Add-Check 'step-1' 'live Default Switch address found' ($null -ne $live) $(if ($live) { "$($live.Ip) $($live.Subnet)" } else { 'not found' })
if (Test-Path -LiteralPath $step1Path -PathType Leaf) {
    $r1 = Invoke-BatPaused -Path $step1Path
    $ipMatch = [regex]::Match($r1.Output, 'Host IP\s*:\s*([0-9.]+)')
    $subMatch = [regex]::Match($r1.Output, 'Subnet CIDR\s*:\s*([0-9./]+)')
    $ok1 = ($r1.ExitCode -eq 0 -and $ipMatch.Success -and $live -and $ipMatch.Groups[1].Value -eq $live.Ip -and $subMatch.Success -and $subMatch.Groups[1].Value -eq $live.Subnet)
    Add-Check 'step-1' 'step-1.bat output matches live adapter' $ok1 $(if ($ipMatch.Success) { "$($ipMatch.Groups[1].Value) $($subMatch.Groups[1].Value)" } else { "exit=$($r1.ExitCode)" })
}

# ---------------- Step 2 ----------------
$step2Path = Join-Path $PlansRoot 'step-2.bat'
$step2Exists = Test-Path -LiteralPath $step2Path -PathType Leaf
Add-Check 'step-2' 'step-2.bat exists' $step2Exists $step2Path
if ($step2Exists) {
    $txt2 = Get-Content -LiteralPath $step2Path -Raw -Encoding UTF8
    $hasParts = ($txt2 -match 'VM-Grading-HTTP-8765' -and $txt2 -match 'python\s+-m\s+http\.server' -and $txt2 -match '--bind\s+%HOSTIP%' -and $txt2 -match 'New-NetFirewallRule' -and $txt2 -match 'RemoteAddress' -and $txt2 -match 'Remove-NetFirewallRule')
    Add-Check 'step-2' 'restricted server/firewall parts present' $hasParts
    $ps2 = Test-BatPowerShellSyntax -Path $step2Path
    Add-Check 'step-2' 'embedded PowerShell syntax valid' ($ps2.Count -ge 2 -and $ps2.Bad -eq 0) ("commands=$($ps2.Count) bad=$($ps2.Bad)")
}
# Live static-server portion (same python command pattern).
$tmp2 = Join-Path $env:TEMP ("step2-verify-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp2 -Force | Out-Null
Set-Content -LiteralPath (Join-Path $tmp2 'health') -Value 'ok-static' -Encoding ASCII
$p2 = $null
try {
    $port2 = Get-FreePort 18765
    $p2 = Start-Process -FilePath python -ArgumentList @('-m','http.server',[string]$port2,'--bind','127.0.0.1','--directory',$tmp2) -PassThru -WindowStyle Hidden
    $resp2 = Wait-Http ("http://127.0.0.1:{0}/health" -f $port2) 6
    $ok2 = $false
    if ($null -ne $resp2) {
        $content2 = if ($resp2.Content -is [byte[]]) { [Text.Encoding]::UTF8.GetString($resp2.Content) } else { [string]$resp2.Content }
        $ok2 = ($content2.Trim() -eq 'ok-static')
    }
    Add-Check 'step-2' 'static Python HTTP server serves /health' $ok2 $(if ($resp2) { "port=$port2" } else { 'no response' })
} catch {
    Add-Check 'step-2' 'static Python HTTP server serves /health' $false $_.Exception.Message
} finally {
    if ($p2) { try { Stop-Process -Id $p2.Id -Force -ErrorAction SilentlyContinue } catch { } }
    Remove-Item -LiteralPath $tmp2 -Recurse -Force -ErrorAction SilentlyContinue
}
if (Test-IsAdmin -and $live) {
    try {
        Remove-NetFirewallRule -DisplayName 'VM-Grading-Verify-Test' -ErrorAction SilentlyContinue
        New-NetFirewallRule -DisplayName 'VM-Grading-Verify-Test' -Direction Inbound -Protocol TCP -LocalPort 18765 -LocalAddress $live.Ip -RemoteAddress $live.Subnet -Action Allow | Out-Null
        $rule = Get-NetFirewallRule -DisplayName 'VM-Grading-Verify-Test' -ErrorAction Stop
        Remove-NetFirewallRule -DisplayName 'VM-Grading-Verify-Test' -ErrorAction SilentlyContinue
        Add-Check 'step-2' 'restricted firewall rule create/query/remove' ($null -ne $rule)
    } catch {
        Add-Check 'step-2' 'restricted firewall rule create/query/remove' $false $_.Exception.Message
    }
} else {
    Add-Skip 'step-2' 'restricted firewall rule create/query/remove' 'requires elevated Administrator PowerShell'
}

# ---------------- Step 3 ----------------
$step3Bat = Join-Path $PlansRoot 'step-3.bat'
$step3Py = Join-Path $PlansRoot 'step-3-server.py'
$ok3files = ((Test-Path -LiteralPath $step3Bat -PathType Leaf) -and (Test-Path -LiteralPath $step3Py -PathType Leaf))
Add-Check 'step-3' 'step-3.bat and step-3-server.py exist' $ok3files
if (Test-Path -LiteralPath $step3Bat -PathType Leaf) {
    $txt3 = Get-Content -LiteralPath $step3Bat -Raw -Encoding UTF8
    Add-Check 'step-3' 'server/firewall parts present' ($txt3 -match 'VM-Grading-HTTP-8765' -and $txt3 -match 'step-3-server\.py' -and $txt3 -match 'New-NetFirewallRule' -and $txt3 -match 'Remove-NetFirewallRule')
    $ps3 = Test-BatPowerShellSyntax -Path $step3Bat
    Add-Check 'step-3' 'embedded PowerShell syntax valid' ($ps3.Count -ge 2 -and $ps3.Bad -eq 0) ("commands=$($ps3.Count) bad=$($ps3.Bad)")
}
if (Test-Path -LiteralPath $step3Py -PathType Leaf) {
    $pyCheck = & python -c "import ast,sys; ast.parse(open(sys.argv[1],encoding='utf-8').read()); print('ok')" $step3Py 2>&1
    Add-Check 'step-3' 'step-3-server.py syntax valid' ($LASTEXITCODE -eq 0 -and (($pyCheck -join ' ') -match 'ok')) (($pyCheck -join ' ').Trim())
}
# Live endpoint test on an alternate local port using real http-server root.
$p3 = $null
$port3 = $null
$incoming3 = Join-Path $HttpRoot 'incoming'
try {
    $port3 = Get-FreePort 18775
    $p3 = Start-Process -FilePath python -ArgumentList @($step3Py,'--bind','127.0.0.1','--port',[string]$port3,'--root',$HttpRoot) -PassThru -WindowStyle Hidden
    $health3 = Wait-Http ("http://127.0.0.1:{0}/health" -f $port3) 8
    Add-Check 'step-3' 'endpoint /health responds ok' ($null -ne $health3 -and $health3.Content.Trim() -eq 'ok')
    $ep3 = $null
    try { $ep3 = (Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/endpoints" -f $port3) -TimeoutSec 5).Content | ConvertFrom-Json } catch { }
    Add-Check 'step-3' 'endpoint /endpoints lists result upload' ($null -ne $ep3 -and [string]$ep3.result_upload -match '/result/')
    $body3 = '{"test_id":"verify-step3-post","status":"pass"}'
    $post3 = Invoke-WebRequest -UseBasicParsing -Method Post -Uri ("http://127.0.0.1:{0}/result/verify-step3-post" -f $port3) -ContentType 'application/json' -Body $body3 -TimeoutSec 5
    $in3 = Join-Path $incoming3 'verify-step3-post.json'
    Add-Check 'step-3' 'POST /result/<id> stores uploaded JSON' ((Test-Path -LiteralPath $in3 -PathType Leaf) -and ((Get-Content -LiteralPath $in3 -Raw).Trim() -eq $body3) -and $post3.Content -match 'stored')
    $gb64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes('{"test_id":"verify-step3-get","status":"fail"}')).TrimEnd('=').Replace('+','-').Replace('/','_')
    $get3 = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/result/verify-step3-get?data={1}" -f $port3, $gb64) -TimeoutSec 5
    $ing = Join-Path $incoming3 'verify-step3-get.json'
    Add-Check 'step-3' 'GET fallback stores uploaded JSON' ((Test-Path -LiteralPath $ing -PathType Leaf) -and $get3.Content -match 'stored')
} catch {
    Add-Check 'step-3' 'live endpoint server checks' $false $_.Exception.Message
} finally {
    if ($p3) { try { Stop-Process -Id $p3.Id -Force -ErrorAction SilentlyContinue } catch { } }
    foreach ($f in @('verify-step3-post.json','verify-step3-get.json')) {
        $fp = Join-Path $incoming3 $f
        if (Test-Path -LiteralPath $fp) { Remove-Item -LiteralPath $fp -Force -ErrorAction SilentlyContinue }
    }
}

# ---------------- Step 4 ----------------
$step4Path = Join-Path $PlansRoot 'step-4.bat'
$step4Cmd = Join-Path $PlansRoot 'step-4-commands.txt'
Add-Check 'step-4' 'step-4.bat exists' (Test-Path -LiteralPath $step4Path -PathType Leaf) $step4Path
if (Test-Path -LiteralPath $step4Path -PathType Leaf) {
    $r4 = Invoke-BatPaused -Path $step4Path
    $txt4 = if (Test-Path -LiteralPath $step4Cmd) { Get-Content -LiteralPath $step4Cmd -Raw -Encoding UTF8 } else { '' }
    $ip4 = if ($live) { $live.Ip } else { '' }
    $ok4 = ($r4.ExitCode -eq 0 -and $txt4 -match [regex]::Escape("http://${ip4}:8765/boot.ps1") -and $txt4 -match [regex]::Escape("http://${ip4}:8765/boot.sh") -and $txt4 -match 'wget -qO-' -and $txt4 -match 'fetch -q -o -' -and $txt4 -match 'iex \(iwr')
    Add-Check 'step-4' 'step-4.bat writes correct bootstrap commands' $ok4 ("exit=$($r4.ExitCode)")
}

# ---------------- Step 5 ----------------
$step5Bat = Join-Path $PlansRoot 'step-5.bat'
$step5Builder = Join-Path $PlansRoot 'step-5-build.ps1'
Add-Check 'step-5' 'step-5.bat and builder exist' ((Test-Path -LiteralPath $step5Bat -PathType Leaf) -and (Test-Path -LiteralPath $step5Builder -PathType Leaf))
if (Test-Path -LiteralPath $step5Bat -PathType Leaf) {
    $r5 = Invoke-BatPaused -Path $step5Bat
    Add-Check 'step-5' 'step-5.bat builds payload successfully' ($r5.ExitCode -eq 0) ("exit=$($r5.ExitCode)")
}
$bootPs = Join-Path $HttpRoot 'boot.ps1'
$bootSh = Join-Path $HttpRoot 'boot.sh'
$tgz = Join-Path $HttpRoot 'payload.tgz'
$payloadDir = Join-Path $HttpRoot 'payload'
$manifestPath = Join-Path $payloadDir 'manifest.json'
$runPs = Join-Path $payloadDir 'run.ps1'
$runSh = Join-Path $payloadDir 'run.sh'
Add-Check 'step-5' 'boot.ps1, boot.sh, payload.tgz exist' ((Test-Path $bootPs) -and (Test-Path $bootSh) -and (Test-Path $tgz))
# Syntax checks
$badPs = 0
foreach ($f in @($bootPs, $runPs)) {
    if (Test-Path -LiteralPath $f) {
        $errs = $null
        [void][System.Management.Automation.Language.Parser]::ParseFile($f, [ref]$null, [ref]$errs)
        if ($errs -and $errs.Count -gt 0) { $badPs++ }
    } else { $badPs++ }
}
Add-Check 'step-5' 'PowerShell guest scripts parse cleanly' ($badPs -eq 0)
$bash = @('C:\Program Files\Git\bin\bash.exe','C:\Program Files\Git\usr\bin\sh.exe') | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if ($bash -and (Test-Path $bootSh) -and (Test-Path $runSh)) {
    $bootShPosix = ($bootSh -replace '\\', '/')
    if ($bootShPosix -match '^([A-Za-z]):(.*)$') { $bootShPosix = '/' + $Matches[1].ToLowerInvariant() + $Matches[2] }
    $runShPosix = ($runSh -replace '\\', '/')
    if ($runShPosix -match '^([A-Za-z]):(.*)$') { $runShPosix = '/' + $Matches[1].ToLowerInvariant() + $Matches[2] }
    $shOut = & $bash -lc ("sh -n '" + $bootShPosix + "' && sh -n '" + $runShPosix + "' && echo SH_OK") 2>&1
    Add-Check 'step-5' 'POSIX guest scripts pass sh -n' ($LASTEXITCODE -eq 0 -and (($shOut -join ' ') -match 'SH_OK')) (($shOut -join ' ').Trim())
} else {
    Add-Skip 'step-5' 'POSIX guest scripts pass sh -n' 'sh/Git Bash not found'
}
if (Test-Path -LiteralPath $tgz) {
    $tarList = & tar.exe -tzf $tgz 2>&1
    $tl = $tarList -join "`n"
    Add-Check 'step-5' 'payload.tgz contains manifest, runners and artifacts' ($LASTEXITCODE -eq 0 -and $tl -match 'manifest\.json' -and $tl -match 'run\.ps1' -and $tl -match 'run\.sh' -and $tl -match 'artifacts/')
}
$manifest = $null
if (Test-Path -LiteralPath $manifestPath) { try { $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json } catch { } }
Add-Check 'step-5' 'payload manifest.json is valid' ($null -ne $manifest -and [string]$manifest.test_id -match '^[A-Za-z0-9._-]+$' -and @($manifest.artifacts).Count -gt 0) $(if ($manifest) { "test_id=$($manifest.test_id) artifacts=$(@($manifest.artifacts).Count)" } else { 'invalid' })
if ($manifest) {
    $missingArt = @($manifest.artifacts | Where-Object { -not (Test-Path -LiteralPath (Join-Path (Join-Path $payloadDir 'artifacts') $_)) })
    Add-Check 'step-5' 'manifest artifacts exist in payload' ($missingArt.Count -eq 0) $(if ($missingArt.Count) { $missingArt -join ', ' } else { 'all present' })
    $bp = if (Test-Path $bootPs) { Get-Content -LiteralPath $bootPs -Raw } else { '' }
    $bs = if (Test-Path $bootSh) { Get-Content -LiteralPath $bootSh -Raw } else { '' }
    Add-Check 'step-5' 'boot scripts match manifest test id' ($bp -match [regex]::Escape([string]$manifest.test_id) -and $bs -match [regex]::Escape([string]$manifest.test_id))
    if ($live) {
        Add-Check 'step-5' 'boot scripts use live host base URL' ($bp -match [regex]::Escape("http://$($live.Ip):8765") -and $bs -match [regex]::Escape("http://$($live.Ip):8765"))
    }
}
# Integration: Step-3 server serves Step-5 outputs.
$p5 = $null
$port5 = Get-FreePort 18790
try {
    $p5 = Start-Process -FilePath python -ArgumentList @($step3Py,'--bind','127.0.0.1','--port',[string]$port5,'--root',$HttpRoot) -PassThru -WindowStyle Hidden
    $h5 = Wait-Http ("http://127.0.0.1:{0}/health" -f $port5) 8
    if ($null -ne $h5 -and (Test-Path $bootPs) -and (Test-Path $bootSh) -and (Test-Path $tgz)) {
        $gBp = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/boot.ps1" -f $port5) -TimeoutSec 5
        $gBs = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/boot.sh" -f $port5) -TimeoutSec 5
        $gTg = Invoke-WebRequest -UseBasicParsing -Uri ("http://127.0.0.1:{0}/payload.tgz" -f $port5) -TimeoutSec 5
        $ok5s = ($gBp.RawContentLength -eq (Get-Item $bootPs).Length -and $gBs.RawContentLength -eq (Get-Item $bootSh).Length -and $gTg.RawContentLength -eq (Get-Item $tgz).Length)
        Add-Check 'step-5' 'Step-3 server serves boot scripts and payload.tgz' $ok5s ("boot.ps1=$($gBp.RawContentLength) boot.sh=$($gBs.RawContentLength) payload=$($gTg.RawContentLength)")
    } else {
        Add-Check 'step-5' 'Step-3 server serves boot scripts and payload.tgz' $false 'server or files unavailable'
    }
} catch {
    Add-Check 'step-5' 'Step-3 server serves boot scripts and payload.tgz' $false $_.Exception.Message
} finally {
    if ($p5) { try { Stop-Process -Id $p5.Id -Force -ErrorAction SilentlyContinue } catch { } }
}

Write-Host ""
Write-Host ("Summary: {0} passed, {1} failed, {2} skipped" -f $script:Passed, $script:Failed, $script:Skipped)
if ($script:Failed -gt 0) { exit 1 }
if ($script:Skipped -gt 0) { exit 2 }
exit 0
