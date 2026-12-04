#!/usr/bin/env bash
# One-line installer for Zhi-Coder (downloads the repo and runs install.sh).
set -euo pipefail

REPO="${ZHI_REPO:-YOUR_GITHUB_USERNAME/zhi-opencode}"
BRANCH="${ZHI_BRANCH:-main}"

echo "== Zhi-Coder bootstrap =="
echo "repo: $REPO (branch: $BRANCH)"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

url="https://codeload.github.com/${REPO}/tar.gz/refs/heads/${BRANCH}"
echo "-- downloading..."
curl -fsSL "$url" | tar -xz -C "$TMP"

dir="$(find "$TMP" -maxdepth 1 -type d -name '*-*' | head -1)"
cd "$dir"
chmod +x install.sh verify.sh

SKIP_SERVICE=1 ./install.sh
./verify.sh || true

echo
echo "Done. Open a new terminal and type: zhi"
