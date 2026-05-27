#!/bin/bash

sketchybar --add item time right \
  --set time icon=\
  update_freq=1 \
  script="$PLUGIN_DIR/time.sh"
