# ---------- API Python / Flask (Pipfile pide Python 3.8) ----------
FROM python:3.8-slim
WORKDIR /app
RUN pip install --no-cache-dir pipenv==2023.12.1
COPY Pipfile Pipfile.lock ./
# instala las versiones exactas del Pipfile.lock en el Python del sistema
RUN pipenv install --system --deploy
COPY . .
# Se indica el modulo (no la ruta del archivo): el __init__.py de la raiz confunde a Flask
ENV FLASK_APP=app.http.api.endpoints \
    PYTHONPATH=/app
EXPOSE 4433
CMD ["python", "-m", "flask", "run", "--host", "0.0.0.0", "--port", "4433"]
