#!/bin/bash

IMAGE_NAME="${IMAGE_NAME:-nirmal1126/dev}"
IMAGE_TAG="${IMAGE_TAG:-latest}"

echo "Deploying Docker image: ${IMAGE_NAME}:${IMAGE_TAG}"

echo "Pulling Docker image..."
docker pull "${IMAGE_NAME}:${IMAGE_TAG}"

echo "Stopping existing application..."
docker compose down --remove-orphans

echo "Removing old application container if it exists..."
docker rm -f devops-build-app 2>/dev/null || true

echo "Starting application..."
IMAGE_NAME="$IMAGE_NAME" IMAGE_TAG="$IMAGE_TAG" docker compose up -d

echo "Verifying deployment..."
docker ps --filter "name=devops-build-app"

echo "Testing application..."
curl -f http://localhost:80

echo "Deployment completed successfully."
