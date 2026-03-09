# Use a lightweight Python 3.13 image (matching your requires-python setting)
FROM python:3.13-slim

# Copy the extremely fast 'uv' installer from its official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set the working directory inside the container
WORKDIR /app

# Step 1: Copy ONLY the pyproject.toml file first
COPY pyproject.toml uv.lock .

# Step 2: Install dependencies
# 'uv sync' automatically creates a .venv and installs everything
RUN uv sync

# Step 3: Copy the rest of your application code
COPY . .

# Expose the port your model will run on
EXPOSE 8000

# Start the Flask app, making sure it binds to 0.0.0.0
CMD ["uv", "run", "gunicorn", "--workers", "2", "--bind", "0.0.0.0:8000", "recommender_api:app"]