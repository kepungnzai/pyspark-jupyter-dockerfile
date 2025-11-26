# 1. Use a modern, slim Python image
FROM python:3.12-slim-bookworm

# 2. Install latest JRE using the default meta-package
# This ensures we get the latest Java version available in the standard Bookworm repos (often OpenJDK 17 or 21).
RUN apt-get update && \
    apt-get install -y default-jre-headless && \
    rm -rf /var/lib/apt/lists/*

# 3. Install PySpark (which includes the necessary Spark binaries)
# Using a modern PySpark version (~=4.0.0)
RUN pip install pyspark~=4.0.0 jupyterlab

# 4. Set environment variables
# Note: JAVA_HOME is often automatically detected with the default package.
# Setting it explicitly here for robustness. We'll use the default symlink path.
ENV JAVA_HOME="/usr/lib/jvm/default-java"
ENV SPARK_HOME="/usr/local/lib/python3.12/site-packages/pyspark"
ENV PATH="$PATH:$SPARK_HOME/bin"

# 5. Set the default command (for interactive notebook use)
EXPOSE 8888
CMD ["jupyter-lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]