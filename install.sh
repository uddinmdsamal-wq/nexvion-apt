#!/data/data/com.termux/files/usr/bin/bash

set -e

# ==========================================
#             NEXVION INSTALLER
#                  v1.1.0
# ==========================================

VERSION="1.1.0"
REPO_URL="https://uddinmdsamal-wq.github.io/nexvion-apt"

KEYRING_DIR="$PREFIX/etc/apt/keyrings"
SOURCE_DIR="$PREFIX/etc/apt/sources.list.d"

KEYRING_FILE="$KEYRING_DIR/nexvion.gpg"
SOURCE_FILE="$SOURCE_DIR/nexvion.list"

# ------------------------------------------
# Display Header
# ------------------------------------------

clear

echo "=========================================="
echo "          N E X V I O N"
echo "       PACKAGE MANAGER v$VERSION"
echo "=========================================="
echo

# ------------------------------------------
# Architecture Detection
# ------------------------------------------

ARCH="$(dpkg --print-architecture)"

case "$ARCH" in
    aarch64|arm|x86_64|i686)
        echo "[OK] Supported architecture: $ARCH"
        ;;

    *)
        echo "[ERROR] Unsupported architecture: $ARCH"
        exit 1
        ;;
esac

echo

# ------------------------------------------
# Install Required Dependency
# ------------------------------------------

echo "[1/5] Checking dependencies..."

pkg install curl -y

echo "[OK] Dependencies ready."
echo

# ------------------------------------------
# Create APT Directories
# ------------------------------------------

echo "[2/5] Preparing APT directories..."

mkdir -p "$KEYRING_DIR"
mkdir -p "$SOURCE_DIR"

echo "[OK] Directories prepared."
echo

# ------------------------------------------
# Download Repository Keyring
# ------------------------------------------

echo "[3/5] Downloading repository keyring..."

curl -fsSL "$REPO_URL/nexvion-archive-keyring.gpg" \
    -o "$KEYRING_FILE"

chmod 644 "$KEYRING_FILE"

echo "[OK] Repository keyring installed."
echo

# ------------------------------------------
# Configure APT Repository
# ------------------------------------------

echo "[4/5] Configuring Nexvion repository..."

echo "deb [signed-by=$KEYRING_FILE] $REPO_URL stable main" \
    > "$SOURCE_FILE"

chmod 644 "$SOURCE_FILE"

echo "[OK] Repository configured."
echo

# ------------------------------------------
# Update & Install Nexvion
# ------------------------------------------

echo "[5/5] Installing Nexvion..."

apt update

pkg install nexvion -y

echo

# ------------------------------------------
# Installation Verification
# ------------------------------------------

echo "=========================================="
echo "       NEXVION INSTALLATION COMPLETE"
echo "=========================================="
echo

echo "Architecture : $ARCH"
echo "Version      : $VERSION"

echo
echo "Installed version:"
nex --version

echo
echo "=========================================="
echo "          THANK YOU FOR USING"
echo "               NEXVION"
echo "=========================================="