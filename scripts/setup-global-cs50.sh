#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="$ROOT/config/cs50.mk"
BASHRC="${HOME}/.bashrc"
MARKER="# CS50x global GNU Make configuration"

if [ ! -f "$CONFIG" ]; then
    echo "Error: CS50 configuration not found: $CONFIG"
    exit 1
fi

touch "$BASHRC"

if ! grep -Fq "$MARKER" "$BASHRC"; then
    cat >> "$BASHRC" <<EOF

$MARKER
export CS50X_ROOT="$ROOT"
export CS50X_MAKEFILE="$CONFIG"
export C_INCLUDE_PATH="$ROOT/include${C_INCLUDE_PATH:+:$C_INCLUDE_PATH}"
case " ${MAKEFILES:-} " in
    *" $CS50X_MAKEFILE "*) ;;
    *) export MAKEFILES="$CS50X_MAKEFILE${MAKEFILES:+ $MAKEFILES}" ;;
esac
EOF
fi

export CS50X_ROOT="$ROOT"
export CS50X_MAKEFILE="$CONFIG"
export C_INCLUDE_PATH="$ROOT/include${C_INCLUDE_PATH:+:$C_INCLUDE_PATH}"

case " ${MAKEFILES:-} " in
    *" $CONFIG "*) ;;
    *) export MAKEFILES="$CONFIG${MAKEFILES:+ $MAKEFILES}" ;;
esac

echo "CS50x global GNU Make configuration installed."
echo "MAKEFILES=$MAKEFILES"
echo
echo "Run 'source ~/.bashrc' in your current shell if needed."
