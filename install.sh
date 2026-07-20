#!/bin/bash
set -euo pipefail

echo "Installing ergon-wrong-turn..."

# Create local bin directory if it doesn't exist
mkdir -p ~/.local/bin

# Copy CLI tool
cp bin/ergon-wrong-turn ~/.local/bin/
chmod +x ~/.local/bin/ergon-wrong-turn

# Create database directory
mkdir -p ~/.ergon

# Initialize database
~/.local/bin/ergon-wrong-turn init

echo ""
echo "✓ Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Make sure ~/.local/bin is in your PATH:"
echo "     export PATH=\"\$HOME/.local/bin:\$PATH\""
echo ""
echo "  2. Log your first wrong turn:"
echo "     ergon-wrong-turn log"
echo ""
echo "  3. View your turns:"
echo "     ergon-wrong-turn list"
echo ""
