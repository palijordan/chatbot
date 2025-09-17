#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="/workspace/video/high_value/out"
mkdir -p "$OUT_DIR"

WIDTH=1920
HEIGHT=1080
DURATION=120
FONT="/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
BG_COLOR="#fff159"
TEXT_COLOR="#222222"
SUB_COLOR="#000000"

# Base background
ffmpeg -y -f lavfi -i color=c=${BG_COLOR}:s=${WIDTH}x${HEIGHT}:d=${DURATION} \
  -vf "format=yuv420p" "$OUT_DIR/bg.mp4"

# Helper to draw text overlays at specific times could be expanded later
# For draft, just burn SRT captions over background
ffmpeg -y -i "$OUT_DIR/bg.mp4" -vf "subtitles='/workspace/video/high_value/captions.srt':force_style='FontName=DejaVu Sans,FontSize=28,PrimaryColour=&H00FFFFFF&,Outline=1,BorderStyle=1'" \
  -c:v libx264 -pix_fmt yuv420p -t ${DURATION} "$OUT_DIR/high_value_draft.mp4"

echo "Rendered: $OUT_DIR/high_value_draft.mp4"
