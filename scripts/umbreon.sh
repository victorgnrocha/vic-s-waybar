#!/usr/bin/env bash

DIR="$HOME/.config/waybar/Umbreon/"
STATE="/tmp/waybar-umbreon-frame"

MIN=1
MAX=4

INDEX=$(cat "$STATE" 2>/dev/null || echo "$MIN")

if ! [[ "$INDEX" =~ ^[0-9]+$ ]] || [ "$INDEX" -lt "$MIN" ] || [ "$INDEX" -gt "$MAX" ]; then
    INDEX="$MIN"
fi

FILE="$DIR/$INDEX.png"

if [ ! -f "$FILE" ]; then
    exit 1
fi

echo "$FILE"

NEXT=$((INDEX + 1))

if [ "$NEXT" -gt "$MAX" ]; then
    NEXT="$MIN"
fi

echo "$NEXT" > "$STATE"