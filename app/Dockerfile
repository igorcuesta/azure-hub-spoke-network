# Receta para construir la imagen de netinfo-api.
# Cada instrucción crea una "capa"; Docker las reutiliza si no cambian.

# 1. Imagen base: Linux mínimo con Python ya instalado
FROM python:3.12-slim

# 2. Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 3. Instalar dependencias (primero, para aprovechar la caché de capas)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copiar el código de la aplicación
COPY main.py .

# 5. Seguridad: no ejecutar como root dentro del contenedor
RUN useradd --create-home appuser
USER appuser

# 6. Puerto en el que escucha la app (documentación; se publica con -p)
EXPOSE 8000

# 7. Comando que se ejecuta al arrancar el contenedor
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
