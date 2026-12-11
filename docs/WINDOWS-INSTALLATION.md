# Windows installation

Run `setup.bat` from the repository root. If Python 3.14 or Eclipse Temurin JDK 17 is missing, setup uses winget to install it. If both are already installed, winget is not required. Setup then creates a local `.venv`, installs dependencies, registers a Jupyter kernel, and tests Spark RDD, DataFrame, and SQL operations.

## Manual prerequisites
If winget is unavailable:
1. Install 64-bit Python 3.14 from https://www.python.org/downloads/ and enable the Python launcher.
2. Install Eclipse Temurin JDK 17 from https://adoptium.net/temurin/releases/?version=17.
3. Open a new PowerShell window and rerun `setup.bat`. The setup script will use these installed prerequisites without requiring winget.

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
This repository configures Spark local mode, not a Hadoop cluster. Apache does not publish official Windows `winutils.exe` binaries. This project deliberately does not ship or silently download third-party EXE/DLL files. Some Hadoop filesystem operations on Windows may require native helpers. This project does not provide or download them. If you already obtained a compatible, trusted helper build and placed its files (including `winutils.exe` and the required DLLs) in `C:\hadoop\bin`, the notebooks automatically set `HADOOP_HOME` to `C:\hadoop` and add `C:\hadoop\bin` to the process PATH when that folder exists. Alternatively, set them in PowerShell before launching Jupyter:

```powershell
$env:HADOOP_HOME = "C:\hadoop"
$env:PATH = "C:\hadoop\bin;$env:PATH"
jupyter lab
```

Do not download binaries from untrusted sources. Prefer WSL2/Linux or a maintained container when your coursework requires Hadoop-native filesystem behavior.
