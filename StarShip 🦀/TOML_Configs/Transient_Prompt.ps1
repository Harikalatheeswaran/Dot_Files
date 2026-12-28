<#
.SYNOPSIS
    Turns on the Starship "transient prompt" in PowerShell: after you press Enter, the big
    multi-line prompt of the finished command shrinks to one short line.

.DESCRIPTION
    Adds two small blocks to your PowerShell profile (a backup is made first):
      1. BEFORE the Starship init line: a function telling Starship what the short prompt looks like
      2. AFTER  the Starship init line: the Enable-TransientPrompt command
    Run it again and nothing changes (it never adds the blocks twice).
    Run it with -Remove to take both blocks out again.

.PARAMETER ProfilePath
    The profile file to change. Default: your normal PowerShell profile ($PROFILE).
    Use another path to try it out safely on a copy.

.PARAMETER Remove
    Remove the blocks instead of adding them.

.EXAMPLE
    .\Transient_Prompt.ps1
.EXAMPLE
    .\Transient_Prompt.ps1 -Remove
.EXAMPLE
    .\Transient_Prompt.ps1 -ProfilePath "$HOME\test_profile.ps1"

.NOTES
    Needs Starship already set up (the profile must contain the "starship init powershell" line).
    Open a NEW terminal afterwards. Works in Windows PowerShell 5.1 and PowerShell 7.
#>
[CmdletBinding()]
param(
    [string]$ProfilePath = $PROFILE,
    [switch]$Remove
)

$ErrorActionPreference = 'Stop'

$beginPre  = '# >>> starship transient prompt: short prompt text >>>'
$endPre    = '# <<< starship transient prompt: short prompt text <<<'
$beginPost = '# >>> starship transient prompt: switch on >>>'
$endPost   = '# <<< starship transient prompt: switch on <<<'

if (-not (Test-Path -LiteralPath $ProfilePath)) {
    throw "Profile not found: $ProfilePath. Set up Starship first (it creates this file), then run this again."
}

# Read the file and remember its encoding so it can be saved back the same way
$reader = New-Object System.IO.StreamReader($ProfilePath, [System.Text.Encoding]::Default, $true)
try {
    $text = $reader.ReadToEnd()
    $encoding = $reader.CurrentEncoding
} finally {
    $reader.Dispose()
}
$lines = @($text -split "`r?`n")
if ($lines.Count -gt 0 -and $lines[-1] -eq '') { $lines = @($lines | Select-Object -SkipLast 1) }

function Remove-Block($lines, $begin, $end) {
    $out = New-Object System.Collections.Generic.List[string]
    $skipping = $false
    foreach ($l in $lines) {
        if ($l.Trim() -eq $begin) { $skipping = $true; continue }
        if ($skipping) { if ($l.Trim() -eq $end) { $skipping = $false }; continue }
        $out.Add($l)
    }
    return $out.ToArray()
}

$hasBlocks = ($lines | Where-Object { $_.Trim() -eq $beginPre -or $_.Trim() -eq $beginPost }).Count -gt 0

if ($Remove) {
    if (-not $hasBlocks) { Write-Host 'Nothing to remove: the transient prompt blocks are not in this profile.'; return }
    $new = Remove-Block (Remove-Block $lines $beginPre $endPre) $beginPost $endPost
    $message = 'Removed. Open a new terminal to see the normal prompt again.'
} else {
    if ($hasBlocks) { Write-Host 'Already set up: the transient prompt blocks are in this profile. Nothing changed.'; return }
    $initIndex = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*[^#]*starship\s+init\s+powershell') { $initIndex = $i; break }
    }
    if ($initIndex -lt 0) {
        throw "No 'starship init powershell' line found in $ProfilePath. Set up Starship first (see StarShip_Setup.md)."
    }
    $pre  = @($beginPre,  'function Invoke-Starship-TransientFunction { &starship module character }', $endPre)
    $post = @($beginPost, 'Enable-TransientPrompt', $endPost)
    $new = @()
    if ($initIndex -gt 0) { $new += $lines[0..($initIndex - 1)] }
    $new += $pre
    $new += $lines[$initIndex]
    $new += $post
    if ($initIndex -lt $lines.Count - 1) { $new += $lines[($initIndex + 1)..($lines.Count - 1)] }
    $message = 'Done. Open a NEW terminal: after you press Enter, old prompts shrink to a single line.'
}

$backup = "$ProfilePath.bak_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
Copy-Item -LiteralPath $ProfilePath -Destination $backup
[System.IO.File]::WriteAllText($ProfilePath, (($new -join "`r`n") + "`r`n"), $encoding)

Write-Host $message
Write-Host "Backup of the old profile: $backup"
