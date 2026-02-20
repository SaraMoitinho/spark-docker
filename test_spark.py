from pyspark.sql import SparkSession

# Create SparkSession
spark = SparkSession.builder.appName("TestSimple").getOrCreate()
sc = spark.sparkContext

# Test RDD
rdd = sc.parallelize([10, 20, 30, 40])
print("Sum of RDD:", rdd.sum())  # Expected: 100

# Test DataFrame
df = spark.createDataFrame([(1,'Alice'), (2,'Bob')], ["id", "name"])
df.show()
time.sleep(300)  # Spark ativo por 5 minutos

spark.stop()