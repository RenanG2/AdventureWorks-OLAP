FROM apache/airflow:3.1.3

USER root

# Instala pacotes necessários para o SQL Server
RUN apt-get update && \
    apt-get install -y curl gnupg unixodbc unixodbc-dev gcc g++ && \
    curl https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    curl https://packages.microsoft.com/config/debian/10/prod.list > /etc/apt/sources.list.d/mssql-release.list && \
    apt-get update && \
    ACCEPT_EULA=Y apt-get install -y msodbcsql17 && \
    pip install pyodbc

USER airflow

# Instala o provider do Airflow para SQL Server via variável do .env
ARG _PIP_ADDITIONAL_REQUIREMENTS=""
RUN pip install ${_PIP_ADDITIONAL_REQUIREMENTS}

