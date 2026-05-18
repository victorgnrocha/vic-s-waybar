#!/bin/bash

MAX=10

if playerctl status 2>&1 | grep -q "Playing\|Paused"; then
  artist=$(playerctl metadata artist)
  title=$(playerctl metadata title)
  status=$(playerctl status)

  # Abrevia se passar do limite
  full="$artist - $title"
  if [ ${#full} -gt $MAX ]; then
    full="${full:0:$MAX}..."
  fi

  if [ "$status" = "Playing" ]; then
    icon="󰓇"
  else
    icon="󰏦"
  fi

  echo "{\"text\":\"$icon $full\", \"class\":\"$status\"}"
else
  echo "{\"text\":\"\", \"class\":\"stopped\"}"
fi