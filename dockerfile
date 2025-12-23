# Use an official, minimal Python image
FROM python:3.12-slim

# Define a consistent working directory
WORKDIR /app

# Copy application code into the image
COPY app.py .

# Define the default command
CMD ["python", "app.py"]
