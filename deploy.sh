#!/bin/bash
# deploy.sh - Build and deploy the DevOps Project application

set -e  # Exit on any error

IMAGE_NAME="devops-project"
IMAGE_TAG="1.0.0"
CONTAINER_NAME="devops-app"
PORT=8080

echo "=============================="
echo "  DevOps Project - Deployment "
echo "=============================="

# Step 1: Build the Docker image
echo ""
echo "[1/4] Building Docker image: ${IMAGE_NAME}:${IMAGE_TAG}..."
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .

# Step 2: Stop and remove existing container if running
echo ""
echo "[2/4] Stopping existing container (if any)..."
docker rm -f ${CONTAINER_NAME} 2>/dev/null || true

# Step 3: Run the new container
echo ""
echo "[3/4] Starting container on port ${PORT}..."
docker run -d \
  --name ${CONTAINER_NAME} \
  -p ${PORT}:8080 \
  --restart unless-stopped \
  ${IMAGE_NAME}:${IMAGE_TAG}

# Step 4: Verify it's running
echo ""
echo "[4/4] Verifying deployment..."
sleep 3
STATUS=$(docker inspect --format='{{.State.Status}}' ${CONTAINER_NAME})

if [ "$STATUS" = "running" ]; then
  echo ""
  echo "✅ Deployment successful!"
  echo "   App running at: http://localhost:${PORT}"
  echo "   Health check:   http://localhost:${PORT}/health"
  echo ""
  echo "Useful commands:"
  echo "  docker logs ${CONTAINER_NAME}       # View logs"
  echo "  docker stop ${CONTAINER_NAME}       # Stop app"
  echo "  docker ps                            # List containers"
else
  echo "❌ Deployment failed. Container status: $STATUS"
  docker logs ${CONTAINER_NAME}
  exit 1
fi
