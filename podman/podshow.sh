#!/usr/bin/bash

echo ""
echo "=== Podman Images"
podman image ls -a

echo ""
echo "=== Podman Containers"
podman container ls -a

echo ""
echo "=== Podman processes"
podman ps

