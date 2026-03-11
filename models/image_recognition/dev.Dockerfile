FROM python:3.11-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY pyproject.toml uv.lock ./

RUN uv sync --no-build-isolation-package clip

COPY . .

EXPOSE 5000

COPY image_recog/dataset /app/dataset

CMD ["uv", "run", "gunicorn", "--reload", "--log-level", "debug", "--workers", "1", "--threads", "2", "--timeout", "120", "--bind", "0.0.0.0:5000", "image_recog_api:app"]