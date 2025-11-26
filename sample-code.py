from pyspark.sql import SparkSession

# Get or create a SparkSession
spark = SparkSession.builder \
    .appName("PySparkVerification") \
    .getOrCreate()

# Create a small sample DataFrame to test functionality
data = [("Alice", 1), ("Bob", 2), ("Charlie", 3)]
columns = ["Name", "ID"]
df = spark.createDataFrame(data, columns)

# Display the data and confirm the Spark UI link
print("Successfully created Spark DataFrame:")
df.show()

print(f"Spark application name: {spark.sparkContext.appName}")
# If you're running Spark locally, the UI should be available at port 4040 by default.
print(f"Spark Web UI: {spark.sparkContext.uiWebUrl}")

# Keep the session running if you plan to execute the next cell, 
# or stop it if you're finished.
# spark.stop()