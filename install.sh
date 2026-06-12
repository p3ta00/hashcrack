#!/usr/bin/env bash
#
# install.sh - install hashcrack globally and the latest hashcat.
#
# Targets, in order of preference (override with --prefix DIR):
#   /opt/my-resources         (inside Exegol - persists, already on PATH)
#   ~/.exegol/my-resources    (host side - feeds Exegol containers)
#   ~/.local                  (generic; ensure ~/.local/bin is on PATH)
#
# Usage:
#   ./install.sh                 # install hashcrack + latest hashcat
#   ./install.sh --skip-hashcat  # tool only
#   ./install.sh --local         # force ~/.local
#   ./install.sh --prefix /opt/x # custom prefix (uses <prefix>/bin and /opt)
#
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
PREFIX=""
SKIP_HASHCAT=0

while [ $# -gt 0 ]; do
    case "$1" in
        --prefix)       PREFIX="$2"; shift ;;
        --local)        PREFIX="$HOME/.local" ;;
        --skip-hashcat) SKIP_HASHCAT=1 ;;
        -h|--help)      sed -n '2,18p' "$0"; exit 0 ;;
        *) echo "unknown arg: $1" >&2; exit 2 ;;
    esac
    shift
done

say()  { printf '\033[36m[*]\033[0m %s\n' "$*"; }
ok()   { printf '\033[32m[+]\033[0m %s\n' "$*"; }
warn() { printf '\033[33m[!]\033[0m %s\n' "$*"; }

detect_prefix() {
    [ -n "$PREFIX" ] && { echo "$PREFIX"; return; }
    if [ -d /opt/my-resources/bin ] && [ -w /opt/my-resources/bin ]; then
        echo /opt/my-resources
    elif [ -d "$HOME/.exegol/my-resources/bin" ]; then
        echo "$HOME/.exegol/my-resources"
    else
        echo "$HOME/.local"
    fi
}

PREFIX="$(detect_prefix)"
BIN="$PREFIX/bin"
mkdir -p "$BIN"

# Clean up the old split-out commands from previous versions.
rm -f "$BIN/hashid" "$BIN/hashcat-update"

say "installing hashcrack to $BIN"
install -m 755 "$SRC/hashcrack" "$BIN/hashcrack"
ok "installed $BIN/hashcrack"

if [ "$SKIP_HASHCAT" -eq 1 ]; then
    warn "skipping hashcat install (--skip-hashcat)"
else
    say "installing latest hashcat via 'hashcrack update'..."
    HASHCRACK_PREFIX="$PREFIX" "$BIN/hashcrack" update || warn "hashcat install failed (run 'hashcrack update' later)"
fi

case ":$PATH:" in
    *":$BIN:"*) ;;
    *) warn "$BIN is not on your PATH - add it:"
       echo "        echo 'export PATH=\"$BIN:\$PATH\"' >> ~/.zshrc" ;;
esac

echo
ok "done. usage:"
echo "      hashcrack <hash|file>      # crack (auto-detect, clean output)"
echo "      hashcrack id <hash|file>   # identify type only"
echo "      hashcrack update           # upgrade hashcat to latest anytime"
