#!/bin/bash

echo "Shutting down all the containers"
sudo docker-compose down

echo "Starting all the containers"
sudo docker-compose up
