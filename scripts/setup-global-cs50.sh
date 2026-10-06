#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="$ROOT/config/cs50.mk"
BASHRC="${HOME}/.bashrc"
BEGIN="# >>> CS50x global Make configuration >>>"
END="# <<< CS50x global Make configuration <<<"

if [ ! -f "$CONFIG" ]; then
    echo "Error: CS50 configuration not found: $CONFIG" >&2
    exit 1
fi

touch "$BASHRC"

# Remove the current version of the CS50x shell configuration if present.
tmp="$(mktemp)"
awk -v begin="$BEGIN" -v end="$END" '
    $0 == begin { skip=1; next }
    $0 == end { skip=0; next }
    !skip { print }
' "$BASHRC" > "$tmp"
mv "$tmp" "$BASHRC"

cat >> "$BASHRC" <<EOF

$BEGIN
export CS50X_ROOT="$ROOT"
export CS50X_MAKEFILE="$CONFIG"
export C_INCLUDE_PATH="$ROOT/include"

# Inside CS50x, always use the repository-wide Make configuration.
# This prevents generated/local Makefiles from breaking CS50 paths.
cs50x_make() {
    command make -f "$CS50X_MAKEFILE" "$@"
}

make() {
    case "$PWD/" in
        "$CS50X_ROOT/"*) cs50x_make "$@" ;;
        *) command make "$@" ;;
    esac
}
$END
EOF

export CS50X_ROOT="$ROOT"
export CS50X_MAKEFILE="$CONFIG"
export C_INCLUDE_PATH="$ROOT/include"

echo "CS50x global Make configuration installed."
echo "Run: source ~/.bashrc"
echo "Then, from any CS50x subdirectory, use: make program"
