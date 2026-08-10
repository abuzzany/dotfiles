#! /bin/zsh

# Configure Docker
echo "Configuring Docker..."
sudo systemctl enable --now docker.service
sudo usermod -aG docker $USER
newgrp docker
docker run hello-world
echo "Docker configured successfully"

# Configure Docker Compose
echo "Configuring Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/download/1.29.2/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
echo "Docker Compose configured successfully"

# Configure Docker Buildx
echo "Configuring Docker Buildx..."
sudo docker buildx create --use
echo "Docker Buildx configured successfully"