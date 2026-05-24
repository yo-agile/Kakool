#!/bin/bash
# =============================================================
#  XHTTP Installer — Dev Container Post-Create Script
# =============================================================

set -e

echo ">> Setting up XHTTP Installer development environment..."

# Install system dependencies
echo ">> Installing system dependencies..."
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq \
    curl \
    wget \
    git \
    jq \
    unzip \
    dnsutils \
    net-tools \
    ca-certificates \
    screen \
    2>/dev/null || true

# Install Node.js dependencies (Vercel/Netlify CLIs)
echo ">> Installing Node.js packages..."
if command -v npm &>/dev/null; then
    npm install -g vercel netlify-cli 2>/dev/null || true
fi

# Install acme.sh for SSL certificate management (optional for dev)
echo ">> Installing acme.sh..."
if [[ ! -f "$HOME/.acme.sh/acme.sh" ]]; then
    curl -fsSL https://get.acme.sh | sh -s email=dev@localhost 2>/dev/null || true
fi

# Create symlink for easy access to Deploy script
if [[ ! -e /workspace/XHTTP-Installer/scripts/dev ]]; then
    ln -sf /workspace/XHTTP-Installer/Deploy-Ubuntu.sh /workspace/XHTTP-Installer/scripts/dev 2>/dev/null || true
fi

# Make scripts executable
chmod +x /workspace/XHTTP-Installer/Deploy-Ubuntu.sh
chmod +x /workspace/XHTTP-Installer/install.sh

echo ""
echo "✔ Development environment ready!"
echo ""
echo "Available commands:"
echo "  ./install.sh                    - Run the installer"
echo "  ./Deploy-Ubuntu.sh              - Run deployment script directly"
echo "  npm run vercel:dev              - Test Vercel functions locally (if configured)"
echo ""