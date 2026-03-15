# Build stage not required for this minimal app; single stage is fine.
FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

# Expose port for the app (Bunny/containers often expect 8080 or 80).
EXPOSE 8000

# Gunicorn; env vars (SECRET_KEY, DATABASE_URL) must be set at runtime.
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "1", "project.wsgi:application"]
