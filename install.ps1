param([string]$Branch = "main")
$ErrorActionPreference = "Stop"

function Find-GitBash {
  @("$env:ProgramFiles\Git\bin\bash.exe", "$env:LOCALAPPDATA\Programs\Git\bin\bash.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
}

$bash = Find-GitBash
if (-not $bash) {
  if (Get-Command winget -ErrorAction SilentlyContinue) {
    winget install --id Git.Git -e --silent --source winget --accept-source-agreements --accept-package-agreements
    $bash = Find-GitBash
  }
  if (-not $bash) {
    throw "Could not install Git automatically. Install Git for Windows from https://git-scm.com/download/win and run this again."
  }
}

$extra = if ($Branch -ne "main") { "--branch $Branch " } else { "" }
& $bash -lc "curl -fsSL https://raw.githubusercontent.com/Jishith-dev/Zen/$Branch/install.sh | bash -s -- ${extra}-y"
if ($LASTEXITCODE -ne 0) { throw "Zen install failed. See the messages above." }
Write-Host "Done. Open a new terminal and run: zen --version"
