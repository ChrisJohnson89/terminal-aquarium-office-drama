#!/bin/sh
set -eu

REPO="ChrisJohnson89/terminal-aquarium-office-drama"
BRANCH="${BRANCH:-main}"
BIN_NAME="${BIN_NAME:-aquarium-office}"
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
SOURCE_URL="${SOURCE_URL:-https://raw.githubusercontent.com/$REPO/$BRANCH/aquarium}"
TARGET="$BIN_DIR/$BIN_NAME"

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: '$1' is required" >&2
    exit 1
  fi
}

download() {
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$SOURCE_URL" -o "$TARGET"
    return
  fi

  if command -v wget >/dev/null 2>&1; then
    wget -qO "$TARGET" "$SOURCE_URL"
    return
  fi

  echo "error: curl or wget is required" >&2
  exit 1
}

need_cmd python3
mkdir -p "$BIN_DIR"
download
chmod +x "$TARGET"

echo "installed $BIN_NAME to $TARGET"

case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    echo
    echo "note: $BIN_DIR is not on your PATH."
    echo "add this to your shell profile:"
    echo "  export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac

echo
echo "try it:"
echo "  $BIN_NAME"
