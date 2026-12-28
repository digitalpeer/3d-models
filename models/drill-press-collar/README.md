# Drill press depth collar (WEN DP1050)

Depth stop collar for the WEN DP1050 drill press quill (part DP1050-072), with a clamping arm and bolt hole. Parameters (outer/inner diameters, heights, slit width) are plain variables at the top of `collar.scad`.

**Tags:** workshop, drill-press

## Build

- default: `make` or `make stl-drill-press-collar`
- ad-hoc params: `make stl-drill-press-collar DEFS='-D thick=12'`
- preview: `make preview`

## Dependencies

- `stack_cylinders.scad` (personal library, vendored in `libs/`, symlinked here)
- `nutsnbolts/` (Johannes Kneer, GPL-3.0-or-later; pinned git submodule in `libs/`, symlinked here)

## Print notes

TODO — material, orientation, supports; bolt/washer hardware used.
