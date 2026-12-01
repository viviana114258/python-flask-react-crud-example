# ---------- API Python / Flask (Pipfile pide Python 3.8) ----------
FROM python:3.8-slim
WORKDIR /app
RUN pip install --no-cache-dir pipenv==2023.12.1
COPY Pipfile Pipfile.lock ./
# instala las versiones exactas del Pipfile.lock en el Python del sistema
RUN pipenv install --system --deploy
COPY . .
# El __init__.py vacio de la raiz del repo hace que Flask 1.0 busque "app.app.http..." (ModuleNotFoundError).
# Se elimina solo dentro de la imagen para que el paquete sea "app.http.api.endpoints".
RUN rm -f /app/__init__.py /app/__main__.py
ENV FLASK_APP=/app/app/http/api/endpoints.py \
    PYTHONPATH=/app
EXPOSE 4433
CMD ["python", "-m", "flask", "run", "--host", "0.0.0.0", "--port", "4433"]
