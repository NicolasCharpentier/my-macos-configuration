#!/bin/sh
# Compile l'agent et (re)lance son LaunchAgent. À lancer après stow.
set -eu
dir=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$HOME/.local/bin"
swiftc -O "$dir/main.swift" -o "$HOME/.local/bin/screenshot-paste"
plist="$HOME/Library/LaunchAgents/com.azer.screenshot-paste.plist"
launchctl bootout "gui/$(id -u)/com.azer.screenshot-paste" 2>/dev/null || true
sleep 1
launchctl bootstrap "gui/$(id -u)" "$plist"
