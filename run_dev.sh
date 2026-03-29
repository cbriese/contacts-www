#!/bin/bash

# Bring in the environment
source dev.env

if [ -z "${CERTS_DIR}" ]
then
	echo -e "\n  Error: CERTS_DIR not defined\n\n"
	exit 2
fi

if [ -z "${IMAGE_NAME}" ]
then
	echo -e "\n  Error: IMAGE_NAME not defined\n\n"
	exit 2
fi

if [ -z "${CONTAINER_NAME}" ]
then
	echo -e "\n  Error: CONTAINER_NAME not defined\n\n"
	exit 2
fi

podman run -d \
	--replace \
	--name ${CONTAINER_NAME} \
	-p 8081:80 \
	-p 8443:443 \
	-e SERVER_NAME=${SERVER_NAME} \
	-v ${CERTS_DIR}:/etc/nginx/certs:ro,Z \
	${IMAGE_NAME}

STATUS=$?

if [ $STATUS -ne 0 ]
then
	echo -e "\n  Error: podman run returned status code $STATUS\n\n"
fi
