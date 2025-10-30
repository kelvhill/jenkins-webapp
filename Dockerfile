# Base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy dependencies and install
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy the app code
COPY app/ ./app/

# Run Flask
CMD ["python", "app/app.py"]
