$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "[1/4] Checking system..."
& "$PSScriptRoot\check-system.ps1"

Write-Host "[2/4] Installing/checking prerequisites..."
& "$PSScriptRoot\install-prerequisites.ps1"

try {
  & py -3.14 -c "import sys; assert sys.version_info[:2] == (3, 14)" 2>$null
  if ($LASTEXITCODE -ne 0) { throw "Python 3.14 launcher check failed." }
} catch {
  throw "Python 3.14 was installed or is not visible in this terminal. Close this window, open a new PowerShell window, and run setup.bat again."
}
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
  throw "Java is not visible in this terminal. Open a new PowerShell window and run setup.bat again."
}

$python = "$root\.venv\Scripts\python.exe"
if (Test-Path $python) {
  $existingVersion = & $python -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
  if ($LASTEXITCODE -ne 0) { throw "Existing .venv is damaged. Review it, then run cleanup.bat before retrying." }
  if ($existingVersion.Trim() -ne "3.14") {
    throw "Existing .venv uses Python $existingVersion, but this repository requires Python 3.14. To avoid overwriting your environment, run cleanup.bat (it removes only this repository's .venv/output) and retry."
  }
} else {
  Write-Host "[3/4] Creating virtual environment and installing packages..."
  & py -3.14 -m venv "$root\.venv"
  if ($LASTEXITCODE -ne 0) { throw "Could not create .venv." }
}
$python = "$root\.venv\Scripts\python.exe"
& $python -m pip install --upgrade pip
if ($LASTEXITCODE -ne 0) { throw "pip upgrade failed." }
& $python -m pip install -r "$root\config\requirements.txt"
if ($LASTEXITCODE -ne 0) { throw "Package installation failed." }
& $python -m ipykernel install --user --name bigdata-spark-setup --display-name "Python (BigData Spark)"
if ($LASTEXITCODE -ne 0) { throw "Jupyter kernel registration failed." }

Write-Host "[4/4] Verifying Spark..."
& "$PSScriptRoot\verify.ps1"
if ($LASTEXITCODE -ne 0) { throw "Spark verification failed. Read docs/TROUBLESHOOTING.md." }
Write-Host "All setup steps completed." -ForegroundColor Green
