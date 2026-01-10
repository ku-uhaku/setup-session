#!/bin/bash

# setup.sh

echo "🔧 Starting interactive setup..."

echo ""
echo "Choose what you want to set up:"
echo "1) Git configuration"
echo "2) VS Code setup"
echo "3) Docker (rootless mode)"
echo "4) All of the above"
echo "0) Exit"
echo ""

read -p "Enter your choice [0-4]: " choice
echo ""

case $choice in
  1)
    bash ./src/git_config.sh
    ;;
  2)
    bash ./src/vscode_setup.sh
    ;;
  3)
    bash ./src/docker_rootless_setup.sh
    ;;
  4)
    bash ./src/git_config.sh
    bash ./src/vscode_setup.sh
    bash ./src/docker_rootless_setup.sh
    ;;
  0)
    echo "👋 Exiting setup."
    exit 0
    ;;
  *)
    echo "❌ Invalid choice. Please run again and select between 0–4."
    exit 1
    ;;
esac

echo ""
echo "🎉 Setup complete!"
