#PASO 1
from python:3.14-alpine

#PASO 2
WORKDIR /app

#PASO 3
COPY requirements.txt .

#PASO 4
RUN pip install --no-cache-dir -r requirements.txt

#PASO 5
COPY Calculadora.py .

#PASO 6 Eliminar carpetas innecesarias
RUN rm -rf venv

#PASO 7utilizar ENTREPOINT en lugar de cmd
cmd ["pytest", "Calculadora.py"]

