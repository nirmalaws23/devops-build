#!/bin/bash

set -e

IMAGE_NAME="${IMAGE_NAME:-devops-build}"
IMAGE_TAG="${IMAGE_TAG:-latest}"

echo "Deploying Docker image: ${IMAGE_NAME}:${IMAGE_TAG}"

export IMAGE_NAME
export IMAGE_TAG

echo "Pulling Docker image..."
docker pull "${IMAGE_NAME}:${IMAGE_TAG}"

echo "Stopping existing application..."
docker compose down

echo "Starting application..."
docker compose up -d

echo "Checking application status..."
docker compose ps

echo "Deployment completed successfully."
