#Requires -Version 5.1
<#
.SYNOPSIS
    Run one prompt across installed Ollama models, one at a time, over the HTTP API.

.DESCRIPTION
    Replacement for the cmd loop in enter-prompt-*-models-spreadsheet-unload.bat.

    The security difference is structural, not cosmetic: cmd.exe is never part of
    the data path. Concretely -

      * The prompt is read here (parameter or Read-Host) and is only ever sent as
        the "prompt" value of a JSON request body. It is never expanded into an
        echo, a command line, a file name or a log line.
      * Model names come from /api/tags and every requested name is matched
        against that inventory before use. A name that is not installed is
        recorded as NOT_INSTALLED and never sent anywhere.
      * $env:MODELS_OVERRIDE, models.txt and -Model are all read as data. They
        are split on commas/whitespace here, not by cmd's `for` parser.
      * Nothing is shelled out. No `ollama run`, no `echo`, no `for` over text.

    Timings come from the JSON response itself (nanoseconds), so there is no
    --verbose text to scrape and no ANSI to strip.

    Each model is unloaded again before the next one starts, so the following
    model gets the whole machine instead of sharing memory with the previous run.

    Network behaviour, stated narrowly:

      * Every request goes to exactly one endpoint, taken from -Api. The default
        is http://127.0.0.1:11434. The endpoint is printed, written into the CSV
        and repeated in the .done file, so a run can be checked afterwards.
      * The Ollama CLI is never called, so OLLAMA_HOST has no effect here. If it
        is set to something other than -Api, a warning is printed; the script
        still talks only to -Api.
      * A non-loopback -Api is refused unless -AllowRemote is passed.
      * The inventory (/api/tags) must be read successfully before anything
        runs. If it fails, the run stops; it does not guess.
      * No model is ever pulled. Names absent from /api/tags are recorded as
        NOT_INSTALLED and skipped, and /api/generate itself never pulls.

    Local-only is not guaranteed by this script alone: if the Ollama server has
    cloud features enabled, cloud-hosted model names can appear in /api/tags and
    a prompt sent to such a model leaves the machine. Disable them first, in
    ~/.ollama/server.json:

        { "disable_ollama_cloud": true }

    or with OLLAMA_NO_CLOUD=1 in the server's environment, then restart Ollama.
    Its log should show "Ollama cloud disabled: true".

    What is written where:

      * The CSV never contains the prompt. It records prompt_chars only.
      * File names are built from a run id (millisecond timestamp + random
        suffix), so they neither leak the prompt nor collide when two runs start
        in the same second.
      * The prompt itself is saved once per run, in the outputs folder as
        prompt.txt, so a result folder is self-describing.
      * The .done file records the prompt's length and a 16-character SHA-256
        fingerprint; -LogPrompt adds the full text there too.
      * Any text cell that a spreadsheet could read as a formula (= + - @ or a
        leading tab/line break) is prefixed with a single quote (CWE-1236).

    Where the numbers come from:

      * One streaming POST per model (`stream = true`): /api/chat (one user
        message) by default, or /api/generate with -Mode Generate. The NDJSON
        chunks are read as they arrive and merged into the final response.
        Nothing is scraped from model output: the durations and token counts
        are the final response's own numeric fields: load_duration,
        total_duration, prompt_eval_count, prompt_eval_duration, eval_count,
        eval_duration.
      * Three independent request limits: -StartupTimeoutSec (no stream data at
        all), -IdleTimeoutSec (stream silent after generation began), and
        -TimeoutSec (total wall clock for runaways that keep producing tokens).
        A timeout becomes an ordinary error row with a specific reason.
      * -ProgressSec prints token-count/rate progress while streaming (0
        disables it); progress is console output only and does not change the
        CSV columns.
      * Each field must be a non-negative number. A missing or non-numeric field
        makes the row an error; it is never recorded as zero, and generated text
        can never stand in for a measurement.
      * request_mode is written per row, because chat-framed and generate-framed
        runs are not comparable with each other.

    A run is only called complete if it really was:

      * Every CSV append is read back by size after writing. A row that did not
        reach the file stops the run and is counted; the exit code reflects it.
      * If a model is still resident after unload, or its residence cannot be
        verified, the run stops before the next model. A resident model shares
        the machine with the next one, so continuing would silently corrupt every
        later measurement. Only an explicit empty residency list proves an
        unload; a missing, null or malformed list is unknown, not empty.
      * The headline leads with counts and names one of three verdicts:
        ALL MODELS COMPLETE, FINISHED WITH ERRORS (every model reached but one
        failed), or RUN STOPPED EARLY. The console and the .done marker print the
        same line, and a failed row shows the server's error, not empty timings.
      * Exit 0 therefore means: every model reached, every row written, every
        unload verified, and the .done marker written. Anything else exits 1 and
        says which. If the results folder vanishes during a run it is recreated
        for the .done and failed-list writes; a marker that still cannot be
        written is reported plainly (no unhandled exception) and exits 1.

.PARAMETER Prompt
    The prompt. If omitted you are asked for it.

.PARAMETER Model
    One or more model names. Order of preference: -Model, then
    $env:MODELS_OVERRIDE, then -ListFile, then models.txt next to this script,
    then every installed model (asked first unless -Yes).

.PARAMETER ListFile
    A text file with one model name per line ('#' starts a comment). Relative
    paths are resolved next to this script. The tier launchers use this:
    models-tiny.txt, models-small.txt, models-large.txt. $env:MODELS_OVERRIDE
    still wins, so a subset can be tested without editing the file.

.PARAMETER NumCtx
    Context length to request. 0 keeps the model default.

.PARAMETER TimeoutSec
    Total wall-clock limit for one model request in seconds. Default 10800
    (3 hours). A runaway still producing tokens at the limit is aborted and
    recorded as an error row.

.PARAMETER StartupTimeoutSec
    Abort when the streaming request returns no data at all for this many
    seconds (model loading / prompt evaluation / first token). Default 900.

.PARAMETER IdleTimeoutSec
    Abort when generation has started but no new stream chunk arrives for this
    many seconds. Default 180.

.PARAMETER ProgressSec
    Print a streaming progress line every N seconds (token count, rate, time
    since last token). Default 30. Set 0 to disable progress output.

.PARAMETER MinTokensPerSec
    Low-output guardrail: abort a request when streaming stays below this many
    tokens per second (default 1.0) after SlowMinSeconds and SlowMinTokens. Set
    0 to disable this guardrail.

.PARAMETER SlowMinSeconds
    Minimum generation time before the low-rate guardrail can trigger (default 60).

.PARAMETER SlowMinTokens
    Minimum tokens received before the low-rate guardrail can trigger (default 5).

.PARAMETER Api
    One explicit Ollama base URL. Defaults to http://127.0.0.1:11434. Anything
    that is not a loopback address is refused unless -AllowRemote is given.

.PARAMETER AllowRemote
    Permit -Api to point at a non-loopback host. Off by default: a benchmark is
    only meaningful if the model is measured on this machine.

.PARAMETER LogPrompt
    Also store the full prompt text in the .done file. The prompt is always saved
    in the run's outputs folder as prompt.txt; the CSV never contains it, and the
    .done file otherwise records only its length and a 16-character SHA-256
    fingerprint.

.PARAMETER Mode
    Chat (default) sends one user message to /api/chat. Generate sends the raw
    prompt to /api/generate. Both return the same numeric timing fields; the
    choice is recorded per row as request_mode. Use Generate for completion-style
    models that do not follow a chat template.

.PARAMETER Yes
    Skip the "run against all installed models" confirmation.

