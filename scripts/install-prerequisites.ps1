$ErrorActionPreference = "Stop"
$winget = Get-Command winget -ErrorAction SilentlyContinue

$pythonOk = $false
try {
  $v = & py -3.14 -c "import sys; print(sys.version_info.major, sys.version_info.minor)" 2>$null
  if ($LASTEXITCODE -eq 0 -and $v -match "^3 14") { $pythonOk = $true }
} catch {}
if (-not $pythonOk) {
  if (-not $winget) { throw "Python 3.14 is missing and winget is unavailable. Install 64-bit Python 3.14 manually, enable the Python launcher, reopen PowerShell, and rerun setup.bat." }
  Write-Host "Installing Python 3.14..."
  & winget install --id Python.Python.3.14 --exact --silent --accept-package-agreements --accept-source-agreements
  if ($LASTEXITCODE -ne 0) { throw "Python installation failed. Install 64-bit Python 3.14 from python.org and retry." }
}

$javaOk = $false
try {
  if (Get-Command java -ErrorAction SilentlyContinue) {
    $j = (& java -version 2>&1 | Out-String)
    if ($j -match 'version "17\.') { $javaOk = $true }
  }
} catch {}
if (-not $javaOk) {
  if (-not $winget) { throw "Java 17 is missing and winget is unavailable. Install Eclipse Temurin JDK 17 manually, reopen PowerShell, and rerun setup.bat." }
  Write-Host "Installing Eclipse Temurin JDK 17..."
  & winget install --id EclipseAdoptium.Temurin.17.JDK --exact --silent --accept-package-agreements --accept-source-agreements
  if ($LASTEXITCODE -ne 0) { throw "JDK installation failed. Install Temurin JDK 17 and retry." }
}
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
  throw "Java is not visible in this terminal. Open a new PowerShell window and rerun setup.bat."
}
$javaText = (& java -version 2>&1 | Out-String)
if ($javaText -notmatch 'version "17\.') { throw "Java 17 is required. Detected: $javaText" }
Write-Host "Python 3.14 and Java 17 are available." -ForegroundColor Green
