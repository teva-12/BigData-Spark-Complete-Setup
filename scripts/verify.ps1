$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$python = "$root\.venv\Scripts\python.exe"
if (-not (Test-Path $python)) { throw "Virtual environment not found. Run setup.bat first." }
Write-Host "Python:"
& $python --version
if (-not (Get-Command java -ErrorAction SilentlyContinue)) { throw "Java is not on PATH. Open a new terminal or install JDK 17." }
Write-Host "Java:"
& java -version
$test = @'
import sys, pyspark
from pyspark.sql import SparkSession
print("Python:", sys.version.split()[0])
print("PySpark:", pyspark.__version__)
spark = SparkSession.builder.master("local[2]").appName("BigDataSetupVerification").config("spark.ui.enabled", "false").getOrCreate()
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
