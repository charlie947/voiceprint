#!/usr/bin/env bash
# Transcribe your own recordings into voices/<name>/.
#
#   bin/transcribe.sh <name> <file-or-dir> [more files...]
#
# Accepts mp4, mov, m4a, mp3, wav. Runs locally via mlx-whisper, so nothing
# leaves your machine. That matters when the input is your own voice.
#
# REQUIRES: Apple Silicon Mac, and uv (https://docs.astral.sh/uv/).
# On other hardware use any transcriber you like and drop the .txt files into
# voices/<name>/ yourself. Every other script here reads plain text.

set -euo pipefail

if [ $# -lt 2 ]; then
  echo "usage: bin/transcribe.sh <name> <file-or-dir> [...]" >&2
  exit 1
fi

NAME="$1"; shift
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/voices/$NAME"
mkdir -p "$OUT"

command -v uvx >/dev/null || { echo "uvx not found. Expected at ~/.local/bin/uvx" >&2; exit 1; }

# Collect inputs
FILES=()
for arg in "$@"; do
  if [ -d "$arg" ]; then
    while IFS= read -r f; do FILES+=("$f"); done < <(
      find "$arg" -maxdepth 2 -type f \
        \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.m4a' \
           -o -iname '*.mp3' -o -iname '*.wav' \) )
  elif [ -f "$arg" ]; then
    FILES+=("$arg")
  else
    echo "skip (not found): $arg" >&2
  fi
done

[ ${#FILES[@]} -gt 0 ] || { echo "No media files found." >&2; exit 1; }
echo "${#FILES[@]} file(s) -> $OUT"

n=0
for f in "${FILES[@]}"; do
  n=$((n+1))
  # Name by video folder + file. Dozens of projects each hold a
  # talking-head.mp4 / camera.mp4 / raw.mp4, so basename alone collides and
  # silently drops every recording after the first.
  d="$(dirname "$f")"
  [ "$(basename "$d")" = "assets" ] && d="$(dirname "$d")"
  base="$(basename "$d")-$(basename "${f%.*}")"
  base="$(echo "$base" | tr ' /' '--' | tr -cd '[:alnum:]-_')"
  dest="$OUT/$base.txt"
  if [ -s "$dest" ]; then
    echo "[$n/${#FILES[@]}] skip, already done: $base"
    continue
  fi
  echo "[$n/${#FILES[@]}] transcribing: $base"
  uvx --from mlx-whisper mlx_whisper "$f" \
      --model mlx-community/whisper-large-v3-turbo \
      --output-dir "$OUT" --output-format txt \
    || { echo "  FAILED: $base" >&2; continue; }
  [ -f "$OUT/$(basename "${f%.*}").txt" ] && \
    mv "$OUT/$(basename "${f%.*}").txt" "$dest" 2>/dev/null || true
done

words=$(cat "$OUT"/*.txt 2>/dev/null | wc -w | tr -d ' ')
echo
echo "voices/$NAME: $(ls "$OUT"/*.txt 2>/dev/null | wc -l | tr -d ' ') transcripts, $words words"
if [ "$words" -lt 4000 ]; then
  echo "WARNING: under 4,000 words. The profile will be unstable. Add more recordings."
fi
echo "Next: python3 bin/profile.py $NAME"
