

To build this 

docker build -t my-modern-pyspark-dev .

And to run the app, 

docker run -it -p 8888:8888 -v "$(pwd)":/app --name modern_spark_session my-modern-pyspark-dev