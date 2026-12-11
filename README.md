# BigData Spark Complete Setup

A repeatable local Apache Spark + PySpark environment for Windows 10/11 x64, designed for students who need a consistent practical-lab setup.

## Quick start

Requirements: Windows 10/11 x64, Git, PowerShell, and internet access. winget (Windows App Installer) is used to install Python/Java automatically when they are missing; it is not required if both prerequisites are already installed.

Open PowerShell and run:

```powershell
git clone https://github.com/teva-12/BigData-Spark-Complete-Setup.git
cd BigData-Spark-Complete-Setup
.\setup.bat
```

The setup installs Python 3.14 and Eclipse Temurin JDK 17 through winget when missing (or uses manually installed prerequisites), creates a project-local `.venv`, installs pinned PySpark/Jupyter dependencies, registers a Jupyter kernel, and runs RDD, DataFrame, and Spark SQL checks. If Python or Java was just installed and is not visible yet, close PowerShell, open a new window, and rerun `setup.bat`.

Run `verify.bat` any time to validate the project environment. Start Jupyter Lab with:

```powershell
.\.venv\Scripts\Activate.ps1
jupyter lab
```

Choose the **Python (BigData Spark)** kernel and start with `notebooks/00-environment-test.ipynb`.

## Isolation and version policy

All Python packages are installed inside this repository's `.venv`; the setup does not modify another Python environment. It does not change system-wide Python or Java versions. If an existing `.venv` uses a different Python version, setup stops instead of deleting or replacing it. The pinned baseline is Python 3.14, Java 17, and PySpark 4.2.0.

## Important Windows note

This is a local Spark learning setup, not a Hadoop cluster. Apache does not publish official Windows `winutils.exe` binaries. This project does not bundle or silently download third-party EXE/DLL files. Some Hadoop-backed filesystem operations on Windows may require native helpers; see `docs/WINDOWS-INSTALLATION.md`. Prefer WSL2/Linux or a maintained container if your coursework requires Hadoop-native filesystem behavior.

See `docs/TROUBLESHOOTING.md` for common issues. `cleanup.bat` removes only this repository's local `.venv` and generated output folders; it does not uninstall system software.

## License

MIT. See `LICENSE`.
