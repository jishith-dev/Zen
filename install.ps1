[CmdletBinding(PositionalBinding = $false)]
param(
  [Parameter(Position = 0)]
  [ValidatePattern("^[^-]")]
  [string]$Branch,
  [string]$Tag,
  [string]$Prefix,
  [switch]$Force,
  [switch]$Yes,
  [switch]$NoRcEdit,
  [Alias("h")]
  [switch]$Help
)
$ErrorActionPreference = "Stop"

if ($Help) {
  Write-Host @'
Usage:
  irm https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1 | iex
  & ([scriptblock]::Create((irm https://raw.githubusercontent.com/Jishith-dev/Zen/main/install.ps1))) [options]
  .\install.ps1 [options]

Options:
  -Tag <tag>       Git tag to install (default: latest release tag)
  -Branch <name>   Install from a branch instead of a tag (unpinned, no VERSION check)
  -Prefix <dir>    Install prefix; zen is placed in <dir>\bin (default: $HOME\.local)
  -Force           Reinstall even if the target ref is already installed
  -Yes, -y         Accepted for parity with install.sh (this script always assumes yes)
  -NoRcEdit        Do not modify PATH or shell rc files
  -Help, -h        Show this help text

Env vars:
  ZEN_REPO          Override the git repository URL
  ZEN_INSTALL_DIR   Override the install directory (default: $HOME\.zen)
  ZEN_PREFIX        Same as -Prefix
  ZEN_REF           Same as -Tag
'@
  return
}

if ($Tag -and $Branch) { throw "Use either -Tag or -Branch, not both." }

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

$shArgs = @("-y")
if ($Tag) { $shArgs += "--tag", $Tag }
if ($Branch) { $shArgs += "--branch", $Branch }
if ($Force) { $shArgs += "--force" }
if ($NoRcEdit) { $shArgs += "--no-rc-edit" }

if (-not $Prefix) { $Prefix = $env:ZEN_PREFIX }
if ($Prefix) {
  # install.sh needs a Unix-style path (/c/...), because ':' separates PATH entries
  $full = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Prefix)
  $cygpath = Join-Path (Split-Path (Split-Path $bash)) "usr\bin\cygpath.exe"
  $shArgs += "--prefix", (& $cygpath -u $full.TrimEnd('\'))
}

$ref = if ($Branch) { $Branch } else { "main" }
$script = Join-Path ([IO.Path]::GetTempPath()) "zen-install-$PID.sh"
try {
  Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/Jishith-dev/Zen/$ref/install.sh" -OutFile $script
  & $bash -l $script @shArgs
  if ($LASTEXITCODE -ne 0) { throw "Zen install failed. See the messages above." }
} finally {
  Remove-Item $script -Force -ErrorAction SilentlyContinue
}
Write-Host "Done. Open a new terminal and run: zen --version"