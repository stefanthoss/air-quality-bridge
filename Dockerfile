FROM python:3.15.2-slim-trixie

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r /app/requirements.txt --upgrade pip

COPY main.py /app/

CMD ["python", "/app/main.py"]
