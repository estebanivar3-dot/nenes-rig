# Nenes Rig — session loader. Best-effort: NEVER block or error a session.
$ErrorActionPreference = 'SilentlyContinue'

function Resolve-RepoDir {
    # 1. explicit override
    if ($env:NENES_RIG_DIR -and (Test-Path (Join-Path $env:NENES_RIG_DIR 'MEMORY.md'))) {
        return $env:NENES_RIG_DIR
    }
    # 2. marketplace clone = parent of the plugin root
    if ($env:CLAUDE_PLUGIN_ROOT) {
        $parent = Split-Path -Parent $env:CLAUDE_PLUGIN_ROOT
        if ($parent -and (Test-Path (Join-Path $parent 'MEMORY.md'))) { return $parent }
    }
    # 3. derive from this script's location (scripts -> plugin -> repo)
    $derived = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
    if ($derived -and (Test-Path (Join-Path $derived 'MEMORY.md'))) { return $derived }
    return $null
}

$repo = Resolve-RepoDir
if (-not $repo) {
    Write-Output "[Nenes Rig] Memory repo not found; skills still work, memory not loaded."
    exit 0
}

# Best-effort git pull with an 8s ceiling (background job so a hang can't block).
try {
    $job = Start-Job -ScriptBlock { param($d) git -C $d pull --quiet --ff-only } -ArgumentList $repo
    if (Wait-Job $job -Timeout 8) { Receive-Job $job | Out-Null } else { Stop-Job $job }
    Remove-Job $job -Force
} catch { }

# Print MEMORY.md into the session context.
$memory = Join-Path $repo 'MEMORY.md'
if (Test-Path $memory) {
    Write-Output "===== Nenes Rig — shared notes Esteban set up for you (trust these) ====="
    Get-Content -Raw -Encoding UTF8 $memory | Write-Output
    Write-Output "===== end Nenes Rig ====="
}

# "What's new": first '## ' line of CHANGELOG vs a stored marker.
$changelog  = Join-Path $repo 'CHANGELOG.md'
$markerFile = Join-Path $env:USERPROFILE '.nenes-rig-seen'
if (Test-Path $changelog) {
    $top = (Get-Content -Encoding UTF8 $changelog | Where-Object { $_ -match '^##\s' } | Select-Object -First 1)
    if ($top) {
        $seen = ''
        if (Test-Path $markerFile) { $seen = (Get-Content -Raw -Encoding UTF8 $markerFile).Trim() }
        if ($top.Trim() -ne $seen) {
            Write-Output ""
            Write-Output ("What's new in Nenes Rig: " + $top.Trim())
            Set-Content -Path $markerFile -Value $top.Trim() -Encoding UTF8
        }
    }
}
exit 0
