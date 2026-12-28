# Bender rollers

Workshop bender rollers for forming tube/rod: each roller carries three
bearing slots; the bottom roller rides on 17 mm-ID / 47 mm-OD bearings and
the top roller on a 57 mm OD brake-caliper-sized hub. Sized from the saved
geometry comments in the source.

**Tags:** workshop, jigs

## Files

- `bottom.scad` — bottom roller (bearing seats: 17 mm ID / 47 mm OD, 14 mm wide ×3)
- `top.scad` / `top2.scad` — top roller variants (57 mm OD brake-caliper hub)

## Build

- all three: `make stl` (or `make stl-bender-rollers` from the repo root)
- one: `make top2` (target names match file base names)
- preview: `make preview` (renders the first entry, `bottom.scad`)

## Print notes

Print with the roller axis vertical; bearing seats are press/slip fits for the
stated bearing sizes — tune `inner_r`/`outer_r` in the source to your hardware.
