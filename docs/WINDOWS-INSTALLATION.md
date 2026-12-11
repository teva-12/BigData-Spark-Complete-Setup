# Windows installation

Run `setup.bat` from the repository root. It uses winget to install Python 3.12 and Eclipse Temurin JDK 17, creates a local `.venv`, installs dependencies, registers a Jupyter kernel, and tests Spark RDD, DataFrame, and SQL operations.

## Manual prerequisites
If winget is unavailable:
1. Install 64-bit Python 3.12 from https://www.python.org/downloads/ and enable the Python launcher.
2. Install Eclipse Temurin JDK 17 from https://adoptium.net/temurin/releases/?version=17.
3. Open a new PowerShell window and rerun `setup.bat`.

## Launch Jupyter
```powershell
.\.venv\Scripts\Activate.ps1
jupyter lab
```
If activation is blocked, run:
```powershell
.\.venv\Scripts\python.exe -m jupyter lab
```
In Jupyter, choose the **Python (BigData Spark)** kernel. Start with `notebooks/00-environment-test.ipynb`.

## Environment isolation
Python packages are installed only in this repository's `.venv`. Setup does not replace system Python or Java. If an existing `.venv` was created with a different Python version, setup stops safely. Run `cleanup.bat` only from this repository folder if you intend to remove that local environment.

## Hadoop on Windows
This repository configures Spark local mode, not a Hadoop cluster. Apache does not publish official Windows `winutils.exe` binaries. This project deliberately does not ship or silently download third-party EXE/DLL files. Some Hadoop filesystem operations on Windows may require native helpers. Prefer WSL2/Linux or a maintained container when your coursework requires those behaviors. If an instructor mandates a specific Windows build, obtain it from a trusted maintainer and verify its provenance and checksum.
