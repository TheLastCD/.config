#!/bin/bash

# TY to: awwaiid
# https://gist.github.com/awwaiid/f1ff71536190d1eb8d2051f8997239a7


#!/bin/bash
name=$1

if [ -z "$name" ]; then
    echo "Usage: $0 <name>"
    exit 1
fi

echo "Saving profile $name"

{
  echo
  echo "profile $name {"
  swaymsg -t get_outputs | jq -r '
    def fix: {"90":"270","270":"90","flipped-90":"flipped-270","flipped-270":"flipped-90"}[.] // .;
    .[] | select(.active) |
    "  output \"\(.make) \(.model) \(.serial)\" mode \(.current_mode.width)x\(.current_mode.height) position \(.rect.x),\(.rect.y) transform \(.transform | fix) scale \(.scale)"'
  echo "}"
} >> ~/.config/kanshi/config
