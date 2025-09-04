#!/bin/bash

# If no container IDs are provided, start all containers
if [ $# -eq 0 ]; then
  echo "No container IDs provided. Starting all containers"
  sudo docker-compose up
fi

for container_id in "$@"
do
  if docker ps -a --format '{{.ID}}' | grep -q "$container_id"; then
    echo "Starting container: $container_id"
    docker start "$container_id"
    
    # Check if the container started successfully
    if [ $? -eq 0 ]; then
      echo "Container $container_id started successfully."
    else
      echo "Failed to start container: $container_id"
    fi
  fi
done

