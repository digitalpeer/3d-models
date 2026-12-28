# Vacuum tube adapter (parametric)

Stepped adapter joining two vacuum/hose diameters: each side independently
male or female with its own begin/end diameter and length, joined by a conical
middle transition. Built from `air_adapter_para.scad` in the CNC project.

**Tags:** vacuum, dust-collection, parametric

## Parameters

Top of the scad file: `a_male`, `a_begin_dia`, `a_end_dia`, `a_len`,
`b_male`, `b_begin_dia`, `b_end_dia`, `b_len`, `thick`, `middle_len`.
Override at build time, e.g. `make stl DEFS="-D a_begin_dia=60"`.

## Parametric data

`air_adapter_para.json` holds the saved "WEN Planar Adapter" set, wired as
the `wen-planar` build variant.

## Build

- default: `make` / `make stl-vacuum-adapter`
- saved parameter set: `make wen-planar`
- preview: `make preview`

## Dependencies

- `stack_cylinders.scad` (personal library, vendored in `libs/`, symlinked here)