.EXAMPLE
    .\enter-prompt-models-spreadsheet-safe.ps1 -Prompt "Explain a hash table in three sentences."

.EXAMPLE
    $env:MODELS_OVERRIDE = 'qwen3:8b, qwen2.5-coder:1.5b'
    .\enter-prompt-models-spreadsheet-safe.ps1 -Prompt "Say ok" -Yes

.EXAMPLE
    # what the tier launchers run
    .\enter-prompt-models-spreadsheet-safe.ps1 -ListFile models-tiny.txt -Prompt "Say ok"
#>
[CmdletBinding()]
param(
    [string]$Prompt,
    [string[]]$Model,
    [string]$ListFile,
    [int]$NumCtx = 0,
    [ValidateRange(1, 2147483647)][int]$TimeoutSec = 10800,
    [ValidateRange(1, 2147483647)][int]$StartupTimeoutSec = 900,
    [ValidateRange(1, 2147483647)][int]$IdleTimeoutSec = 180,
    [ValidateRange(0, 2147483647)][int]$ProgressSec = 30,
    [ValidateRange(0.0, 1000000.0)][double]$MinTokensPerSec = 1.0,
    [ValidateRange(0, 2147483647)][int]$SlowMinSeconds = 60,
    [ValidateRange(0, 2147483647)][int]$SlowMinTokens = 5,
    [string]$Api = 'http://127.0.0.1:11434',
    [ValidateSet('Chat', 'Generate')][string]$Mode = 'Chat',
    [switch]$AllowRemote,
    [switch]$LogPrompt,
    [switch]$Yes
)

$ErrorActionPreference = 'Stop'
$Inv = [Globalization.CultureInfo]::InvariantCulture

# --------------------------------------------------------------------------
# helpers
# --------------------------------------------------------------------------
function ConvertTo-Seconds([object]$nanoseconds) {
    if ($null -eq $nanoseconds) { return 0.0 }
    return [double]$nanoseconds / 1e9
}

function Format-Num([double]$value, [string]$format) {
    return ([math]::Round($value, 2)).ToString($format, $Inv)
}

function Format-ShortError([string]$text, [int]$limit = 110) {
    # One readable line for a failed console row, instead of empty timings.
    $flat = (($text -replace '\s+', ' ').Trim())
    if (-not $flat) { return 'no error text returned' }
    if ($flat.Length -le $limit) { return $flat }
    return $flat.Substring(0, $limit - 3).TrimEnd() + '...'
}

function Get-Metric([object]$value, [string]$name) {
    # Timing data comes only from the response's numeric fields. A missing or
    # non-numeric value is a failed measurement, not a zero, and text in the
    # model's reply can never be mistaken for one.
    if ($null -eq $value) { throw "no $name in the response" }
    if (-not ($value -is [int] -or $value -is [long] -or $value -is [double] -or
              $value -is [decimal] -or $value -is [single])) {
        throw "$name is not a number ('$value')"
    }
    $number = [double]$value
    if ($number -lt 0) { throw "$name is negative ($number)" }
    return $number
}

function Resolve-Endpoint([string]$text, [bool]$allowRemote) {
    # One explicit endpoint, loopback by default. Returns scheme://host:port
    # with no path, query or trailing slash, so every request goes to the same
    # place the banner and the CSV name.
    $uri = $null
    if (-not [Uri]::TryCreate($text, [UriKind]::Absolute, [ref]$uri)) {
        throw "Invalid -Api value '$text'. Expected a full URL such as http://127.0.0.1:11434"
    }
    if ($uri.Scheme -notin @('http', 'https')) {
        throw "Invalid -Api scheme '$($uri.Scheme)'. Only http and https are supported."
    }
    if ($uri.AbsolutePath -notin @('', '/') -or $uri.Query -or $uri.Fragment) {
        throw "Invalid -Api value '$text'. Give only the base URL, for example http://127.0.0.1:11434"
    }

    $hostName = $uri.Host.Trim('[', ']')
    $isLoopback = $false
    if ($hostName -ieq 'localhost') {
        $isLoopback = $true
    } else {
        $ip = $null
        if ([Net.IPAddress]::TryParse($hostName, [ref]$ip)) { $isLoopback = [Net.IPAddress]::IsLoopback($ip) }
    }
    if (-not $isLoopback -and -not $allowRemote) {
        throw ("Refusing to run against non-loopback endpoint '$text'. {0}" -f
            'Measurements from another host are not this machine''s numbers. Pass -AllowRemote to override deliberately.')
    }
    return $uri.GetLeftPart([UriPartial]::Authority)
}

function Get-RequestErrorText([object]$errorRecord) {
    # A refused redirect must say so. PowerShell reports -MaximumRedirection 0
    # as MaximumRedirectExceeded, with no response object attached to read.
    if ($errorRecord.FullyQualifiedErrorId -like 'MaximumRedirectExceeded*') {
        return 'HTTP redirect refused: the server tried to move the request to another URL'
    }
    $response = $null
    try { $response = $errorRecord.Exception.Response } catch { }
    if ($response) {
        $code = 0
        try { $code = [int]$response.StatusCode } catch { }
        if ($code -ge 300 -and $code -lt 400) {
            $location = ''
            try { $location = [string]$response.Headers['Location'] } catch { }
            return "HTTP $code redirect to $location refused"
        }
        # Surface Ollama's own error text, not just the HTTP status line: the
        # console row and the notes column should say what the server said.
        # Invoke-RestMethod consumes the response stream, so the body arrives in
        # ErrorDetails.Message; the stream is only a fallback.
        $detail = ''
        try {
            if ($errorRecord.ErrorDetails -and $errorRecord.ErrorDetails.Message) {
                $detail = [string]$errorRecord.ErrorDetails.Message
            }
        } catch { }
        if (-not $detail) {
            try {
                $stream = $response.GetResponseStream()
                if ($stream) {
                    if ($stream.CanSeek) { $stream.Position = 0 }
                    $reader = New-Object IO.StreamReader($stream, [Text.Encoding]::UTF8)
                    $detail = $reader.ReadToEnd()
                    $reader.Close()
                }
            } catch { }
        }
        if ($detail) {
            $parsed = $null
            try { $parsed = $detail | ConvertFrom-Json } catch { }
            if ($parsed -and $parsed.error) { $detail = [string]$parsed.error }
        }
        $detail = (($detail -replace '\s+', ' ').Trim())
        if ($detail.Length -gt 300) { $detail = $detail.Substring(0, 300) }
        $status = ''
        try { $status = [string]$response.StatusDescription } catch { }
        $head = if ($code) { ("HTTP $code $status").Trim() } else { $errorRecord.Exception.Message }
        if ($detail) { return "${head}: ${detail}" }
        return $head
    }
    return $errorRecord.Exception.Message
}

function Get-InnermostErrorText([object]$errorOrException) {
    $ex = $errorOrException
    if ($ex -is [System.Management.Automation.ErrorRecord]) { $ex = $ex.Exception }
    while (($ex -is [System.AggregateException]) -and $ex.InnerException) { $ex = $ex.InnerException }
    if ($ex -and $ex.Message) { return $ex.Message }
    return [string]$ex
}

# Guardrail thresholds (kept in step with ollama-bench.py).
# Updated 2026-12-31 after the 3-hour-timeout audit; early-warning-metrics.json
# beside this script can override the values without editing code.
$script:LoopCheckEvery = 20
$script:LoopConfirmChecks = 3
$script:LoopTailKeep = 12000
$script:LoopTailMax = 24000
$script:LoopWindowWords = 60
$script:LoopShingleSize = 4
$script:LoopShingleThreshold = 0.50
$script:LoopTailShingleThreshold = 0.55
$script:LoopCombineShingle = 0.35
$script:LoopRepeatCount = 6
$script:LoopShortUnitMinChars = 60

