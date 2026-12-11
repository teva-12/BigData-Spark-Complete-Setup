# BigData Spark Complete Setup

A repeatable local Apache Spark + PySpark environment for Windows 10/11.

## Quick start

Requirements: Windows 10/11 x64, Git, PowerShell, internet, and winget (Windows App Installer).

```powershell
git clone https://github.com/teva-12/BigData-Spark-Complete-Setup.git
cd BigData-Spark-Complete-Setup
.\setup.bat
```

The setup installs Python 3.12 and Eclipse Temurin JDK 17 when missing, creates a project-local `.venv`, installs pinned PySpark/Jupyter dependencies, registers a Jupyter kernel, and runs an RDD/DataFrame/SQL smoke test.

Run `verify.bat` any time to validate the environment. Start Jupyter with:

```powershell
.\.venv\Scripts\Activate.ps1
jupyter lab
```

Start with `notebooks/00-environment-test.ipynb`.

## Important Windows note

This is a local Spark learning setup, not a Hadoop cluster. Apache does not publish official Windows `winutils.exe` binaries. This project does not bundle or silently download third-party EXE/DLL files. Some Hadoop-backed filesystem operations on Windows may require native helpers; see `docs/WINDOWS-INSTALLATION.md` and prefer WSL2/Linux or a maintained container when those are required.

See `docs/TROUBLESHOOTING.md` for common issues. `cleanup.bat` removes only the local virtual environment and generated project output; it does not uninstall system software.

## License
MIT. See `LICENSE`.