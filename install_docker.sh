#!/bin/bash
set -e

echo "============================================="
echo "   INSTALLING DOCKER ENGINE ON WSL (UBUNTU)  "
echo "============================================="

# 1. Update package list and install dependencies
echo "Updating apt package list..."
sudo apt-get update

echo "Installing prerequisites..."
sudo apt-get install -y ca-certificates curl gnupg lsb-release

# 2. Add Docker's official GPG key
echo "Adding Docker's GPG key..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg --yes

# 3. Set up the repository
echo "Setting up repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 4. Install Docker Engine, containerd, and Docker Compose
echo "Updating package index and installing Docker..."
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 5. Add current user to docker group (allows running docker without sudo)
echo "Adding user '$USER' to the 'docker' group..."
sudo usermod -aG docker $USER

# 6. Start Docker service
echo "Starting Docker service..."
sudo service docker start

echo "============================================="
echo "   DOCKER ENGINE INSTALLED SUCCESSFULLY!     "
echo "============================================="
echo "Untuk menerapkan perubahan grup docker, silakan jalankan:"
echo "   newgrp docker"
echo "atau restart terminal WSL Anda."