$script:EarlyMetricsPath = Join-Path $PSScriptRoot 'early-warning-metrics.json'
if (Test-Path -LiteralPath $script:EarlyMetricsPath) {
    try {
        $early = Get-Content -LiteralPath $script:EarlyMetricsPath -Raw -ErrorAction Stop | ConvertFrom-Json
        if ($early -and $early.metrics) {
            $m = $early.metrics
            if ($null -ne $m.loop_tail_keep) { $script:LoopTailKeep = [int]$m.loop_tail_keep }
            if ($null -ne $m.loop_tail_max) { $script:LoopTailMax = [int]$m.loop_tail_max }
            if ($null -ne $m.loop_window_words) { $script:LoopWindowWords = [int]$m.loop_window_words }
            if ($null -ne $m.loop_shingle_size) { $script:LoopShingleSize = [int]$m.loop_shingle_size }
            if ($null -ne $m.loop_shingle_threshold) { $script:LoopShingleThreshold = [double]$m.loop_shingle_threshold }
            if ($null -ne $m.loop_tail_shingle_threshold) { $script:LoopTailShingleThreshold = [double]$m.loop_tail_shingle_threshold }
            if ($null -ne $m.loop_combine_shingle) { $script:LoopCombineShingle = [double]$m.loop_combine_shingle }
            if ($null -ne $m.loop_repeat_count) { $script:LoopRepeatCount = [int]$m.loop_repeat_count }
            if ($null -ne $m.loop_short_unit_min_chars) { $script:LoopShortUnitMinChars = [int]$m.loop_short_unit_min_chars }
        }
    } catch { }
}

function Normalize-GuardText([string]$text) {
    $t = $text.ToLowerInvariant()
    $t = [regex]::Replace($t, '\d+', '#')
    return [regex]::Replace($t, '[^\S\n]+', ' ')
}

function Get-GuardShingleRatio([string[]]$Words) {
    if ($Words.Count -lt 24) { return 0.0 }
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    $total = 0
    for ($i = 0; $i -le ($Words.Count - $script:LoopShingleSize); $i++) {
        $key = ($Words[$i..($i + $script:LoopShingleSize - 1)] -join ' ')
        [void]$set.Add($key)
        $total++
    }
    if ($total -lt 15) { return 0.0 }
    return 1.0 - ($set.Count / [double]$total)
}

function Get-LoopGuardSignal([string]$RawTail) {
    # Return a short reason when the recent stream looks like a repetition loop.
    if ($RawTail.Length -lt 160) { return '' }

    # Raw repeated short unit catches digit/URL loops that digit normalization
    # would collapse (for example a URL carrying "001001001...").
    if ($script:LoopShortUnitMinChars -gt 0) {
        $unitMatch = [regex]::Match($RawTail, '(?s)(.{2,16})\1{7,}')
        if ($unitMatch.Success -and $unitMatch.Length -ge $script:LoopShortUnitMinChars) {
            $unit = ($unitMatch.Groups[1].Value -replace '\s', '')
            if (($unit.ToCharArray() | Select-Object -Unique).Count -ge 2) {
                return 'repeated short unit'
            }
        }
    }

    $norm = Normalize-GuardText $RawTail
    $flat = ([regex]::Replace($norm, '[^a-z0-9#]+', ' ')).Trim()
    $words = @($flat -split '\s+' | Where-Object { $_ })

    $localWords = $words
    if ($localWords.Count -gt $script:LoopWindowWords) {
        $localWords = $localWords[($localWords.Count - $script:LoopWindowWords)..($localWords.Count - 1)]
    }
    $localRatio = Get-GuardShingleRatio $localWords
    if ($localRatio -ge $script:LoopShingleThreshold) {
        return ("repeated 4-word shingles {0:F2}" -f $localRatio)
    }

    # Whole-tail ratio catches long-period or inline loops where the last
    # 60-word window alone is below the local threshold.
    $tailRatio = Get-GuardShingleRatio $words
    if ($tailRatio -ge $script:LoopTailShingleThreshold) {
        return ("repeated 4-word tail shingles {0:F2}" -f $tailRatio)
    }

    $lineCounts = @{}
    foreach ($rawLine in ($norm -split "`n")) {
        $line = (($rawLine -replace '\s+', ' ').Trim())
        if ($line.Length -ge 20) {
            if ($lineCounts.ContainsKey($line)) { $lineCounts[$line]++ } else { $lineCounts[$line] = 1 }
        }
    }
    $maxLine = 0
    foreach ($count in $lineCounts.Values) { if ($count -gt $maxLine) { $maxLine = $count } }
    if ($maxLine -ge $script:LoopRepeatCount -and $tailRatio -ge $script:LoopCombineShingle) {
        return "repeated line x$maxLine"
    }

    $sentenceCounts = @{}
    foreach ($rawSentence in [regex]::Split($norm, '[.!?\n]+')) {
        $sentence = (($rawSentence -replace '\s+', ' ').Trim())
        if ($sentence.Length -ge 20) {
            if ($sentenceCounts.ContainsKey($sentence)) { $sentenceCounts[$sentence]++ } else { $sentenceCounts[$sentence] = 1 }
        }
    }
    $maxSentence = 0
    foreach ($count in $sentenceCounts.Values) { if ($count -gt $maxSentence) { $maxSentence = $count } }
    if ($maxSentence -ge $script:LoopRepeatCount -and $tailRatio -ge $script:LoopCombineShingle) {
        return "repeated sentence x$maxSentence"
    }

    $tokens = [regex]::Matches($RawTail.ToLowerInvariant(), '<\|\s*[a-z0-9_]+\s*\|>')
    if ($tokens.Count -gt 0) {
        $counts = @{}
        foreach ($m in $tokens) {
            $tok = $m.Value
            if ($counts.ContainsKey($tok)) { $counts[$tok]++ } else { $counts[$tok] = 1 }
        }
        $maxToken = 0
        foreach ($count in $counts.Values) { if ($count -gt $maxToken) { $maxToken = $count } }
        if ($maxToken -ge 4 -or $tokens.Count -ge 6) {
            return "repeated template tokens x$($tokens.Count)"
        }
    }

    if ($norm -match '(?:#\s*[-\u2013\u2014,]\s*){4,}#') {
        return 'repeated number chain'
    }
    return ''
}

