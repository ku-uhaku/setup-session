#!/bin/bash

# src/vscode_setup.sh

echo "🧩 Installing VS Code extensions..."

# Check if VS Code is installed
if ! command -v code &> /dev/null; then
    echo "❌ VS Code is not installed. Please install it first."
    exit 1
fi

# Install useful extensions
code --install-extension golang.go
code --install-extension esbenp.prettier-vscode
code --install-extension johnpapa.winteriscoming

# Optional: Set VS Code settings
VSCODE_SETTINGS_PATH="$HOME/.config/Code/User/settings.json"

# Create settings file if it doesn't exist
mkdir -p "$(dirname "$VSCODE_SETTINGS_PATH")"
touch "$VSCODE_SETTINGS_PATH"

# Add or update settings
cat > "$VSCODE_SETTINGS_PATH" <<EOF
{
    "editor.formatOnSave": true,
    "go.formatTool": "gofmt",
    "editor.defaultFormatter": "esbenp.prettier-vscode",
    "workbench.colorTheme": "Winter is Coming (Dark Blue)"
}
EOF

echo "✅ VS Code setup complete!"
