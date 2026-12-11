$ErrorActionPreference = "Stop"
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "OS: $($os.Caption)"
Write-Host "Architecture: $env:PROCESSOR_ARCHITECTURE"
if (-not [Environment]::Is64BitOperatingSystem) { throw "64-bit Windows is required." }
if ($os.Caption -notmatch "Windows 10|Windows 11") { Write-Warning "This project targets Windows 10/11." }
$drive = Get-PSDrive -Name (Get-Location).Drive.Name -ErrorAction SilentlyContinue
if ($drive -and $drive.Free -lt 3GB) { throw "At least 3 GB free disk space is recommended." }
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  throw "winget is required. Install/update App Installer from Microsoft Store, then retry."
}
Write-Host "System checks passed." -ForegroundColor Green
