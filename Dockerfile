# 1. Base image (Linux + Python)
FROM python:3.12-slim

# 2. Prevent Python from writing .pyc files
ENV PYTHONDONTWRITEBYTECODE=1

# 3. Ensure Python output is shown immediately
ENV PYTHONUNBUFFERED=1

# 4. Set working directory
WORKDIR /app

# 5. Install system dependencies (optional but common)
RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc \
    && rm -rf /var/lib/apt/lists/*

# 6. Copy dependency list first (for caching)
COPY requirements.txt .

# 7. Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 8. Copy the rest of the project
COPY . .

# 9. Expose Django's port
EXPOSE 8000

# 10. Run the Django development server
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
