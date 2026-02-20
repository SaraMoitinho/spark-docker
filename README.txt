# Local Spark Environment – Automatic Setup

This project provides a local environment with **Python + Java + Apache Spark** using **Docker via Colima**, ready for development and testing.

💡 **All you need to do is type `make all`.**

---

## 🔹 How to Use

1. Open a terminal in the project folder.
2. Type:

```bash
make all
```

> This command will automatically:
>
> * Check and install Colima (if needed)
> * Build and start the Spark container
> * Install Python 3.9.2 and PySpark 4.0.2
> * Configure Java 17 (Temurin JDK)
> * Set up the Spark UI for browser access

3. After `make all`, the **Spark UI** will be available at:

```text
http://localhost:4040
```

> Note: if port 4040 is already in use, Spark will try 4041, 4042, etc.

---

## 🔹 Accessing the Container

To enter the Spark container:

```bash
docker exec -it spark-local /bin/bash
```

> Once inside the container, you can run Python scripts, open PySpark interactive mode, or check logs.

---

## 🔹 Testing Spark

To verify that Spark is working:

1. Enter the container as shown above.
2. Run your Python test script, or open **PySpark interactive mode** with:

```bash
pyspark
```

3. Open the **Spark UI in your browser** to monitor jobs, DAGs, and tasks while the SparkContext is active.

---

## 🔹 Useful Makefile Commands

| Command      | Description                              |
| ------------ | ---------------------------------------- |
| `make all`   | Build + start the container + full setup |
| `make down`  | Stop the container                       |
| `make clean` | Stop container and remove images/volumes |
| `make logs`  | View Spark container logs                |

---

> This README serves as a **quick guide for anyone** to set up and test the local Spark environment without manually installing prerequisites.
