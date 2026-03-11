FROM python:3.13-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

COPY pyproject.toml uv.lock ./

RUN uv sync

COPY . .

EXPOSE 5001

CMD ["uv", "run", "gunicorn", "--reload", "--workers", "1", "--bind", "0.0.0.0:5001", "recommender_api:app"]