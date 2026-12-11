# Complete Windows installation and run guide

This guide walks through downloading the project, installing its prerequisites, verifying Spark, opening the practical notebooks, and starting the project again later.

## 1. System requirements

- Windows 10/11, 64-bit.
- Internet connection for the initial download and package installation.
- PowerShell (included with Windows).
- Git is optional; it is only needed for cloning. Download ZIP works without Git.

Project versions:
- Python 3.14 (64-bit)
- Eclipse Temurin JDK 17
- PySpark 4.2.0
- JupyterLab 4.4.10

You do not need to download Apache Spark separately. The PySpark package installed by the setup provides the local Spark runtime used by these notebooks.

## 2. Download the repository

### Method A: Download ZIP

1. Visit https://github.com/teva-12/BigData-Spark-Complete-Setup.
2. Click **Code**, then **Download ZIP**.
3. Wait for the ZIP file to download.
4. Right-click the ZIP and choose **Extract All**.
5. Open the extracted `BigData-Spark-Complete-Setup` folder.

### Method B: Git clone

1. Install Git for Windows if it is not already installed: https://git-scm.com/downloads/win.
2. Open PowerShell in the location where you want to save the project.
3. Run:

```powershell
git clone https://github.com/teva-12/BigData-Spark-Complete-Setup.git
cd BigData-Spark-Complete-Setup
```

For the ZIP method, open PowerShell in the extracted project folder before continuing.

## 3. Install prerequisites and configure the project

Open PowerShell in the project root (the folder containing `setup.bat`) and run:

```powershell
.\\setup.bat
```

You can alternatively double-click `setup.bat` in File Explorer.

The script checks the system and prerequisites. If Python 3.14 or Java 17 is missing, it attempts to install the missing prerequisite using `winget`. If both are already installed and available, winget is not required.

The script then creates a local `.venv`, installs the pinned packages from `config/requirements.txt`, registers the **Python (BigData Spark)** Jupyter kernel, and runs Spark smoke tests for RDD, DataFrame, and Spark SQL.

### If setup installs Python or Java but cannot find it

Windows may not refresh PATH in a terminal that was already open. Close that PowerShell window, open a new one, navigate back to the project folder, and run `.\\setup.bat` again.

### If winget is unavailable

Install both prerequisites manually:

1. Python 3.14 64-bit: https://www.python.org/downloads/. Enable the Python launcher during installation.
2. Eclipse Temurin JDK 17: https://adoptium.net/temurin/releases/?version=17.
3. Open a new PowerShell window and confirm that the Python launcher and Java are available:

```powershell
py -3.14 --version
java -version
```

Python should report 3.14.x and Java should report 17.x. Return to the project folder and run `.\\setup.bat` again.

## 4. Verify the installation

In the project root, run:

```powershell
.\\verify.bat
```

The verification checks the project virtual environment, Python and Java versions, and a small Spark job using RDD, DataFrame, and Spark SQL. A successful run ends with:

```text
Verification passed.
```

If it fails, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

## 5. Launch JupyterLab

From the project root, run:

```powershell
.\\.venv\\Scripts\\python.exe -m jupyter lab
```

JupyterLab opens in your default browser. If it does not open automatically, copy the local URL printed in PowerShell into your browser.

In JupyterLab:

1. Open the `notebooks` folder.
2. Open `00-environment-test.ipynb` first.
3. If prompted, select the **Python (BigData Spark)** kernel.
4. Run cells from top to bottom.
5. Then open and run the practical notebooks in order:
   - `01-rdd.ipynb`
   - `02-dataframes.ipynb`
   - `03-spark-sql.ipynb`

Do not create multiple Spark sessions in the same notebook kernel unless the notebook specifically instructs you to do so. If a kernel becomes unresponsive, use **Kernel → Restart Kernel** and run the notebook cells again from the beginning.

To stop JupyterLab, focus the PowerShell window running the server and press **Ctrl+C**.

## 6. Run the project on future days

Installation is a one-time step. Whenever you want to continue working:

1. Open PowerShell.
2. Change directory to the project folder.
3. Run:

```powershell
.\\.venv\\Scripts\\python.exe -m jupyter lab
```

Run `.\\verify.bat` whenever you want to test the installation again.

## 7. Environment isolation

All Python packages are installed in this repository's `.venv`. The setup does not replace the computer's system-wide Python or Java. If an existing `.venv` was created with a different Python version, setup stops instead of silently deleting or replacing it.

If you intentionally want to remove this project's local environment and generated Spark output, run `cleanup.bat` from the project folder. It does not uninstall Python or Java.

## 8. Hadoop-related Windows note

This project configures Spark in local mode; it is not a Hadoop cluster installation. Apache does not publish official Windows `winutils.exe` binaries. The repository intentionally does not bundle or silently download third-party EXE/DLL files.

Some Hadoop-backed filesystem operations on Windows may require compatible native helper files. If you already have a trusted compatible build in `C:\\hadoop\\bin`, the notebooks automatically set `HADOOP_HOME=C:\\hadoop` and add `C:\\hadoop\\bin` to the process PATH when that folder exists. Do not download executable or DLL files from untrusted sources. Prefer WSL2/Linux or a maintained container if the course specifically requires Hadoop-native filesystem behavior.

## 9. Troubleshooting

If any step fails, read [TROUBLESHOOTING.md](TROUBLESHOOTING.md) and [FAQ.md](FAQ.md). When asking for help, include the complete error message and say which step you were running.
