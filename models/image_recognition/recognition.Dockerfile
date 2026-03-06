FROM python:3.11-slim

# 1. Install uv binary
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 2. Install system dependencies for Pillow/Image processing
RUN apt-get update && apt-get install -y ca-certificates && \
    # Switch to HTTPS to prevent hash mismatches from cached/corrupted HTTP mirrors
    sed -i 's|http://deb.debian.org|https://deb.debian.org|g' /etc/apt/sources.list.d/debian.sources && \
    apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    libjpeg-dev \
    libpng-dev \
    libwebp-dev \
    libmagic1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 3. Environment settings
ENV UV_COMPILE_BYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PYTHONPATH=.

# 4. Copy dependency files
COPY pyproject.toml uv.lock ./

# 5. Install dependencies
# We tell uv: "When building clip, use the packages I already installed"
RUN uv sync --frozen --no-install-project --no-dev --no-build-isolation-package clip


# 6. Copy the source code
COPY . .

# 7. Final sync for the project
RUN uv sync --frozen --no-dev

EXPOSE 5000

# 8. Start the app
CMD ["uv", "run", "python", "image_recog_api.py"]
