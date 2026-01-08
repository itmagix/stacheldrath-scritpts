# Docker
## Install DockerIO and Docker Compose packages
apt update
apt install -y docker.io docker-compose

## Add user to Docker group
gpasswd -a stacheldrath docker

# Ollama
## Install Ollama binary
curl -fsSL https://ollama.com/install.sh | sh

# OpenCode
## Install OpenCode binary
curl -fsSL https://opencode.ai/install | bash

## Create OpenCode system service
cat << XXX > /etc/systemd/system/opencode.service
[Unit]
Description=Opencode Service
After=network-online.target

[Service]
ExecStart=/home/stacheldrath/.opencode/bin/opencode serve --hostname 0.0.0.0 --port 8082 --log-level DEBUG 
User=stacheldrath
Group=stacheldrath
Restart=always
RestartSec=3
Environment="PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/home/stacheldrath/.opencode/bin"

[Install]
WantedBy=default.target
XXX

## Reload systemd and enable new services and enable start at boot
systemctl daemon-reload
systemctl enable docker.service
systemctl enable ollama.service
systemctl enable opencode.service

# Reboot system
reboot
