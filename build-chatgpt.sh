#!/bin/sh
# ChatGPT's package: its own manifest and logo, with the skill and server address from claude/.
set -eu
cd "$(dirname "$0")"
out="$PWD/enriq-chatgpt.zip"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cp -R chatgpt/. claude/skills claude/.mcp.json "$tmp"
rm -f "$out"
cd "$tmp"
zip -qr -X "$out" . -x '*.DS_Store'
echo "$out"
