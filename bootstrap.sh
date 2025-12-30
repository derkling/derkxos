#!/usr/bin/env bash

set -e # Exit on error

echo "🚀 Starting Nix/Home Manager bootstrap..."

# 1. Check for Git
if ! command -v git &> /dev/null; then
    echo "❌ Error: git is not installed. Please install git using your distro's package manager."
    exit 1
fi

# 2. Install Nix (if not present)
if ! command -v nix-env &> /dev/null; then
    echo "📦 Installing Nix package manager..."
    curl -L https://nixos.org/nix/install | sh -s -- --daemon
    # Source nix for the current session
    if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
        . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
    fi
else
    echo "✅ Nix is already installed."
fi

# 3. Setup Channels
echo "📡 Configuring channels..."
nix-channel --add https://nixos.org/channels/nixpkgs-25.11 nixpkgs
nix-channel --add https://github.com/nix-community/home-manager/archive/release-25.11.tar.gz home-manager
nix-channel --update

# 4. Install Home Manager (if not present)
if ! command -v home-manager &> /dev/null; then
    echo "🏠 Installing Home Manager..."
    nix-shell '<home-manager>' -A install --run "home-manager switch"
else
    echo "✅ Home Manager is already installed."
fi

echo "🎉 Plumbing complete! You can now run 'home-manager switch' inside your repo."
