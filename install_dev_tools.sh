#!/bin/bash

set -e

echo "Updating package index..."
sudo apt update

# Docker
if command -v docker >/dev/null 2>&1; then
    echo "Docker is already installed."
else
    echo "Installing Docker..."
    sudo apt install -y docker.io
    sudo systemctl enable docker
    sudo systemctl start docker
fi

# Docker Compose
if docker compose version >/dev/null 2>&1; then
    echo "Docker Compose is already installed."
else
    echo "Installing Docker Compose..."
    sudo apt install -y docker-compose-plugin
fi

# Python
if command -v python3 >/dev/null 2>&1; then
    PYTHON_VERSION=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')

    if dpkg --compare-versions "$PYTHON_VERSION" ge "3.9"; then
        echo "Python $PYTHON_VERSION is already installed."
    else
        echo "Installing newer Python..."
        sudo apt install -y python3 python3-pip
    fi
else
    echo "Installing Python..."
    sudo apt install -y python3 python3-pip
fi

# pip
if ! command -v pip3 >/dev/null 2>&1; then
    sudo apt install -y python3-pip
fi

# Django
if python3 -m pip show django >/dev/null 2>&1; then
    echo "Django is already installed."
else
    echo "Installing Django..."
    python3 -m pip install --user Django
fi

echo ""
echo "Installation completed successfully!"
echo ""
docker --version
docker compose version
python3 --version
python3 -m django --version
