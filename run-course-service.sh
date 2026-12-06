#!/bin/bash

set -e

CONTAINER_NAME="rikkei-course-service"
IMAGE="nginxdemos/hello"

# Pull Docker image
docker pull "$IMAGE"

# Check whether container already exists
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    echo "Container already exists."

    # Start container if it is stopped
    if [ "$(docker inspect -f '{{.State.Running}}' "$CONTAINER_NAME")" != "true" ]; then
        docker start "$CONTAINER_NAME"
    fi
else
    # Create and start container
    docker run -d \
        --name "$CONTAINER_NAME" \
        -p 8081:80 \
        "$IMAGE"
fi

# Verify container
docker ps --filter "name=$CONTAINER_NAME"

# Test web service
curl -I http://localhost:8081