function Invoke-OllamaStream {
    # POST stream=true and read the NDJSON stream, merging chunks into the final
    # response object. Three independent limits tell slow models from failures:
    # startup (no data yet / model load), idle (generation went silent), and
    # total wall clock (runaway that keeps producing tokens). Guardrails abort
    # repetition loops and sustained low output rates before the 3-hour cap.
    # Progress lines go to the console only when ProgressSec > 0; CSV layout is
    # unchanged.
    param(
        [string]$Uri,
        [string]$Json,
        [string]$Mode,
        [int]$StartupTimeoutSec,
        [int]$IdleTimeoutSec,
        [int]$TotalTimeoutSec,
        [int]$ProgressSec,
        [double]$MinTokensPerSec = 1.0,
        [int]$SlowMinSeconds = 60,
        [int]$SlowMinTokens = 5,
        [string]$Label = 'model'
    )
    Add-Type -AssemblyName System.Net.Http -ErrorAction Stop
    $handler = New-Object System.Net.Http.HttpClientHandler
    $handler.UseProxy = $false
    $handler.AllowAutoRedirect = $false
    $client = New-Object System.Net.Http.HttpClient($handler)
    $client.Timeout = [System.Threading.Timeout]::InfiniteTimeSpan
    $cts = New-Object System.Threading.CancellationTokenSource
    $request = $null; $httpResponse = $null; $stream = $null; $reader = $null
    $ok = $false
    $sw = [Diagnostics.Stopwatch]::StartNew()
    try {
        $request = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Post, $Uri)
        $request.Content = New-Object System.Net.Http.StringContent($Json, [Text.Encoding]::UTF8, 'application/json')
        $sendTask = $client.SendAsync($request, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead, $cts.Token)
        $initialLimit = [Math]::Min($StartupTimeoutSec, $TotalTimeoutSec)
        $finished = $false
        try {
            $finished = $sendTask.Wait([int][Math]::Max(1, $initialLimit * 1000))
        } catch {
            throw (Get-InnermostErrorText $_)
        }
        if (-not $finished) {
            try { $cts.Cancel() } catch { }
            if ($TotalTimeoutSec -le $StartupTimeoutSec) {
                throw "timed out after ${TotalTimeoutSec}s total waiting for response (0 tokens received)"
            }
            throw "startup timeout: no stream response within ${StartupTimeoutSec}s (0 tokens received)"
        }
        $httpResponse = $sendTask.Result
        $code = [int]$httpResponse.StatusCode
        if (-not $httpResponse.IsSuccessStatusCode) {
            $reason = [string]$httpResponse.ReasonPhrase
            if ($code -ge 300 -and $code -lt 400) {
                $location = ''
                try { if ($httpResponse.Headers.Location) { $location = [string]$httpResponse.Headers.Location } } catch { }
                throw "HTTP $code redirect to $location refused"
            }
            $detail = ''
            try { $detail = [string]$httpResponse.Content.ReadAsStringAsync().Result } catch { }
            if ($detail) {
                try {
                    $parsed = $detail | ConvertFrom-Json
                    if ($parsed.error) { $detail = [string]$parsed.error }
                } catch { }
                $detail = (($detail -replace '\s+', ' ').Trim())
                if ($detail.Length -gt 300) { $detail = $detail.Substring(0, 300) }
            }
            $head = ("HTTP $code $reason").Trim()
            if ($detail) { throw ($head + ': ' + $detail) }
            throw $head
        }
        $stream = $httpResponse.Content.ReadAsStreamAsync().Result
        $reader = New-Object IO.StreamReader($stream, [Text.Encoding]::UTF8)

        if ($ProgressSec -gt 0) {
            Write-Host ("    progress {0}: streaming (startup {1}s, idle {2}s, total {3}s)" -f `
                $Label, $StartupTimeoutSec, $IdleTimeoutSec, $TotalTimeoutSec)
        }
        $content = New-Object System.Text.StringBuilder
        $thinking = New-Object System.Text.StringBuilder
        $tokens = 0
        $gotChunk = $false
        $lastChunk = 0.0
        $lastLog = 0.0
        $loopTail = ''
        $loopStreak = 0
        $loopReason = ''
        $firstTokenAt = -1.0
        $final = $null
        $readTask = $null
        while ($true) {
            $now = $sw.Elapsed.TotalSeconds
            $totalRemain = $TotalTimeoutSec - $now
            if ($totalRemain -le 0) {
                if ($gotChunk) {
                    throw "timed out after ${TotalTimeoutSec}s total; still streaming ($tokens tokens received)"
                }
                throw "timed out after ${TotalTimeoutSec}s total ($tokens tokens received)"
            }
            if ($gotChunk) {
                $stageRemain = $lastChunk + $IdleTimeoutSec - $now
                $stageKind = 'idle'
            } else {
                $stageRemain = $StartupTimeoutSec - $now
                $stageKind = 'startup'
            }
            if ($stageRemain -le 0) {
                if ($stageKind -eq 'idle') {
                    throw "stalled: no stream output for ${IdleTimeoutSec}s after $tokens tokens"
                }
                throw "startup timeout: no stream data within ${StartupTimeoutSec}s ($tokens tokens received)"
            }
            $waitSeconds = [Math]::Min($stageRemain, $totalRemain)
            if ($ProgressSec -gt 0) {
                if (($now - $lastLog) -ge $ProgressSec) {
                    if ($gotChunk) {
                        $rate = if ($now -gt 0) { $tokens / $now } else { 0 }
                        Write-Host ("    progress {0}: {1} tokens in {2:F1}s ({3:F2} tok/s), {4:F1}s since last token" -f `
                            $Label, $tokens, $now, $rate, ($now - $lastChunk))
                    } else {
                        Write-Host ("    progress {0}: waiting for first stream token ({1:F0}s elapsed, startup limit {2}s)" -f `
                            $Label, $now, $StartupTimeoutSec)
                    }
                    $lastLog = $now
                }
                $untilLog = $ProgressSec - ($now - $lastLog)
                if ($untilLog -gt 0 -and $untilLog -lt $waitSeconds) { $waitSeconds = $untilLog }
            }
            if ($null -eq $readTask) { $readTask = $reader.ReadLineAsync() }
            if ($readTask.IsCompleted) {
                $completed = $true
            } else {
                $waitMs = [int][Math]::Ceiling([Math]::Max(0.001, $waitSeconds) * 1000)
                try {
                    $completed = $readTask.Wait($waitMs)
                } catch {
                    throw (Get-InnermostErrorText $_)
                }
            }
            if (-not $completed) { continue }
            if ($readTask.IsFaulted) { throw (Get-InnermostErrorText $readTask.Exception) }
            if ($readTask.IsCanceled) { throw "stream cancelled" }
            $line = $readTask.Result
            $readTask = $null
            if ($null -eq $line) { throw "stream ended before done=true ($tokens tokens received)" }
            if (-not $line.Trim()) { continue }
            $chunk = $null
            try {
                $chunk = $line | ConvertFrom-Json
            } catch {
                $snippet = $line.Substring(0, [Math]::Min(120, $line.Length))
                throw "invalid stream JSON from server: $snippet"
            }
            if ($chunk.error) { throw ([string]$chunk.error) }
            $gotChunk = $true
            $lastChunk = $sw.Elapsed.TotalSeconds
            $c = ''
            $t = ''
            if ($Mode -eq 'Chat') {
                if ($chunk.message) {
                    if ($null -ne $chunk.message.content) { $c = [string]$chunk.message.content }
                    if ($null -ne $chunk.message.thinking) { $t = [string]$chunk.message.thinking }
                }
            } else {
                if ($null -ne $chunk.response) { $c = [string]$chunk.response }
                if ($null -ne $chunk.thinking) { $t = [string]$chunk.thinking }
            }
            if ($c) { [void]$content.Append($c) }
            if ($t) { [void]$thinking.Append($t) }
            if ($c -or $t) {
                $tokens++
                $nowToken = $sw.Elapsed.TotalSeconds
                $loopTail += $t + $c
                if ($loopTail.Length -gt $script:LoopTailMax) {
                    $loopTail = $loopTail.Substring($loopTail.Length - $script:LoopTailKeep)
                }
                if ($firstTokenAt -lt 0) { $firstTokenAt = $nowToken }
                if (($tokens % $script:LoopCheckEvery) -eq 0) {
                    $reason = Get-LoopGuardSignal $loopTail
                    if ($reason) {
                        $loopStreak++
                        $loopReason = $reason
                    } else {
                        $loopStreak = 0
                    }
                    if ($loopStreak -ge $script:LoopConfirmChecks) {
                        throw ("guardrail: repetition loop detected after $tokens tokens ($loopReason)")
                    }
                }
                if ($MinTokensPerSec -gt 0) {
                    $elapsed = $nowToken - $firstTokenAt
                    if ($elapsed -ge $SlowMinSeconds -and $tokens -ge $SlowMinTokens) {
                        $rate = if ($elapsed -gt 0) { $tokens / $elapsed } else { 0.0 }
                        if ($rate -lt $MinTokensPerSec) {
                            throw ("guardrail: low output rate {0:F2} tok/s < {1:F2} tok/s after {2} tokens in {3:F1}s" -f $rate, $MinTokensPerSec, $tokens, $elapsed)
                        }
                    }
                }
            }
            if ($chunk.done -eq $true) { $final = $chunk; break }
        }
        if ($null -eq $final) { throw "stream ended before done=true ($tokens tokens received)" }
        if ($Mode -eq 'Chat') {
            if (-not $final.PSObject.Properties['message'] -or $null -eq $final.message) {
                $final | Add-Member -NotePropertyName message -NotePropertyValue ([pscustomobject]@{}) -Force
            }
            $final.message | Add-Member -NotePropertyName content -NotePropertyValue $content.ToString() -Force
            $final.message | Add-Member -NotePropertyName thinking -NotePropertyValue $thinking.ToString() -Force
        } else {
            $final | Add-Member -NotePropertyName response -NotePropertyValue $content.ToString() -Force
            $final | Add-Member -NotePropertyName thinking -NotePropertyValue $thinking.ToString() -Force
        }
        $ok = $true
        return $final
    } finally {
        if (-not $ok) { try { $cts.Cancel() } catch { } }
        if ($reader) { try { $reader.Dispose() } catch { } }
        if ($stream) { try { $stream.Dispose() } catch { } }
        if ($httpResponse) { try { $httpResponse.Dispose() } catch { } }
        if ($request) { try { $request.Dispose() } catch { } }
        try { $client.Dispose() } catch { }
        try { $handler.Dispose() } catch { }
        try { $cts.Dispose() } catch { }
    }
}

function Read-ModelListPayload([string]$raw, [string]$label) {
    # Only an explicit JSON array of named entries is evidence about residency.
    # A missing or null "models" field is an unknown answer, not an empty one:
    # reading it as empty would let the next model start without the isolation
    # this tool promises. An explicit [] stays a verified empty list.
    #
    # Array-ness is checked on the raw text because ConvertFrom-Json unrolls a
    # one-element array, which would otherwise be indistinguishable from
    # "models": { ... }.
    if ($raw -notmatch '"models"\s*:\s*\[') {
        if ($raw -notmatch '"models"\s*:') { throw "${label}: no 'models' field in the response" }
        if ($raw -match '"models"\s*:\s*null') { throw "${label}: 'models' is null" }
        throw "${label}: 'models' is not a list"
    }
    $parsed = $raw | ConvertFrom-Json
    $entries = @($parsed.models)
    $position = 0
    foreach ($entry in $entries) {
        $position++
        if ($null -eq $entry) { throw "${label}: entry $position is null" }
        $name = [string]$entry.name
        if (-not $name.Trim()) { throw "${label}: entry $position has no name" }
    }
    return , $entries
}

function Get-InstalledModel {
    # A failed inventory read stops the run. Without the inventory, a name that
    # is not installed would be sent to the server instead of skipped.
    try {
        $response = Invoke-WebRequest -Uri "$Api/api/tags" -TimeoutSec 20 `
            -MaximumRedirection 0 -UseBasicParsing
    } catch {
        throw "Inventory lookup failed at $Api/api/tags: $(Get-RequestErrorText $_)"
    }
    try {
        $models = Read-ModelListPayload ([string]$response.Content) 'inventory'
    } catch {
        throw "Inventory lookup failed at $Api/api/tags: $($_.Exception.Message)"
    }
    return @($models | ForEach-Object { [string]$_.name })
}

function Resolve-InstalledModel([string]$candidate, [string[]]$installed) {
    # Exact match, then :latest-insensitive match. Anything else is not installed.
    $want = $candidate.Trim()
    if (-not $want) { return $null }
    foreach ($name in $installed) {
        if ($name -ieq $want) { return $name }
    }
    $wantBase = $want -replace ':latest$', ''
    foreach ($name in $installed) {
        if (($name -replace ':latest$', '') -ieq $wantBase) { return $name }
    }
    return $null
}

function Read-Residency {
    # Ok=$false means the residency list could not be read *or could not be
    # understood*. Neither is the same as "nothing is loaded", and neither may
    # be reported as a successful unload.
    try {
        $response = Invoke-WebRequest -Uri "$Api/api/ps" -TimeoutSec 10 `
            -MaximumRedirection 0 -UseBasicParsing
        $models = Read-ModelListPayload ([string]$response.Content) 'residency list'
        return [pscustomobject]@{ Ok = $true; Models = @($models); Error = '' }
    } catch {
        return [pscustomobject]@{ Ok = $false; Models = @(); Error = (Get-RequestErrorText $_) }
    }
}

function Find-Loaded([string]$name, [object[]]$loaded) {
    if (-not $loaded) { return $null }
    $base = $name -replace ':latest$', ''
    foreach ($m in $loaded) {
        if (($m.name -replace ':latest$', '') -ieq $base) { return $m }
    }
    return $null
}

function Unload-Model([string]$name, [int]$waitSeconds = 20) {
    # Documented unload form: POST the model with keep_alive 0, then confirm via
    # /api/ps. Returns State = gone | still | unknown. 'unknown' means the
    # residency list could not be read, or was not a valid list of named
    # entries, so unload is unproven. Only an explicit empty list proves 'gone'.
    $postError = ''
    try {
        $body = @{ model = $name; keep_alive = 0 } | ConvertTo-Json -Compress
        Invoke-RestMethod -Method Post -Uri "$Api/api/generate" -Body $body `
            -ContentType 'application/json' -TimeoutSec 120 -MaximumRedirection 0 | Out-Null
    } catch {
        $postError = Get-RequestErrorText $_
    }

    $deadline = (Get-Date).AddSeconds($waitSeconds)
    $lastError = ''
    $consecutiveFailures = 0
    while ((Get-Date) -lt $deadline) {
        $res = Read-Residency
        if (-not $res.Ok) {
            # A single blip or malformed answer should not turn a verified
            # unload into 'unknown'; three in a row means it cannot be proven.
            $lastError = $res.Error
            $consecutiveFailures++
            if ($consecutiveFailures -ge 3) { break }
            Start-Sleep -Milliseconds 600
            continue
        }
        $consecutiveFailures = 0
        if (-not (Find-Loaded $name $res.Models)) {
            return [pscustomobject]@{ State = 'gone'; Error = $postError }
        }
        Start-Sleep -Milliseconds 400
    }
    if ($consecutiveFailures -ge 3) { return [pscustomobject]@{ State = 'unknown'; Error = $lastError } }
    return [pscustomobject]@{ State = 'still'; Error = $postError }
}

function Protect-Cell([object]$value) {
    # Spreadsheet software treats a cell starting with = + - @ (or a leading tab
    # or line break) as a formula, even when the CSV is quoted. Prefixing a
    # single quote keeps it text. CWE-1236 / OWASP CSV injection.
    if ($null -eq $value) { return '' }
    $s = [string]$value
    if ($s.Length -eq 0) { return $s }
    $first = $s[0]
    if ($first -eq '=' -or $first -eq '+' -or $first -eq '-' -or $first -eq '@' -or
        [int]$first -eq 9 -or [int]$first -eq 10 -or [int]$first -eq 13) {
        return "'" + $s
    }
    return $s
}

function Read-ModelList([string]$path) {
    $resolved = if ([IO.Path]::IsPathRooted($path)) { $path } else { Join-Path $PSScriptRoot $path }
    if (-not (Test-Path -LiteralPath $resolved)) { throw "Model list not found: $resolved" }
    return @(Get-Content -LiteralPath $resolved -Encoding UTF8 |
        ForEach-Object { ($_ -split '#')[0].Trim() } |
        Where-Object { $_ })
}

function Write-Row([string]$path, [object]$row) {
    # A row that never reaches the CSV must not be counted as done: the file
    # would look complete with a model silently missing. Verify the append.
    $before = 0
    if (Test-Path -LiteralPath $path) { $before = (Get-Item -LiteralPath $path).Length }
    try {
        if ($before -eq 0) {
            # Write the header ourselves, BOM-free. Export-Csv -Encoding UTF8 adds a
            # BOM on Windows PowerShell 5.1, which makes the first column name
            # "\ufeffrun_id" for every reader that does not strip it, and differs
            # from the Unix runner. Appending to a non-empty file adds no preamble.
            $header = ($row.PSObject.Properties.Name -join ',')
            [IO.File]::WriteAllText($path, $header + "`r`n", (New-Object Text.UTF8Encoding($false)))
            $before = (Get-Item -LiteralPath $path).Length
        }
        $row | Export-Csv -LiteralPath $path -Append -NoTypeInformation -Encoding UTF8
    } catch {
        throw "CSV write failed: $($_.Exception.Message)"
    }
    $after = 0
    if (Test-Path -LiteralPath $path) { $after = (Get-Item -LiteralPath $path).Length }
    if ($after -le $before) { throw 'CSV write failed: the file did not grow' }
}

function Get-ProcessorLabel([object]$entry) {
    if (-not $entry) { return 'not loaded' }
    if ([long]$entry.size -le 0) { return 'unknown' }
    $pct = [int][math]::Round(100.0 * [double]$entry.size_vram / [double]$entry.size)
    if ($pct -eq 100) { return '100% GPU' }
    if ($pct -eq 0) { return '100% CPU' }
    return "$pct% GPU / $((100 - $pct))% CPU"
}

# --------------------------------------------------------------------------
# endpoint, then inventory
# --------------------------------------------------------------------------
# One explicit endpoint: a system or environment proxy must not reroute a
# benchmark, and a redirect must not move it. Proxies are disabled for this
# process, and every request below refuses redirects.
try { [Net.WebRequest]::DefaultWebProxy = $null } catch { }

$Api = Resolve-Endpoint $Api ([bool]$AllowRemote)

if ($env:OLLAMA_HOST) {
    # Informational only: no CLI call is ever made, so OLLAMA_HOST cannot move
    # this run. Say so rather than let it be assumed.
    $cliTarget = $env:OLLAMA_HOST.Trim()
    if ($cliTarget -notmatch '^[A-Za-z][A-Za-z0-9+.-]*://') { $cliTarget = "http://$cliTarget" }
    $cliNorm = $null
    try { $cliNorm = Resolve-Endpoint $cliTarget $true } catch { $cliNorm = $null }
    if ($cliNorm -and $cliNorm -ne $Api) {
        Write-Warning ("OLLAMA_HOST=$($env:OLLAMA_HOST) is set. This script never calls the Ollama CLI, " +
            "so every request still goes to $Api. Pass -Api (plus -AllowRemote if it is not loopback) to target that host.")
    }
}

try { $null = Invoke-RestMethod -Uri "$Api/api/version" -TimeoutSec 5 -MaximumRedirection 0 }
catch { throw "Ollama is not answering on $Api. Start it with 'ollama serve' and try again." }

try {
    $installed = Get-InstalledModel
} catch {
    throw "$($_.Exception.Message)`nStopping: the model inventory must be readable before any prompt is sent."
}
if (-not $installed -or $installed.Count -eq 0) {
    throw "Ollama at $Api reported no installed models. Stopping: there is nothing to run."
}

if (-not $Prompt) { $Prompt = Read-Host 'Prompt' }
if (-not $Prompt) { throw 'No prompt given.' }

$requested = @()
if ($Model -and $Model.Count -gt 0) {
    # A PowerShell caller can pass -Model a,b; a -File caller passes one string,
    # so split elements the same way MODELS_OVERRIDE is split. Both work.
    $requested = @($Model | ForEach-Object { $_ -split '[,;\s]+' } | Where-Object { $_ })
} elseif ($env:MODELS_OVERRIDE) {
    $requested = @($env:MODELS_OVERRIDE -split '[,;\s]+' | Where-Object { $_ })
} elseif ($ListFile) {
    $requested = Read-ModelList $ListFile
} else {
    $defaultList = Join-Path $PSScriptRoot 'models.txt'
    if (Test-Path -LiteralPath $defaultList) {
        $requested = Read-ModelList 'models.txt'
    } else {
        $requested = @($installed)
        if (-not $Yes) {
            $answer = Read-Host "Run against all $($installed.Count) installed models? [Y/n]"
            if ($answer -match '^\s*(n|no)\s*$') { return }
        }
    }
}

$plan = foreach ($r in $requested) {
    $resolved = Resolve-InstalledModel $r $installed
    if ($resolved) {
        [pscustomobject]@{ Requested = $r; Name = $resolved; Installed = $true }
    } else {
        [pscustomobject]@{ Requested = $r; Name = $r; Installed = $false }
    }
}
$plan = @($plan)
if ($plan.Count -eq 0) { throw 'The model list is empty.' }

# --------------------------------------------------------------------------
# output files
# --------------------------------------------------------------------------
# A run id, not the prompt, names the files: the old scheme exposed the start of
# the prompt in every file name and could collide when two runs began in the
# same second. Timestamp is millisecond-resolution plus a random suffix, and the
# loop refuses to reuse a name.
function New-RunId {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmssfff'
    $suffix = -join (1..4 | ForEach-Object { '0123456789abcdef'[(Get-Random -Maximum 16)] })
    return "$stamp-$suffix"
}
# Every artifact of a run goes in one results/ subfolder next to the runner, so
# runs never litter the script folder.
$resultsDir = Join-Path $PSScriptRoot 'results'
try {
    New-Item -ItemType Directory -Path $resultsDir -Force -ErrorAction Stop | Out-Null
} catch {
    throw "Cannot create the results folder $resultsDir : $($_.Exception.Message)"
}
do {
    $runId = New-RunId
    $csvFile = Join-Path $resultsDir "ollama-run-$runId.csv"
    $failedFile = Join-Path $resultsDir "ollama-run-$runId-failed.txt"
    $outDir = Join-Path $resultsDir "ollama-run-$runId-outputs"
    $doneFile = Join-Path $resultsDir "ollama-run-$runId.done"
} while ((Test-Path -LiteralPath $csvFile) -or (Test-Path -LiteralPath $outDir))
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

# The prompt is kept with the run's outputs, so a result folder is
# self-describing. The CSV and the file names still never contain it; the .done
# marker keeps only the length and a fingerprint unless -LogPrompt.
[IO.File]::WriteAllText((Join-Path $outDir 'prompt.txt'), $Prompt + "`n",
    (New-Object Text.UTF8Encoding($false)))

# A short hash keeps runs comparable (same prompt, same hash).
$promptHash = [BitConverter]::ToString(
    [Security.Cryptography.SHA256]::Create().ComputeHash(
        [Text.Encoding]::UTF8.GetBytes($Prompt))).Replace('-', '').ToLowerInvariant().Substring(0, 16)

Write-Host ''
Write-Host "Run     : $runId"
Write-Host "Prompt  : $Prompt"
Write-Host "Mode    : $Mode"
Write-Host "Endpoint: $Api"
Write-Host "Models  : $($plan.Count)  (installed: $(@($plan | Where-Object Installed).Count))"
Write-Host "CSV     : $csvFile"
Write-Host "Outputs : $outDir"
Write-Host ''

# --------------------------------------------------------------------------
# run
# --------------------------------------------------------------------------
$index = 0
$succeeded = 0
$failedRuns = 0
$skipped = 0
$retained = 0
$unverified = 0
$writeFailures = 0
$stopReason = ''

function Add-Failure([string]$text) {
    # The failed list is a convenience; a write error there must not end the run.
    # If the results folder vanished during the run, recreate it first so the
    # note still lands beside the other run files.
    try {
        if (-not (Test-Path -LiteralPath $resultsDir)) {
            New-Item -ItemType Directory -Path $resultsDir -Force -ErrorAction Stop | Out-Null
        }
        Add-Content -LiteralPath $failedFile -Value $text
    } catch {
        Write-Warning "Could not append to $failedFile : $($_.Exception.Message)"
    }
}

foreach ($item in $plan) {
    $index++
    $modelName = $item.Name
    $label = "[$index/$($plan.Count)] $modelName"

    if (-not $item.Installed) {
        $skipped++
        Write-Host "$label ... NOT_INSTALLED"
        Add-Failure "$modelName  [not installed]"
        try {
            Write-Row $csvFile ([pscustomobject]@{
                run_id = $runId; run_index = $index; timestamp = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK')
                model = (Protect-Cell $modelName); requested_as = (Protect-Cell $item.Requested); status = 'not_installed'
                request_mode = $Mode
                api_endpoint = (Protect-Cell $Api)
                prompt_chars = $Prompt.Length; load_s = ''; total_s = ''; wall_s = ''
                prompt_eval_count = ''; prompt_eval_rate = ''; eval_count = ''; eval_rate = ''
                size_gib = ''; vram_gib = ''; processor = ''; context_length = ''
                parameter_size = ''; quantization = ''; response_chars = ''; thinking_chars = ''
                total_chars = ''; chars_per_second = ''
                resident_after = ''; output_path = ''; notes = 'model not installed'
            })
        } catch {
            $writeFailures++
            Add-Failure "$modelName  [row not written] $($_.Exception.Message)"
            $stopReason = "the row for $modelName could not be written ($($_.Exception.Message))"
            break
        }
        continue
    }

    $body = @{
        model      = $modelName
        stream     = $true
        keep_alive = 300   # long enough to read /api/ps, short enough to never linger
    }
    if ($Mode -eq 'Chat') {
        $body.messages = @(@{ role = 'user'; content = $Prompt })
        $requestUri = "$Api/api/chat"
    } else {
        $body.prompt = $Prompt
        $requestUri = "$Api/api/generate"
    }
    if ($NumCtx -gt 0) { $body.options = @{ num_ctx = $NumCtx } }
    $json = $body | ConvertTo-Json -Depth 6 -Compress

    $sw = [Diagnostics.Stopwatch]::StartNew()
    $response = $null
    $errorText = ''
    try {
        # Streaming with independent startup / idle / total limits: a slow model
        # producing tokens is not mistaken for a stuck one, while a silent stall
        # is detected quickly instead of waiting for the whole 3-hour ceiling.
        $response = Invoke-OllamaStream -Uri $requestUri -Json $json -Mode $Mode `
            -StartupTimeoutSec $StartupTimeoutSec -IdleTimeoutSec $IdleTimeoutSec `
            -TotalTimeoutSec $TimeoutSec -ProgressSec $ProgressSec -Label $label `
            -MinTokensPerSec $MinTokensPerSec -SlowMinSeconds $SlowMinSeconds `
            -SlowMinTokens $SlowMinTokens
    } catch {
        $errorText = Get-RequestErrorText $_
    }
    $sw.Stop()

    $residencyRead = Read-Residency
    $entry = if ($residencyRead.Ok) { Find-Loaded $modelName $residencyRead.Models } else { $null }
    $processor = if (-not $residencyRead.Ok) { 'unknown' } else { Get-ProcessorLabel $entry }
    $sizeGiB = ''
    $vramGiB = ''
    $contextLength = ''
    $paramSize = ''
    $quant = ''
    if ($entry) {
        $sizeGiB = Format-Num ([double]$entry.size / 1GB) '0.00'
        $vramGiB = Format-Num ([double]$entry.size_vram / 1GB) '0.00'
        $contextLength = [string]$entry.context_length
        $paramSize = [string]$entry.details.parameter_size
        $quant = [string]$entry.details.quantization_level
    }

    $unload = Unload-Model $modelName
    $residentValue = switch ($unload.State) {
        'gone' { 'no' }
        'still' { 'yes' }
        default { 'unknown' }
    }

    # Record a path only when a reply file actually exists. A failed request
    # produces no file, and a path to nothing is a broken reference; the
    # diagnostic belongs in notes instead.
    $outputPath = ''
    $replyError = ''
    $responseChars = 0
    $thinkingChars = 0
    $text = ''
    $thinking = ''
    if ($response) {
        if ($Mode -eq 'Chat') {
            $text = [string]$response.message.content
            $thinking = [string]$response.message.thinking
        } else {
            $text = [string]$response.response
            $thinking = [string]$response.thinking
        }
        $responseChars = $text.Length
        $thinkingChars = $thinking.Length
        $lines = @()
        if ($thinking) { $lines += '--- thinking ---'; $lines += $thinking; $lines += '' }
        if ($text) { $lines += '--- response ---'; $lines += $text }
        $target = Join-Path $outDir ("{0}-{1}.txt" -f $index, ($modelName -replace '[:/\\]', '_'))
        try {
            Set-Content -LiteralPath $target -Value $lines -Encoding UTF8
            if (Test-Path -LiteralPath $target -PathType Leaf) { $outputPath = $target }
            else { $replyError = "reply file not written: $target did not appear" }
        } catch {
            $replyError = "reply file not written: $($_.Exception.Message)"
        }
    }

    $status = if ($response) { 'ok' } else { 'error' }
    $loadS = ''
    $totalS = ''
    $promptCount = ''
    $promptRate = ''
    $evalCount = ''
    $evalRate = ''
    if ($response -and $status -eq 'ok') {
        try {
            if ($response.done -ne $true) { throw "the server did not report done=true (got '$($response.done)')" }
            $loadNs = Get-Metric $response.load_duration 'load_duration'
            $totalNs = Get-Metric $response.total_duration 'total_duration'
            $promptNs = Get-Metric $response.prompt_eval_duration 'prompt_eval_duration'
            $evalNs = Get-Metric $response.eval_duration 'eval_duration'
            $promptTokens = Get-Metric $response.prompt_eval_count 'prompt_eval_count'
            $evalTokens = Get-Metric $response.eval_count 'eval_count'
            $loadS = Format-Num (ConvertTo-Seconds $loadNs) '0.00'
            $totalS = Format-Num (ConvertTo-Seconds $totalNs) '0.00'
            $promptCount = [string][long]$promptTokens
            $evalCount = [string][long]$evalTokens
            if ($promptNs -gt 0) { $promptRate = Format-Num ($promptTokens / ($promptNs / 1e9)) '0.00' }
            if ($evalNs -gt 0) { $evalRate = Format-Num ($evalTokens / ($evalNs / 1e9)) '0.00' }
        } catch {
            # No number is invented to fill the gap: the row says it failed.
            $status = 'error'
            $errorText = "metrics rejected: $($_.Exception.Message)"
        }
    }

    # Total characters produced and the character rate over the server's whole
    # request time. Divided by the stored total_s so the sheet's own numbers
    # reproduce the rate; blank when there is no total_s.
    $totalChars = [long]$responseChars + [long]$thinkingChars
    $charsPerSecond = ''
    if ($status -eq 'ok' -and $totalS -ne '') {
        $totalSeconds = [double]$totalS
        if ($totalSeconds -gt 0) {
            $charsPerSecond = Format-Num ($totalChars / $totalSeconds) '0.00'
        }
    }

    $note = ''
    if ($status -ne 'ok') { $note = $errorText }
    if ($replyError) { $note = ($note + ' ' + $replyError).Trim() }
    if ($unload.State -eq 'still') {
        $note = ($note + ' still resident after unload').Trim()
    } elseif ($unload.State -eq 'unknown') {
        $note = ($note + ' residency could not be verified: ' + $unload.Error).Trim()
    } elseif ($unload.Error) {
        $note = ($note + ' unload request error: ' + $unload.Error).Trim()
    }

    if ($status -eq 'ok') {
        Write-Host ("{0} ... ok  load {1}s  total {2}s  {3} tok/s  {4}  resident_after={5}" -f `
            $label, $loadS, $totalS, $evalRate, $processor, $residentValue)
    } else {
        # A failed row shows why it failed, not a line of empty measurements.
        Write-Host ("{0} ... {1}  {2}  resident_after={3}" -f `
            $label, $status, (Format-ShortError $errorText), $residentValue)
    }

    try {
        Write-Row $csvFile ([pscustomobject]@{
            run_id = $runId; run_index = $index; timestamp = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK')
            model = (Protect-Cell $modelName); requested_as = (Protect-Cell $item.Requested); status = $status
            request_mode = $Mode
            api_endpoint = (Protect-Cell $Api)
            prompt_chars = $Prompt.Length; load_s = $loadS; total_s = $totalS
            wall_s = Format-Num $sw.Elapsed.TotalSeconds '0.00'
            prompt_eval_count = $promptCount; prompt_eval_rate = $promptRate
            eval_count = $evalCount; eval_rate = $evalRate
            size_gib = $sizeGiB; vram_gib = $vramGiB; processor = (Protect-Cell $processor)
            context_length = $contextLength; parameter_size = (Protect-Cell $paramSize)
            quantization = (Protect-Cell $quant)
            response_chars = $responseChars; thinking_chars = $thinkingChars
            total_chars = $totalChars; chars_per_second = $charsPerSecond
            resident_after = $residentValue; output_path = (Protect-Cell $outputPath); notes = (Protect-Cell $note)
        })
    } catch {
        # A missing row would make a truncated run look complete. Stop here.
        $writeFailures++
        Add-Failure "$modelName  [row not written] $($_.Exception.Message)"
        $stopReason = "the row for $modelName could not be written ($($_.Exception.Message))"
        break
    }

    if ($status -eq 'ok') {
        $succeeded++
    } else {
        $failedRuns++
        Add-Failure "$modelName  [error] $errorText"
    }
    if ($unload.State -eq 'still') {
        $retained++
        Add-Failure "$modelName  [still resident after unload]"
    }
    if ($unload.State -eq 'unknown') {
        $unverified++
        Add-Failure "$modelName  [residency unverified] $($unload.Error)"
    }

    # A model still in memory would share the machine with the next one, so every
    # following row would be measuring the wrong thing. Stop rather than continue.
    if ($unload.State -ne 'gone') {
        $stopReason = if ($unload.State -eq 'still') {
            "$modelName stayed resident after unload"
        } else {
            "the unload of $modelName could not be verified: $($unload.Error)"
        }
        break
    }
}

# --------------------------------------------------------------------------
# finish
# --------------------------------------------------------------------------
$stopped = [bool]$stopReason
$rowsWritten = $index - $writeFailures
$problems = $failedRuns + $retained + $unverified + $writeFailures

# Three verdicts, not two. Reaching every model is not the same as every model
# succeeding, so "finished with errors" gets its own headline. The counts lead,
# and the same line goes to the console and the .done marker.
$verdict = if ($stopped) { 'RUN STOPPED EARLY' }
           elseif ($problems -gt 0) { 'FINISHED WITH ERRORS' }
           else { 'ALL MODELS COMPLETE' }
$headline = "$succeeded succeeded, $failedRuns failed, $skipped skipped - $verdict"

$summary = @(
    $headline
    "Verdict: $verdict"
    "Run: $runId"
    "Endpoint: $Api"
    "Request mode: $Mode"
    "Prompt chars: $($Prompt.Length)"
    "Prompt sha256: $promptHash"
    "Spreadsheet: $csvFile"
    "Models in list: $($plan.Count)"
    "Models reached: $index"
    "Rows written: $rowsWritten"
    "Succeeded: $succeeded"
    "Failed runs: $failedRuns"
    "Still resident: $retained"
    "Residency unverified: $unverified"
    "Rows not written: $writeFailures"
    "Skipped, not installed: $skipped"
    "Output folder: $outDir"
)
if ($stopped) { $summary += "Stop reason: $stopReason" }
if ($LogPrompt) { $summary += "Prompt: $Prompt" }
# BOM-free UTF-8: the headline must be byte-identical to the console line, and
# Set-Content -Encoding UTF8 writes a BOM on Windows PowerShell 5.1.
# The .done marker is the proof the run finished. If the results folder vanished
# during the run, recreate it; if the marker still cannot be written, say so
# plainly and exit 1 rather than crashing with an unhandled exception.
$doneWritten = $true
$doneError = ''
try {
    if (-not (Test-Path -LiteralPath $resultsDir)) {
        New-Item -ItemType Directory -Path $resultsDir -Force -ErrorAction Stop | Out-Null
    }
    [IO.File]::WriteAllLines($doneFile, $summary, (New-Object Text.UTF8Encoding($false)))
} catch {
    $doneWritten = $false
    $doneError = $_.Exception.Message
    Write-Warning "Could not write the done marker $doneFile : $doneError"
}

Write-Host ''
Write-Host $headline
Write-Host "Run         : $runId"
Write-Host "Mode        : $Mode"
Write-Host "Endpoint    : $Api"
Write-Host "Spreadsheet : $csvFile"
if ($doneWritten) { Write-Host "Done marker : $doneFile" }
else { Write-Host "Done marker : NOT WRITTEN ($doneError)" }
Write-Host "Reached     : $index of $($plan.Count)"
Write-Host "Rows written: $rowsWritten"
Write-Host "Succeeded   : $succeeded"
Write-Host "Failed runs : $failedRuns"
Write-Host "Resident    : $retained"
Write-Host "Unverified  : $unverified"
Write-Host "Not written : $writeFailures"
Write-Host "Skipped     : $skipped"
if ($stopped) { Write-Host "Stopped     : $stopReason" }
if (-not $LogPrompt) { Write-Host "Prompt text : saved in $(Join-Path $outDir 'prompt.txt') (use -LogPrompt to also put it in .done)" }
if (Test-Path -LiteralPath $failedFile) { Write-Host "Failed list : $failedFile" }

# 1 = anything other than a complete, verified run: an inference error, a model
# still resident, an unverifiable unload, a row that did not reach the CSV, a
# .done marker that could not be written, or a run cut short for one of those reasons.
if ($problems -gt 0 -or $stopped -or -not $doneWritten) { exit 1 }
exit 0
