FROM python:3.11-slim

WORKDIR /app

# Copiar requirements e instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código de la aplicación
COPY server.py .
COPY logs/ ./logs/

# Exponer el puerto
EXPOSE 8000

# Comando para ejecutar el servidor
CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8000"]
