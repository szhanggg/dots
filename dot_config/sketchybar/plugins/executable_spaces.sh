#!/bin/sh

source "$CONFIG_DIR/colors.sh"

SPACES_JSON=$(yabai -m query --spaces)
FOCUSED=$(echo "$SPACES_JSON" | jq -r '.[] | select(."has-focus" == true) | .index')

# 34 frames tuned for 120Hz compact UI
UPDATE_CMD="sketchybar --animate cubic 34"

for space in $(echo "$SPACES_JSON" | jq -r '.[].index'); do
  if [ "$space" = "$FOCUSED" ]; then
    UPDATE_CMD="$UPDATE_CMD --set space.$space \
      background.drawing=on \
      background.color=0x3df5f6f8 \
      background.border_width=1 \
      background.border_color=0x66f5f6f8 \
      icon.color=0xfff4f6f8"
  else
    UPDATE_CMD="$UPDATE_CMD --set space.$space \
      background.drawing=on \
      background.color=$TRANSPARENT \
      background.border_width=1 \
      background.border_color=0x223a4048 \
      icon.color=$ITEM_COLOR_DIM"
  fi
done

eval "$UPDATE_CMD"

# source $CONFIG_DIR/colors.sh

# FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)

# if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
#     sketchybar --set $NAME label.color=0xfff4f6f8
# else
#     sketchybar --set $NAME label.color=$ITEM_COLOR_DIM
# fi
