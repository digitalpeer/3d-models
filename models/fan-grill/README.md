# Fan grill (parametric)

Honeycomb fan grill: square frame sized for 40/60/80/120/140mm fans with
mounting holes, a honeycomb infill, and optional embossed text. From the CNC
project misc/ (general-purpose part, user-approved).

**Tags:** fan, cooling, parametric

## Parameters

Top of the scad file: `fan_size` (40/60/80/120/140), `thick`, `hole_d`,
`grid_dia`, `grid_wall`, `display_text`, `font_size`, `display_font`.
Override at build time, e.g. `make stl DEFS="-D fan_size=120"`.

## Parametric data

`fan_grill.json` holds the saved "New set 1" set (a 60mm grill — identical
to the scad defaults, kept for completeness).

## Build

- default (60mm): `make` / `make stl-fan-grill`
- preview: `make preview`

## Dependencies

- `honeycomb-openscad` — install via OpenSCAD library manager (or place in
  `~/.local/share/OpenSCAD/libraries/`). Not vendored.
- A font named "Kings" for the embossed text; OpenSCAD falls back with a
  warning if it is missing.
