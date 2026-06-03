#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLS_DIR="$ROOT_DIR/.tools"
BIN_DIR="$TOOLS_DIR/bin"
BUF_VERSION="1.42.0"
UNAME_S="$(uname -s)"
UNAME_M="$(uname -m)"

case "$UNAME_S" in
  Darwin) OS="Darwin" ;;
  Linux) OS="Linux" ;;
  *)
    echo "Unsupported OS: $UNAME_S" >&2
    exit 1
    ;;
esac

case "$UNAME_M" in
  arm64|aarch64) ARCH="arm64" ;;
  x86_64|amd64) ARCH="x86_64" ;;
  *)
    echo "Unsupported architecture: $UNAME_M" >&2
    exit 1
    ;;
esac

ARCHIVE="buf-${OS}-${ARCH}.tar.gz"
URL="https://github.com/bufbuild/buf/releases/download/v${BUF_VERSION}/${ARCHIVE}"

mkdir -p "$BIN_DIR"

if [ ! -x "$BIN_DIR/buf" ]; then
  tmpdir="$(mktemp -d)"
  trap 'rm -rf "$tmpdir"' EXIT
  curl -fsSL "$URL" -o "$tmpdir/$ARCHIVE"
  tar -xzf "$tmpdir/$ARCHIVE" -C "$tmpdir"
  install "$tmpdir/buf/bin/buf" "$BIN_DIR/buf"
fi

exec "$BIN_DIR/buf" "$@"
