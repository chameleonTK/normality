#!/usr/bin/env bash
set -euo pipefail

# Project-local Lean + Mathlib setup for Apple Silicon macOS.
# Run from the repository root: bash lean/bootstrap-macos.sh

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
LEAN_DIR="$SCRIPT_DIR"
ELAN_HOME="$LEAN_DIR/.elan-home"
WORK_DIR="$LEAN_DIR/.bootstrap"
ELAN_VERSION="4.4.0"
ELAN_ARCHIVE="elan-aarch64-apple-darwin.tar.gz"
ELAN_SHA256="27af24edeace839730e8c9119783f12d5f694327d4771605021ca09db1ab0a87"
LEAN_TOOLCHAIN="leanprover/lean4:v4.35.0"

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
  echo "This bootstrap is for Apple Silicon macOS. Detected: $(uname -s) $(uname -m)" >&2
  exit 2
fi

if ! command -v curl >/dev/null 2>&1 || ! command -v tar >/dev/null 2>&1; then
  echo "Required commands curl and tar must be available." >&2
  exit 2
fi

mkdir -p "$WORK_DIR" "$ELAN_HOME"
ARCHIVE_PATH="$WORK_DIR/$ELAN_ARCHIVE"
DOWNLOAD_URL="https://github.com/leanprover/elan/releases/download/v${ELAN_VERSION}/${ELAN_ARCHIVE}"

echo "Downloading official elan v${ELAN_VERSION} release..."
curl --fail --location --retry 3 "$DOWNLOAD_URL" --output "$ARCHIVE_PATH"
ACTUAL_SHA256="$(shasum -a 256 "$ARCHIVE_PATH" | awk '{print $1}')"
if [[ "$ACTUAL_SHA256" != "$ELAN_SHA256" ]]; then
  echo "elan archive checksum mismatch; expected $ELAN_SHA256, got $ACTUAL_SHA256" >&2
  exit 1
fi

EXTRACT_DIR="$WORK_DIR/elan-${ELAN_VERSION}"
mkdir -p "$EXTRACT_DIR"
tar -xzf "$ARCHIVE_PATH" -C "$EXTRACT_DIR"
ELAN_INIT="$(find "$EXTRACT_DIR" -type f -name elan-init -print -quit)"
if [[ -z "$ELAN_INIT" ]]; then
  echo "elan-init executable was not found in the verified release archive." >&2
  exit 1
fi
chmod +x "$ELAN_INIT"

echo "Installing elan under $ELAN_HOME (no shell profile changes)..."
ELAN_HOME="$ELAN_HOME" "$ELAN_INIT" -y --no-modify-path --default-toolchain none
export ELAN_HOME
export PATH="$ELAN_HOME/bin:$PATH"

echo "Installing pinned Lean toolchain $LEAN_TOOLCHAIN..."
elan toolchain install "$LEAN_TOOLCHAIN"
cd "$LEAN_DIR"

echo "Resolving pinned Mathlib dependency..."
lake update
echo "Fetching Mathlib's precompiled cache..."
lake exe cache get
echo "Compiling the Normality Lean library..."
lake build

echo
lean --version
lake --version
echo "Lean setup and lake build completed. Toolchain and elan are project-local."
