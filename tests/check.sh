#!/bin/sh
set -eu
engine=${1:-godot}
"$engine" --headless --script tests/content.gd
"$engine" --headless --script tests/play.gd
if [ "${2:-}" = macOS ]; then
    app=build/Reformation.app
    codesign --verify --deep --strict "$app"
    lipo "$app/Contents/MacOS/Reformation" -verify_arch arm64 x86_64
    log=$(mktemp)
    trap 'rm -f "$log"' EXIT
    "$app/Contents/MacOS/Reformation" --audio-driver Dummy --script "$PWD/tests/music.gd" --quit-after 900 >"$log" 2>&1 || { cat "$log"; exit 1; }
    cat "$log"
    grep -q 'Background music check: true' "$log"
    grep -Eq 'Narration and hymn volume check: true|Speech skipped' "$log"
    if grep -Eq 'ERROR|SCRIPT ERROR|Failed to load' "$log"; then exit 1; fi
fi
