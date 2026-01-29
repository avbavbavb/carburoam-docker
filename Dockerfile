FROM python:3.12-slim

# Basic hygiene
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# System deps often needed by python wheels (keep minimal)
RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl wget \
    && rm -rf /var/lib/apt/lists/*

# Install app deps
# Prefer lock-based installs if you know the project’s workflow.
COPY pyproject.toml uv.lock* ./
RUN pip install --no-cache-dir -U pip \
 && pip install --no-cache-dir .

# Copy sources
COPY . .

RUN chmod +x /app/entrypoint.sh

EXPOSE 8501

CMD ["streamlit", "run", "home.py", "--server.address=0.0.0.0", "--server.port=8501"]
