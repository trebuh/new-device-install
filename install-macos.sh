#!/bin/bash

set -e

printf "==========================================\n"
printf "macOS Device Setup Script\n"
printf "==========================================\n"
printf "\n"

# Check if Xcode Command Line Tools are installed
if !  xcode-select -p &> /dev/null; then
    printf "Xcode Command Line Tools not found. Installing...\n"
    xcode-select --install
    printf "\n"
    printf "Please complete the Xcode Command Line Tools installation\n"
    printf "and run this script again.\n"
    exit 1
else
    printf "✓ Xcode Command Line Tools already installed\n"
fi

# Check if Homebrew is installed
if !  command -v brew &> /dev/null; then
    printf "\n"
    printf "Installing Homebrew...\n"

    # Download the ARM64 package
    HOMEBREW_PKG_URL="https://github.com/Homebrew/brew/releases/latest/download/Homebrew-arm64.pkg"

    printf "Downloading Homebrew installer.. .\n"
    curl -fsSL "${HOMEBREW_PKG_URL}" -o /tmp/Homebrew.pkg

    # Install the package
    printf "Installing Homebrew (requires sudo)...\n"
    sudo installer -pkg /tmp/Homebrew.pkg -target /

    # Clean up
    rm /tmp/Homebrew.pkg

    # Add Homebrew to PATH for current session
    printf "%s" 'source "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.config/fish/config.fish
    source "$(/opt/homebrew/bin/brew shellenv)"
else
    printf "✓ Homebrew already installed (version:  %s)\n" "$(brew --version | head -n1)"
fi

# Update Homebrew
printf "\n"
printf "Updating Homebrew...\n"
brew update

# Install Ansible
if ! command -v ansible &> /dev/null; then
    printf "\n"
    printf "Installing Ansible...\n"
    brew install ansible
else
    printf "✓ Ansible already installed (version: %s)\n" "$(ansible --version | head -n1 | awk '{print $2}')"
fi

printf "\n"
printf "==========================================\n"
printf "Setup Complete!\n"
printf "==========================================\n"
printf "\n"
printf "Next steps:\n"
printf "1. cd ansible\n"
printf "2. ansible-galaxy collection install -r requirements.yml\n"
printf "3. ansible-playbook install. yml -K\n"
printf "\n"
