$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "[1/4] Checking system..."
& "$PSScriptRoot\check-system.ps1"

Write-Host "[2/4] Installing/checking prerequisites..."
& "$PSScriptRoot\install-prerequisites.ps1"

Write-Host "[3/4] Creating virtual environment and installing packages..."
if (-not (Test-Path "$root\.venv")) {
  & py -3.12 -m venv "$root\.venv"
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
