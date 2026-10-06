#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
    echo "Usage: ./scripts/new-folder.sh Week2"
    exit 1
fi

FOLDER="$1"

if [ -e "$FOLDER" ]; then
    echo "Error: '$FOLDER' already exists."
    exit 1
fi

mkdir -p "$FOLDER"
cp "templates/Makefile" "$FOLDER/Makefile"

echo "Created $FOLDER with CS50 Makefile configuration."
echo "You can now:"
echo "  cd $FOLDER"
echo "  make program"
