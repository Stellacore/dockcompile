#!/usr/bin/bash

uNAME="$(id -nu)"
uID="$(id -u)"
gNAME="$(id -ng)"
echo "Building with  user: ${uNAME}"
echo "Building with group: ${gNAME}"
podman build \
	--build-arg USER_NAME=${uNAME} \
	--build-arg GROUP_NAME=${gNAME} \
	--build-arg USER_ID=${uID} \
	--build-arg COMPILER_VERSION="docker.io/gcc:16.2" \
	--file ../../dockerfiles/Dockerfile_dev \
	-t ssh-gcc16.2 \
	. \
	;

