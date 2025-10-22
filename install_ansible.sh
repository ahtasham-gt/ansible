#!/bin/bash
# ------------------------------------------------------------
# Script: install_ansible.sh
# Purpose: Automate Ansible installation on Ubuntu 22.04 (AWS)
# Author: Pegasus Ken
# ------------------------------------------------------------

set -e  # Exit immediately if a command exits with a non-zero status

echo "🔄 Updating package lists..."
sudo apt update -y

echo "🧰 Installing prerequisites..."
sudo apt install -y software-properties-common curl git

# Check if ansible is already installed
if command -v ansible >/dev/null 2>&1; then
    echo "✅ Ansible is already installed."
    ansible --version
    exit 0
fi

echo "📦 Adding Ansible PPA repository..."
sudo add-apt-repository --yes --update ppa:ansible/ansible

echo "⬇️ Installing Ansible..."
sudo apt install -y ansible

echo "🔍 Verifying installation..."
ansible --version

echo "✅ Ansible installation completed successfully!"
