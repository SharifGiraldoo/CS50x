#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASHRC="${HOME}/.bashrc"
BEGIN="# >>> CS50x global compiler configuration >>>"
END="# <<< CS50x global compiler configuration <<<"

if [ ! -f "$ROOT/include/cs50.h" ]; then
    echo "Error: $ROOT/include/cs50.h was not found." >&2
    exit 1
fi

if [ ! -f "$ROOT/lib/cs50.c" ]; then
    echo "Error: $ROOT/lib/cs50.c was not found." >&2
    exit 1
fi

touch "$BASHRC"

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
export CS50X_INCLUDE="$ROOT/include"
export CS50X_LIBRARY="$ROOT/lib/cs50.c"
export CPPFLAGS="-I$ROOT/include ${CPPFLAGS:-}"
export LDLIBS="$ROOT/lib/cs50.c ${LDLIBS:-}"
export C_INCLUDE_PATH="$ROOT/include${C_INCLUDE_PATH:+:$C_INCLUDE_PATH}"
$END
EOF

export CS50X_ROOT="$ROOT"
export CS50X_INCLUDE="$ROOT/include"
export CS50X_LIBRARY="$ROOT/lib/cs50.c"
export CPPFLAGS="-I$ROOT/include ${CPPFLAGS:-}"
export LDLIBS="$ROOT/lib/cs50.c ${LDLIBS:-}"
export C_INCLUDE_PATH="$ROOT/include${C_INCLUDE_PATH:+:$C_INCLUDE_PATH}"

echo
echo "CS50x global compiler configuration installed."
if [[ "${BASH_SOURCE[0]}" != "${0}" ]]; then
    echo "The current shell is already configured."
else
    echo "This script was executed in a child shell."
    echo "Run: source scripts/setup-global-cs50.sh"
fi
echo "Future Git Bash sessions will load it from ~/.bashrc."
echo
echo "Test from ANY CS50x subdirectory with:"
echo "    make compare"
echo