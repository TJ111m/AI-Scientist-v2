# CPU-oriented image suitable for smoke tests; use an NVIDIA CUDA base for GPU runs.
FROM python:3.11-slim-bookworm

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PYTHONUNBUFFERED=1
ENV AI_SCIENTIST_ROOT=/app

# Full pipeline needs API keys and often a GPU; this entrypoint verifies the app loads.
CMD ["python", "launch_scientist_bfts.py", "--help"]
