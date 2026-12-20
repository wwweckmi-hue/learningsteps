# syntax=docker/dockerfile:1
FROM python:3.12-slim

# Python schlank & Logs sofort sichtbar
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Erst Dependencies (bessere Layer-Caches), dann Code
COPY api/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY api/ ./api/

# Security: NICHT als root laufen
RUN useradd --create-home --uid 10001 appuser
USER appuser

EXPOSE 8000
WORKDIR /app/api
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
