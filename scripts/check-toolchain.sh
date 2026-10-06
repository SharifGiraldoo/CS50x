#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GCC="C:/msys64/mingw64/bin/gcc.exe"

if [ ! -x "$GCC" ]; then
    GCC="$(command -v gcc || true)"
fi

if [ -z "$GCC" ] || [ ! -f "$GCC" ]; then
    echo "ERROR: GCC was not found."
    echo "Expected: C:/msys64/mingw64/bin/gcc.exe"
    echo "Check that MSYS2 MinGW64 is installed and that gcc is in PATH."
    exit 1
fi

echo "GCC:"
"$GCC" --version | head -n 1

echo
echo "GCC include search:"
printf '' | "$GCC" -v -E -x c - 2>&1 | sed -n '/#include <...> search starts here:/,/End of search list./p'

TMP_C="$(mktemp --suffix=.c)"
TMP_EXE="${TMP_C%.c}.exe"
trap 'rm -f "$TMP_C" "$TMP_EXE"' EXIT

cat > "$TMP_C" <<'EOF'
#include <stdio.h>
#include <cs50.h>

int main(void)
{
    printf("stdio.h and cs50.h are working.\n");
    return 0;
}
EOF

echo
echo "Compiling test..."
"$GCC" -std=c11 -Wall -Wextra -Wpedantic     -I"$ROOT/include"     "$TMP_C"     "$ROOT/lib/cs50.c"     -o "$TMP_EXE"

echo
echo "SUCCESS: stdio.h and cs50.h are both available."
