#!/bin/bash

sketchybar --add item date right \
  --set date icon=\
  padding_left=5 \
  update_freq=15 \
  script="$PLUGIN_DIR/date.sh"
