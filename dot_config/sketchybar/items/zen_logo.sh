#!/bin/bash

# ─────────────────────────────────────────────
# Eternal Sigil (永) – Refined
# ─────────────────────────────────────────────

sketchybar --add item zen_logo right \
  --set zen_logo \
      label.drawing=off \
      icon="张" \
      icon.font="Hack Nerd Font:Bold:13.2" \
      icon.color=$ITEM_COLOR \
      icon.padding_left=12 \
      icon.padding_right=12 \
      background.drawing=on \
      background.color=$ACCENT_COLOR \
      background.corner_radius=6
