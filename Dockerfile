# Use an official lightweight Python image
FROM python:3.10-slim

# Set working directory inside container
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libssl-dev \
    libffi-dev \
    libjpeg-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy requirement files
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy entire project
COPY . .

# Set environment variables (for production)
ENV FLASK_APP=app.py
ENV FLASK_ENV=production

# Expose the port your app runs on
EXPOSE 5000

# Run the Flask app via Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]