#!/bin/bash

IMAGE_NAME="nirmal1126/dev:latest"

echo "Deploying Docker image: $IMAGE_NAME"

echo "Pulling Docker image..."
docker pull "$IMAGE_NAME"

echo "Stopping existing application..."
docker compose down --remove-orphans

echo "Removing old application container if it exists..."
docker rm -f devops-build-app 2>/dev/null || true

echo "Starting application..."
docker compose up -d

echo "Deployment completed successfully."
docker ps
