$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$python = "$root\.venv\Scripts\python.exe"
if (-not (Test-Path $python)) { throw "Virtual environment not found. Run setup.bat first." }
Write-Host "Python:"
& $python --version
if ($LASTEXITCODE -ne 0) { throw "The project Python interpreter could not start." }
$pythonVersion = & $python -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
if ($pythonVersion.Trim() -ne "3.14") { throw "Python 3.14 is required. Detected: $pythonVersion" }
if (-not (Get-Command java -ErrorAction SilentlyContinue)) { throw "Java is not on PATH. Open a new terminal or install JDK 17." }
$javaText = (& java -version 2>&1 | Out-String)
if ($javaText -notmatch 'version "17\.') { throw "Java 17 is required. Detected: $javaText" }
Write-Host "Java:"
Write-Host $javaText

$env:PYSPARK_PYTHON = $python
$env:PYSPARK_DRIVER_PYTHON = $python

$test = @'
import sys, pyspark, os
from pyspark.sql import SparkSession
print("Python:", sys.version.split()[0])
print("PySpark:", pyspark.__version__)
print("Worker Python:", os.environ.get("PYSPARK_PYTHON"))
assert pyspark.__version__ == "4.2.0", pyspark.__version__
spark = SparkSession.builder.master("local[2]").appName("BigDataSetupVerification").config("spark.ui.enabled", "false").config("spark.python.worker.faulthandler.enabled", "true").getOrCreate()
try:
    result = spark.sparkContext.parallelize([1, 2, 3, 4]).map(lambda n: n * 2).collect()
    assert result == [2, 4, 6, 8], result
    frame = spark.createDataFrame([(1, "one"), (2, "two")], ["id", "label"])
    assert frame.count() == 2
    frame.createOrReplaceTempView("sample")
    assert spark.sql("SELECT COUNT(*) AS n FROM sample").first()["n"] == 2
    print("Spark:", spark.version)
    print("RDD: PASS | DataFrame: PASS | Spark SQL: PASS")
finally:
    spark.stop()
'@
$temp = Join-Path $env:TEMP "bigdata_spark_verify.py"
Set-Content -Path $temp -Value $test -Encoding UTF8
try {
  & $python $temp
  if ($LASTEXITCODE -ne 0) { throw "Spark smoke test failed with exit code $LASTEXITCODE." }
} finally {
  Remove-Item $temp -Force -ErrorAction SilentlyContinue
}
Write-Host "Verification passed." -ForegroundColor Green
