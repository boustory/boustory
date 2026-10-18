#!/usr/bin/env bash  
set -euo pipefail  
# usage: scripts/new-trip.sh <originals-dir> <slug>   e.g. 2025-croatia  
src="$1"; slug="$2"; dst="content/$slug"
python3 scripts/prepare_images.py "$src" "$dst"  
if [ ! -f "$dst/index.md" ]; then  
  {  
    echo "---"  
    echo "title: \"${slug#*-}\""  
    echo "date: $(date +%F)"  
    echo "description: \"\""  
    echo "resources:"  
    for f in "$dst"/*.jpg; do  
      printf '  - src: %s\n    title: ""\n' "$(basename "$f")"  
    done  
    echo "---"  
  } > "$dst/index.md"  
fi  
echo "Fill in the description and titles in $dst/index.md"  
