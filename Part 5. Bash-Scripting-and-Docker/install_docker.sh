#!/bin/bash

# Update
sudo yum update -y

# Install Docker
sudo yum install -y docker

# Enable and Start Docker
sudo systemctl enable docker
sudo systemctl start docker

echo "Tonny has run the system update and installed/enabled Docker💯"
