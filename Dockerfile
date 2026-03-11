FROM python:3.13-slim

WORKDIR /usr/local/app

# Install dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY src ./src

EXPOSE 8080

# Create non-root user for security
RUN useradd --create-home app
USER app

CMD ["python", "src/main.py"]
