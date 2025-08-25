#!/bin/bash
# Docker build and push script for Flask application
# This script builds the Docker image and pushes it to ECR
# Usage: ./build.sh

set -ex  # Exit on any error and print commands being executed

# Get AWS account ID dynamically from AWS CLI
AWSACCOUNTID="$(aws sts get-caller-identity --query Account --output text)"

# Application configuration
IMAGE_NAME="flask-app"  # Docker image name
TAG="$(date "+%d%m%y-%H%M%S")"  # Generate timestamp-based tag
REGISTRY="${AWSACCOUNTID}.dkr.ecr.us-east-1.amazonaws.com"  # ECR registry URL

# Login to ECR using AWS CLI
echo "Logging in to ECR..."
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin $REGISTRY

# Build Docker image with timestamp tag
echo "Building Docker image..."
docker build -t $IMAGE_NAME:$TAG .

# Tag image for ECR registry
echo "Tagging image for ECR..."
docker tag $IMAGE_NAME:$TAG $REGISTRY/$IMAGE_NAME:$TAG

# Push image to ECR
echo "Pushing image to ECR..."
docker push $REGISTRY/$IMAGE_NAME:$TAG

echo "Build and push completed successfully!"
echo "Image: $REGISTRY/$IMAGE_NAME:$TAG"
