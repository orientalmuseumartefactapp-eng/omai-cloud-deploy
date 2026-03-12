# Use Python 3.11 as specified in your requires-python
FROM python:3.11-slim

# Copy the uv installer
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Install git (required for uv to fetch the CLIP repo)
# The rm -rf cleans up the apt cache to keep the image size down
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy the config and lockfile first for layer caching
COPY pyproject.toml uv.lock ./

# Install dependencies (uv will use git to pull CLIP)
RUN uv sync --frozen --no-dev --no-build-isolation-package clip

# Copy the rest of the application code
COPY . .

EXPOSE 8000

ARG DATASET_PATH=./image_recog/image_dataset
COPY ${DATASET_PATH} /app/dataset
# Run Gunicorn with specific memory settings for PyTorch
CMD ["uv", "run", "gunicorn", "--log-level", "debug", "--error-logfile", "-", "--access-logfile", "-", "--workers", "1", "--threads", "2", "--timeout", "120", "--bind", "0.0.0.0:8000", "image_recog_api:app"]