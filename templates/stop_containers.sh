#!/bin/bash

# If no container IDs are provided, stop all containers
if [ $# -eq 0 ]; then
  echo "No container IDs provided. Stoping all containers..."
  sudo docker-compose down
fi

for container_id in "$@"
do
  if docker ps -a --format '{{.ID}}' | grep -q "$container_id"; then
    echo "Stopping container: $container_id"
    docker stop "$container_id"
    
    # Check if the container stopped successfully
    if [ $? -eq 0 ]; then
      echo "Container $container_id stopped successfully."
    else
      echo "Failed to stop container: $container_id"
    fi
  fi
done

