#!/bin/bash

# Bounty Hunter Starter Pack - Installation Script

set -e

echo "Installing Bounty Hunter Starter Pack..."
echo "========================================"

# Check OpenClaw workspace
if [ ! -d "$HOME/.openclaw/workspace" ]; then
    echo "Error: OpenClaw workspace not found"
    echo "Please install and configure OpenClaw first"
    exit 1
fi

WORKSPACE_DIR="$HOME/.openclaw/workspace"
SKILLS_DIR="$WORKSPACE_DIR/skills"
INSTALL_DIR="$SKILLS_DIR/bounty-hunter-starter"

echo "Workspace: $WORKSPACE_DIR"
echo "Skills directory: $SKILLS_DIR"
echo "Install directory: $INSTALL_DIR"

# Create directories
mkdir -p "$SKILLS_DIR"
mkdir -p "$INSTALL_DIR"

# Copy skill files
echo "Copying skill files..."
cp -r skills/bounty-hunter-starter/* "$INSTALL_DIR/"

# Copy configuration example
echo "Copying configuration..."
cp config.example.yaml "$INSTALL_DIR/config.yaml"

# Copy documentation
echo "Copying documentation..."
mkdir -p "$INSTALL_DIR/docs"
cp -r docs/* "$INSTALL_DIR/docs/" 2>/dev/null || true

# Set permissions
chmod +x "$INSTALL_DIR/rules/apply_rules.sh"

# Create installation marker
echo "Creating installation marker..."
cat > "$INSTALL_DIR/.installed" << EOF
Bounty Hunter Starter Pack v1.0.0
Installed: $(date)
Source: https://github.com/henrylu884-wq/bounty-hunter-starter-pack
EOF

echo ""
echo "Installation complete!"
echo "========================================"
echo "Next steps:"
echo "1. Configure skill: $INSTALL_DIR/config.yaml"
echo "2. Apply rules: cd $INSTALL_DIR && ./rules/apply_rules.sh"
echo "3. Restart OpenClaw: openclaw gateway restart"
echo ""
echo "To verify installation:"
echo "  openclaw skills list | grep bounty-hunter"
echo "  openclaw rules status"
echo ""
echo "For support, see:"
echo "  GitHub: https://github.com/henrylu884-wq/bounty-hunter-starter-pack"
echo "  Issues: https://github.com/henrylu884-wq/bounty-hunter-starter-pack/issues"