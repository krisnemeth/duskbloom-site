#!/usr/bin/env bash
# Renders the showcase videos from the Mac app's real shaders, one per style
# in STYLES (app/content.ts), each in its palette. Videos that exist are
# kept; pass style ids to render just those again, or --all for every one.
#
#   scripts/render-showcase.sh               # only styles with no video yet
#   scripts/render-showcase.sh aurora orb    # these again
#   scripts/render-showcase.sh --all
#
# Needs the app's repo beside this one (../duskbloom), or DUSKBLOOM_REPO set.
set -euo pipefail
cd "$(dirname "$0")/.."

repo=${DUSKBLOOM_REPO:-../duskbloom}
out=public/videos/showcase
[[ -f "$repo/Package.swift" ]] || { echo "Duskbloom's repo isn't at $repo; set DUSKBLOOM_REPO." >&2; exit 1; }

# "id preset" for each style, read from content.ts.
styles=$(sed -n '/^export const STYLES/,/^];/p' app/content.ts \
  | sed -nE 's/.*id: "([^"]+)".*preset: "([^"]+)".*/\1 \2/p')

(cd "$repo" && swift build -c release >/dev/null)
mkdir -p "$out"
while read -r id preset; do
  if [[ $# -gt 0 && "$1" != --all ]]; then
    [[ " $* " == *" $id "* ]] || continue
  elif [[ $# -eq 0 && -f "$out/$id.mp4" ]]; then
    continue
  fi
  echo "Rendering ${id} in ${preset}…"
  "$repo/.build/release/Duskbloom" --video "$out/$id.mp4" "$preset" 10 "$id"
  # The still shown before the video plays.
  ffmpeg -loglevel error -y -ss 3 -i "$out/$id.mp4" -frames:v 1 -q:v 3 "$out/$id.jpg"
done <<< "$styles"
echo "Done. Showcase videos are in $out."
