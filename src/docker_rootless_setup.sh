#!/bin/bash

# src/docker_rootless_setup.sh

echo "🐳 Setting up Docker (rootless mode)..."

# Check dependencies
if ! command -v newuidmap &>/dev/null; then
  echo "❌ Missing 'newuidmap'. You need user namespaces support."
  echo "If possible, ask your admin to install uidmap (Debian/Ubuntu: sudo apt install uidmap)"
  exit 1
fi

# Download Docker rootless installer
curl -fsSL https://get.docker.com/rootless | sh

# Export environment variables
echo "📦 Adding Docker environment variables to your shell..."

{
  echo ""
  echo "# Docker Rootless setup"
  echo "export PATH=\$HOME/bin:\$PATH"
  echo "export DOCKER_HOST=unix:///run/user/$(id -u)/docker.sock"
} >> ~/.bashrc

# Reload shell configuration
source ~/.bashrc

# Start Docker rootless
echo "🚀 Starting Docker rootless service..."
systemctl --user start docker || dockerd-rootless-setuptool.sh install

echo ""
echo "✅ Docker Rootless setup complete!"
echo "Run this to test:"
echo "    docker run hello-world"
