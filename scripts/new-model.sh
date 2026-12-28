#!/usr/bin/env bash
# Scaffold a new model directory: scripts/new-model.sh <name>
set -euo pipefail
cd "$(dirname "$0")/.."

name="${1:?usage: scripts/new-model.sh <model-name>}"
slug="$(echo "$name" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd 'a-z0-9-_')"
[ -n "$slug" ] || { echo "bad name: $name"; exit 1; }
dir="models/$slug"
[ -e "$dir" ] && { echo "already exists: $dir"; exit 1; }

mkdir -p "$dir"

cat > "$dir/model.scad" <<'EOF'
// TODO: what is this model? source/attribution, date.
//
// Parameters (override at build time: make DEFS='-D foo=10'):
//   foo - TODO

// Smooth curves cheaply:
$fa = 1;
$fs = 0.5;

// TODO: geometry
cube([20, 20, 5]);
EOF

cat > "$dir/Makefile" <<'EOF'
# models/NAME — build configuration for this model.
#
# Define everything BELOW here but ABOVE the include line:
#   SCAD      entry .scad file (default: model.scad, else the only *.scad)
#   DEFS      default -D flags passed to OpenSCAD
#   VARIANTS  names of parameter variants -> make targets
#   DEFS_<v>  -D flags for variant <v>
#
# Targets (from rules.mk): stl, <variants>, preview, clean

# VARIANTS := big
# DEFS_big := -D foo=10

include ../../rules.mk
EOF

cat > "$dir/README.md" <<'EOF'
# TODO Title

TODO one-line description — the first prose paragraph becomes this model's row
in the repo gallery (README.md), so keep it short and pipe-free.

**Tags:** TODO

## Parameters

TODO table or list of parameters and what they do.

## Build

- default STL: `make` (or `make stl-NAME` from the repo root)
- variants: TODO
- preview: `make preview`

## Print notes

TODO material, orientation, supports, hardware.
EOF

echo "created $dir"
echo "next: edit $dir/model.scad and $dir/README.md, then:"
echo "  make -C $dir stl preview && make index"
