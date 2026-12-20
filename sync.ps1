# sync.ps1 — สคริปต์ซิงก์ Antigravity <-> GitHub บน Windows (1 คลิก)
param([string]$Message = "sync: update context & projects from Antigravity")

# Keep Continue so PowerShell 5.1 does not abort on git's normal stderr progress output; we check $LASTEXITCODE explicitly.
$ErrorActionPreference = "Continue"
Set-Location -LiteralPath $PSScriptRoot

# Refresh PATH so Git & GitHub CLI resolve even in fresh Explorer sessions
$env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")
foreach ($p in @("$env:LOCALAPPDATA\Programs\Git\cmd", "C:\Program Files\Git\cmd", "C:\Program Files\GitHub CLI", "$env:LOCALAPPDATA\Programs\GitHub CLI\bin")) {
  if ((Test-Path $p) -and ($env:Path -notlike "*$p*")) {
    $env:Path = "$p;$env:Path"
  }
}

Write-Host ">>> 1/3 Pulling latest changes from GitHub..." -ForegroundColor Cyan
git pull --rebase --autostash origin main
if ($LASTEXITCODE -ne 0) {
  Write-Host "ERROR: git pull --rebase failed. Please resolve conflicts before pushing." -ForegroundColor Red
  exit $LASTEXITCODE
}

Write-Host ">>> 2/3 Staging & committing local updates..." -ForegroundColor Yellow
git add .
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  git commit -m $Message
  if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: git commit failed." -ForegroundColor Red
    exit $LASTEXITCODE
  }
  Write-Host ">>> 3/3 Pushing to GitHub..." -ForegroundColor Green
  git push origin main
  if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: git push failed." -ForegroundColor Red
    exit $LASTEXITCODE
  }
  Write-Host "Sync Complete! Every device & Gemini can now see the latest state." -ForegroundColor Green
} else {
  $ahead = (git rev-list --count origin/main..HEAD 2>$null)
  if ([int]$ahead -gt 0) {
    Write-Host ">>> 3/3 Pushing $ahead unpushed commit(s) to GitHub..." -ForegroundColor Green
    git push origin main
    if ($LASTEXITCODE -ne 0) {
      Write-Host "ERROR: git push failed." -ForegroundColor Red
      exit $LASTEXITCODE
    }
    Write-Host "Sync Complete!" -ForegroundColor Green
  } else {
    Write-Host "Everything is already up to date!" -ForegroundColor Green
  }
}
