# Nenes Rig — one-time setup. Run once on her machine (Esteban can run it for her).
param([string]$VaultPath)

if (-not $VaultPath) {
    $VaultPath = Read-Host "Full path to her Obsidian vault (e.g. C:\Users\Name\Documents\Vault)"
}
$VaultPath = $VaultPath.TrimEnd('\')
if (-not (Test-Path $VaultPath)) {
    Write-Host "Vault path not found: $VaultPath" -ForegroundColor Red
    exit 1
}

# Persist HER_VAULT for the user (new terminals pick it up).
setx HER_VAULT "$VaultPath" | Out-Null
Write-Host "Set HER_VAULT = $VaultPath  (restart the terminal for it to take effect)" -ForegroundColor Green

# Ensure the screenshots folder /ss reads from exists.
$shots = Join-Path $env:USERPROFILE 'Pictures\Screenshots'
if (-not (Test-Path $shots)) { New-Item -ItemType Directory -Path $shots -Force | Out-Null }
Write-Host "Screenshots folder ready: $shots" -ForegroundColor Green

Write-Host ""
Write-Host "Next, in Claude Code run:" -ForegroundColor Cyan
Write-Host "  claude plugin marketplace add estebanivar3-dot/nenes-rig"
Write-Host "  claude plugin install nenes-rig@nenes"
Write-Host "Then restart Claude Code. You're done." -ForegroundColor Cyan
