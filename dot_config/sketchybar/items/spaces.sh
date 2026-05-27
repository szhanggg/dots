#!/bin/bash

# ─────────────────────────────────────────────
# Spaces (inactive = subtle, active = focused)
# ─────────────────────────────────────────────

for space in $(yabai -m query --spaces | jq -r '.[].index'); do

  case $space in
    1) ICON="1" ;;
    2) ICON="2" ;;
    3) ICON="3" ;;
    4) ICON="4" ;;
    5) ICON="5" ;;
    *) ICON="$space" ;;
  esac

  sketchybar --add space space.$space left \
    --set space.$space \
      space=$space \
      icon="$ICON" \
      icon.font="SF Pro Text:Semibold:11.5" \
      padding_right=2 \
      icon.padding_left=8 \
      icon.padding_right=8 \
      label.drawing=off \
      background.drawing=on \
      background.color=$TRANSPARENT \
      background.height=22 \
      background.corner_radius=6 \
      background.border_width=1 \
      background.border_color=$ACCENT_COLOR \
      icon.color=$ITEM_COLOR_DIM \
      script="$PLUGIN_DIR/spaces.sh" \
      click_script="yabai -m space --focus $space" \
    --subscribe space.$space space_change
done

# === WORKSPACES ===
# sketchybar --add event aerospace_workspace_change
# LABELS=("" "" "" "󱙺" "" "" "" "" "" "" "󰎇" "󰻞")
# LEFT_SPACE_ITEMS=()
# INDEX=0

# for sid in $(aerospace list-workspaces --all); do
#   label="${LABELS[$INDEX]:-}"
#   item="space.$sid"
#   LEFT_SPACE_ITEMS+=("$item")

#   sketchybar --add item "$item" left \
#     --subscribe "$item" aerospace_workspace_change \
#     --set "$item" \
#       label.font="Terminess Nerd Font:Regular:16.0" \
#       background.color=$TRANSPARENT \
#       background.corner_radius=5 \
#       background.height=20 \
#       background.drawing=off \
#       label="$label" \
#       icon.padding_left="$ICON_PADDING" \
#       icon.padding_right="$ICON_PADDING" \
#       label.padding_left="$LABEL_PADDING" \
#       label.padding_right="$LABEL_PADDING" \
#       click_script="aerospace workspace $sid" \
#       script="$PLUGIN_DIR/spaces.sh $sid"

#   ((INDEX++))
# done

# ─────────────────────────────────────────────
# Group spaces + front app into one visual unit
# ─────────────────────────────────────────────

sketchybar --add bracket spaces_group \
  space.1 space.2 space.3 space.4 space.5 front_app \
  --set spaces_group \
    padding_left=6 \
    padding_right=8 \
    background.drawing=off
