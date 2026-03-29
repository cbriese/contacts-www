#!/usr/bin/bash

# make a new version of the container and run it

# Bring in the environment information
source dev.env

# Stop existing container
echo "Stopping existing container ${CONTAINER_NAME}..."
podman stop ${CONTAINER_NAME}

sleep 3

echo "Removing existing container ${CONTAINER_NAME}..."
podman rm ${CONTAINER_NAME}

# Remove existing image
echo "Removing existing image ${IMAGE_NAME}"
podman image rm ${IMAGE_NAME}

sleep 3

echo "Building new image ${IMAGE_NAME} for container ${CONTAINER_NAME}"
podman build -t ${IMAGE_NAME} .

sleep 3

echo "Running container ${CONTAINER_NAME} using new image ${IMAGE_NAME}"
bash ./run_dev.sh
