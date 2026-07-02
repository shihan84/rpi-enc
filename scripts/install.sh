#!/bin/bash
set -e

echo "🚀 Installing RPI Playout Automation..."

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check for Docker
if ! command -v docker &> /dev/null; then
    echo -e "${YELLOW}Installing Docker...${NC}"
    curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
    sudo sh /tmp/get-docker.sh
    sudo usermod -aG docker $USER
    rm /tmp/get-docker.sh
fi

# Create directories
sudo mkdir -p /opt/rpi-enc/{data,logs,backups}
sudo chown -R $USER:$USER /opt/rpi-enc

cd /opt/rpi-enc

# Pull and run
echo -e "${GREEN}Pulling latest image...${NC}"
docker pull ghcr.io/shihan84/rpi-enc:latest

echo -e "${GREEN}Starting container...${NC}"
docker stop rpi-enc 2>/dev/null || true
docker rm rpi-enc 2>/dev/null || true

docker run -d \
  --name rpi-enc \
  --restart unless-stopped \
  -p 3000:3000 \
  -p 4455:4455 \
  -v /opt/rpi-enc/data:/app/data \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -e OBS_WEBSOCKET_PASSWORD="${OBS_PASSWORD:-playout2024}" \
  --device /dev/dri:/dev/dri \
  ghcr.io/shihan84/rpi-enc:latest

echo -e "${GREEN}✅ Installation complete!${NC}"
echo -e "Access at: http://$(hostname -I | awk '{print $1}'):3000"
