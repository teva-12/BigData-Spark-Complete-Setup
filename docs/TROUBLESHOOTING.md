# Troubleshooting

## winget not found
Install/update **App Installer** from Microsoft Store, open a new terminal, and retry.

## Python 3.12 missing
Run `py -0p`. Install 64-bit Python 3.12 and enable the Python launcher, then rerun setup.

## Setup says Python or Java is not visible
After winget installs software, the current PowerShell window may not have the updated PATH. Close all PowerShell windows, open a new one, return to the repository folder, and run `setup.bat` again.

## Existing .venv uses another Python version
Setup intentionally stops rather than replacing an existing environment. If this is the repository's own disposable `.venv`, run `cleanup.bat` from this repository folder and then run `setup.bat` again. Do not run cleanup from another project folder.

## Java missing/wrong version
Run `java -version`. This project expects JDK 17. Install Temurin 17 and open a fresh terminal.

## Spark Python worker crashes
Spark launches separate Python worker processes for RDD operations. Use the **Python (BigData Spark)** Jupyter kernel installed by setup, and run notebook cells from the top. The notebooks set `PYSPARK_PYTHON` to the active kernel interpreter. For manual scripts, set both `PYSPARK_PYTHON` and `PYSPARK_DRIVER_PYTHON` to the same Python executable before creating SparkSession.

## Spark startup failure
- Confirm Java 17 is active.
- Run `verify.bat` in a new terminal.
- Check that `JAVA_HOME` does not point to an incompatible Java version.
- Use one SparkSession per notebook kernel; reuse the `spark` variable.

## spark is not defined
Restarting a Jupyter kernel clears all Python variables. Run notebook cells from the top again.

## winutils/HADOOP_HOME warning
This is a Windows Hadoop native-helper warning and does not always mean PySpark is broken. Read [WINDOWS-INSTALLATION.md](WINDOWS-INSTALLATION.md). Avoid untrusted binaries. Basic local RDD/DataFrame/SQL exercises should be validated separately from Hadoop filesystem operations.

## CSV output already exists
Spark writes output to a directory. Choose a new output directory or remove the previous generated directory after checking its contents.
