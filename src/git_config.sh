#!/bin/bash

# src/git_config.sh

echo "🛠️ Configuring Git user settings..."

# Ask for user details
read -p "Enter your Git username: " git_name
read -p "Enter your Git email: " git_email

# Set global git configs
git config --global user.name "$git_name"
git config --global user.email "$git_email"

# Optional: Set default branch name to main
git config --global init.defaultBranch main

# Optional: Set colored output
git config --global color.ui auto

# Confirm
echo ""
echo "✅ Git configuration complete:"
echo "--------------------------------"
git config --global --list
