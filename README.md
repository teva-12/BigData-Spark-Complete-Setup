# BigData Spark Complete Setup

A repeatable local Apache Spark + PySpark environment for Windows 10/11 x64, designed for students preparing for Big Data practical labs.

## What you need

- Windows 10 or 11 (64-bit).
- Internet connection during setup.
- Git (only if you use the Git clone method below).
- PowerShell (included with Windows).

The setup uses **Python 3.14**, **Eclipse Temurin JDK 17**, and **PySpark 4.2.0**. If Python or Java is missing, the setup can install it with Windows Package Manager (`winget`). If both are already installed correctly, winget is not needed.

## 1. Download the project

Choose **one** method:

### Option A — Download ZIP (no Git required)

1. Open the repository: https://github.com/teva-12/BigData-Spark-Complete-Setup
2. Click the green **Code** button.
3. Select **Download ZIP**.
4. When the download finishes, right-click the ZIP file and choose **Extract All**.
5. Open the extracted `BigData-Spark-Complete-Setup` folder.

### Option B — Clone with Git

Open PowerShell in the folder where you want the project, then run:

```powershell
git clone https://github.com/teva-12/BigData-Spark-Complete-Setup.git
cd BigData-Spark-Complete-Setup
```

## 2. Install and configure everything

Make sure you are inside the project folder. Then run:

```powershell
.\\setup.bat
```

You can also double-click `setup.bat` from File Explorer.

The setup script will:
1. Check the computer and required tools.
2. Check for Python 3.14 and Java 17. If either is missing, it attempts installation through `winget`.
3. Create a project-local Python virtual environment named `.venv`.
4. Install the pinned PySpark, JupyterLab, and ipykernel packages.
5. Register the **Python (BigData Spark)** Jupyter kernel.
6. Run automatic Spark tests for RDD, DataFrame, and Spark SQL.

**Important:** If Python or Java was just installed and the setup says it is not visible in the current terminal, close PowerShell, open a new PowerShell window, return to the project folder, and run `.\\setup.bat` again.

### If winget is not available

Install the prerequisites manually:

- Python 3.14 (64-bit): https://www.python.org/downloads/  
  During installation, enable the Python launcher. Then open a new terminal.
- Eclipse Temurin JDK 17: https://adoptium.net/temurin/releases/?version=17  
  Make sure Java is available on PATH, then open a new terminal.

Return to the project folder and run `.\\setup.bat` again. You do not need to install Spark separately; PySpark is installed by the setup script.

## 3. Verify the installation

Run this from the project folder:

```powershell
.\\verify.bat
```

A successful verification ends with **Verification passed** and reports:

- RDD: PASS
- DataFrame: PASS
- Spark SQL: PASS

If verification fails, check [Troubleshooting](docs/TROUBLESHOOTING.md).

## 4. Start JupyterLab and open the practical notebooks

From the project folder, run:

```powershell
.\\.venv\\Scripts\\python.exe -m jupyter lab
```

JupyterLab should open in your browser. If it does not, copy the local URL shown in the PowerShell window and open it in your browser.

1. Open the `notebooks` folder in JupyterLab.
2. Start with `00-environment-test.ipynb`.
3. Select the **Python (BigData Spark)** kernel if Jupyter asks you to choose one.
4. Run the notebook cells from top to bottom using **Run → Run All Cells** or the play button for each cell.
5. Continue with:
   - `01-rdd.ipynb`
   - `02-dataframes.ipynb`
   - `03-spark-sql.ipynb`

Keep the PowerShell window running while you use JupyterLab. To stop the local Jupyter server, return to that window and press **Ctrl+C**.

## 5. Start the project again later

You do not need to repeat installation every time. Open PowerShell, move to the project folder, and run:

```powershell
.\\.venv\\Scripts\\python.exe -m jupyter lab
```

To check the environment again, run `.\\verify.bat`.

## Notes about Windows and Hadoop

This repository runs Spark in **local mode** on your computer; it does not create a Hadoop cluster. Apache does not publish official Windows `winutils.exe` binaries, so this project does not bundle or silently download third-party EXE/DLL files.

Some Hadoop-backed filesystem operations on Windows may require compatible native helper files. If you already have a trusted compatible build in `C:\\hadoop\\bin`, the notebooks automatically configure `HADOOP_HOME` and the process PATH when that folder exists. Do not download executable or DLL files from untrusted sources. For coursework that specifically requires Hadoop-native filesystem behavior, WSL2/Linux or a maintained container is often a better option.

## Cleanup

Run `cleanup.bat` from this project folder only if you want to remove this repository's local `.venv` and generated Spark/Jupyter output. It does **not** uninstall system-wide Python or Java.

## Troubleshooting and more information

- [Windows installation details](docs/WINDOWS-INSTALLATION.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [FAQ](docs/FAQ.md)

## License

MIT. See [LICENSE](LICENSE).
