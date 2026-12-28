#!/usr/bin/env bash
set -euo pipefail

VIDEO_PATH="${1:-}"
FPS="${2:-1}"

if [ -z "$VIDEO_PATH" ] || [ ! -f "$VIDEO_PATH" ]; then
  echo "Usage: bash extract_frames.sh <video_path> [fps=1]" >&2
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ERROR: 未检测到 ffmpeg，请先运行: brew install ffmpeg" >&2
  exit 1
fi

OUT_DIR="/tmp/kans_frames_$(date +%s)"
mkdir -p "$OUT_DIR"

DURATION=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$VIDEO_PATH" 2>/dev/null || echo "unknown")
ffmpeg -hide_banner -loglevel error -i "$VIDEO_PATH" -vf "fps=${FPS},scale=720:-1" "$OUT_DIR/frame_%03d.jpg"

echo "VIDEO_DURATION=${DURATION}s"
echo "FRAMES_DIR=${OUT_DIR}"
ls -1 "$OUT_DIR"
