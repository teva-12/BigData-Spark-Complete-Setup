# Troubleshooting

## winget not found
Install/update **App Installer** from Microsoft Store, open a new terminal, and retry.

## Python 3.12 missing
Run `py -0p`. Install 64-bit Python 3.12 and enable the Python launcher, then rerun setup.

## Java missing/wrong version
Run `java -version`. This project expects JDK 17. Install Temurin 17 and open a fresh terminal.

## Spark startup failure
- Confirm Java 17 is active.
- Run `verify.bat` in a new terminal.
- Check that JAVA_HOME does not point to an incompatible Java version.
- Use one SparkSession per notebook kernel; reuse the `spark` variable.

## spark is not defined
Restarting a Jupyter kernel clears all Python variables. Run notebook cells from the top again.

## winutils/HADOOP_HOME error
This is a Windows Hadoop native-helper issue and does not always mean PySpark is broken. Read [WINDOWS-INSTALLATION.md](WINDOWS-INSTALLATION.md). Avoid untrusted binaries.

## CSV output already exists
Spark writes output to a directory. Choose a new output directory or remove the previous generated directory after checking its contents.
