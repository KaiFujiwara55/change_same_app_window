#!/usr/bin/env sh

current_window_id=$(yabai -m query --windows --window | jq -r '.id')
current_app=$(yabai -m query --windows --window | jq -r '.app')

same_app_windows_id=$(yabai -m query --windows \
  | jq -r --arg app "$current_app" --argjson win "$current_window_id" \
    '.[] | select(.app == $app) | .id')

echo $same_app_windows_id
