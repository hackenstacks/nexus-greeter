#!/bin/sh
# NeXuS Greeter Install Script
# Installs greetd + tuigreet session manager with all NeXuS sessions
# meWEwowow — Together Everyone Achieves More

set -e

SESSIONS_DIR=/usr/share/wayland-sessions
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing NeXuS Greeter..."

# Dependencies
echo "==> Installing dependencies..."
apk add greetd tuigreet cage foot labwc tmux

# Session wrapper
echo "==> Installing session wrapper..."
install -Dm755 "$SCRIPT_DIR/bin/sway-session-wrapper" /home/user/.local/bin/sway-session-wrapper

# greetd config
echo "==> Installing greetd config..."
install -Dm644 "$SCRIPT_DIR/etc/greetd/config.toml" /etc/greetd/config.toml

# Session desktop files
echo "==> Installing sessions..."
for f in "$SCRIPT_DIR/sessions/"*.desktop; do
    install -Dm644 "$f" "$SESSIONS_DIR/$(basename "$f")"
    echo "    $(basename "$f")"
done

# Enable greetd
echo "==> Enabling greetd service..."
rc-update add greetd default

echo ""
echo "NeXuS Greeter installed."
echo "Reboot or run: rc-service greetd restart"
