# Pipe cap (in-ground pipes)

Cover/cap for in-ground yard pipes. Stepped cap (main skirt plus a top step) with a cavity sized to the pipe and cross-slits at the base.

**Tags:** yard, pipes, parametric

## Parameters

| parameter | default | notes |
| --- | --- | --- |
| `out_d` | 72.92 | pipe outer diameter the cap is sized around (mm) |
| `in_d` | 61.80 | pipe inner diameter (mm) |
| `thick` | 10 | wall thickness |
| `bottom_height` | 30 | height of the main skirt section |
| `top_height` | 8 | height of the top step |
| `epsilon` | 0.15 | cavity clearance / z-fighting tolerance |

## Build

- default: `make` or `make stl-pipe-cap`
- ad-hoc: `make stl-pipe-cap DEFS='-D out_d=50'` (lands in `build/pipe-cap-<hash>.stl`)
- preview: `make preview`

## Dependencies

- `stack_cylinders.scad` (personal library, vendored in `libs/`, symlinked into this directory)

## Print notes

TODO — material, orientation, supports.
