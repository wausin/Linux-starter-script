#!/usr/bin/env bash
# ==============================================================
# Linux Starter Script
# Compatible with AlmaLinux 8 / 9
# Run as root or with sudo
# ==============================================================

set -euo pipefail

# === ERROR HANDLING ===
trap 'echo "ERROR: Script failed at line ${LINENO}. Check the output above for details." >&2' ERR

# === UPDATE SYSTEM ===
echo "=== Updating system packages ==="
dnf update -y

# === INSTALL EPEL RELEASE ===
echo "=== Installing EPEL repository ==="
dnf install -y epel-release

# === UPDATE SYSTEM AGAIN (refresh EPEL metadata) ===
echo "=== Refreshing package metadata after EPEL install ==="
dnf update -y

# === INSTALL ESSENTIAL TOOLS ===
echo "=== Installing essential tools ==="
dnf install -y \
    htop \
    wget \
    nano \
    git \
    tar \
    curl \
    unzip

echo "=== Setup complete ==="
