
#!/data/data/com.termux/files/usr/bin/bash

set -Eeuo pipefail

# ==========================================
#             NEXVION INSTALLER
#                  v1.1.1
# ==========================================

VERSION="1.1.1"
REPO_URL="https://uddinmdsamal-wq.github.io/nexvion-apt"

KEYRING_DIR="$PREFIX/etc/apt/keyrings"
SOURCE_DIR="$PREFIX/etc/apt/sources.list.d"

KEYRING_FILE="$KEYRING_DIR/nexvion.gpg"
SOURCE_FILE="$SOURCE_DIR/nexvion.list"

TEMP_KEY="${KEYRING_FILE}.tmp"

# ------------------------------------------
# Error Handler
# ------------------------------------------

trap 'rm -f "$TEMP_KEY"' EXIT

error() {
    echo
    echo "[ERROR] $1"
    exit 1
}

# ------------------------------------------
# Display Header
# ------------------------------------------

clear

echo "=========================================="
echo "             N E X V I O N"
echo "          PACKAGE MANAGER v$VERSION"
echo "=========================================="
echo

# ------------------------------------------
# Environment Validation
# ------------------------------------------

[ -n "${PREFIX:-}" ] || error "Termux environment not detected."

[ -x "$PREFIX/bin/apt" ] || error "APT not found."
[ -x "$PREFIX/bin/dpkg" ] || error "DPKG not found."

# ------------------------------------------
# Architecture Detection
# ------------------------------------------

ARCH="$(dpkg --print-architecture)"

case "$ARCH" in
    aarch64|arm|i686|x86_64)
        echo "[OK] Supported architecture: $ARCH"
        ;;
    *)
        error "Unsupported architecture: $ARCH"
        ;;
esac

echo

# ------------------------------------------
# Install Required Dependency
# ------------------------------------------

echo "[1/5] Checking dependencies..."

if ! command -v curl >/dev/null 2>&1; then
    pkg install curl -y
fi

command -v curl >/dev/null 2>&1 ||
    error "Could not install curl."

echo "[OK] Dependencies ready."
echo

# ------------------------------------------
# Prepare APT Directories
# ------------------------------------------

echo "[2/5] Preparing APT directories..."

mkdir -p "$KEYRING_DIR" "$SOURCE_DIR"

echo "[OK] Directories prepared."
echo

# ------------------------------------------
# Download Repository Keyring
# ------------------------------------------

echo "[3/5] Downloading repository keyring..."

curl -fLsS --retry 3 \
    "$REPO_URL/nexvion-archive-keyring.gpg" \
    -o "$TEMP_KEY"

[ -s "$TEMP_KEY" ] ||
    error "Downloaded keyring is empty."

chmod 644 "$TEMP_KEY"
mv -f "$TEMP_KEY" "$KEYRING_FILE"

echo "[OK] Repository keyring installed."
echo

# ------------------------------------------
# Configure APT Repository
# ------------------------------------------

echo "[4/5] Configuring Nexvion repository..."

cat > "$SOURCE_FILE" <<EOF
deb [arch=$ARCH signed-by=$KEYRING_FILE] $REPO_URL stable main
EOF

chmod 644 "$SOURCE_FILE"

echo "[OK] Repository configured."
echo

# ------------------------------------------
# Update & Install Nexvion
# ------------------------------------------

echo "[5/5] Updating package lists..."

apt update ||
    error "APT repository update failed."

echo
echo "Installing Nexvion v$VERSION..."

apt install nexvion -y ||
    error "Nexvion installation failed."

echo

# ------------------------------------------
# Installation Verification
# ------------------------------------------

command -v nex >/dev/null 2>&1 ||
    error "Nexvion executable not found."

echo "=========================================="
echo "       NEXVION INSTALLATION COMPLETE"
echo "=========================================="
echo

echo "Architecture : $ARCH"
echo "Version      : $VERSION"

echo
echo "Installed version:"
nex --version ||
    error "Version verification failed."

echo
echo "=========================================="
echo "          THANK YOU FOR USING"
echo "               NEXVION"
echo "=========================================="
