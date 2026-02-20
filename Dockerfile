# Base: Java 17 (Temurin, ARM compatível)
FROM eclipse-temurin:17-jdk

# Instalar Python 3 e pip
RUN apt-get update && \
    apt-get install -y python3 python3-pip python3-venv curl && \
    rm -rf /var/lib/apt/lists/*

# Criar virtual environment
RUN python3 -m venv /opt/venv

# Ativar virtualenv automaticamente no container
ENV PATH="/opt/venv/bin:$PATH"

# Atualizar pip dentro do venv
RUN pip install --upgrade pip

# Instalar PySpark 4 dentro do venv
RUN pip install pyspark==4.0.2

# Diretório de trabalho
WORKDIR /app

# Comando padrão
CMD ["pyspark"]