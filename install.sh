
#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "=== NEXVION INSTALLER ==="

[ "$(dpkg --print-architecture)" = "aarch64" ] || {
    echo "ERROR: Unsupported architecture."
    exit 1
}

pkg install curl -y

mkdir -p "$PREFIX/etc/apt/keyrings" "$PREFIX/etc/apt/sources.list.d"

curl -fsSL "https://uddinmdsamal-wq.github.io/nexvion-apt/nexvion-archive-keyring.gpg" \
-o "$PREFIX/etc/apt/keyrings/nexvion.gpg"

echo "deb [signed-by=$PREFIX/etc/apt/keyrings/nexvion.gpg] https://uddinmdsamal-wq.github.io/nexvion-apt stable main" \
> "$PREFIX/etc/apt/sources.list.d/nexvion.list"

apt update
pkg install nexvion -y

echo "=== NEXVION INSTALLED SUCCESSFULLY ==="
nex --version
