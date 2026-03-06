# Use a slim Python image to keep the size down
FROM python:3.11-slim

# 1. Install the uv binary
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 2. System dependencies (Needed for some C++ based ML libraries)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 3. Cache the environment
# We copy ONLY the dependency files first
COPY pyproject.toml uv.lock ./

# Install dependencies into a virtual environment
# --frozen ensures we don't accidentally update the lockfile in Docker
RUN uv sync --frozen --no-install-project --no-dev

# 4. Copy the actual source code
COPY . .

# 5. Final sync to include the project itself
RUN uv sync --frozen --no-dev

# 6. Set Environment Variables
ENV PATH="/app/.venv/bin:$PATH"
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

EXPOSE 5001

# Use 'uv run' to ensure we are using the managed virtual environment
CMD ["uv", "run", "python", "app.py"]
