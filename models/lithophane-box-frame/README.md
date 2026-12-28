# Lithophane box frame

Tilted standing frame/stand for a rectangular lithophane panel, with optional wire hole, hanging hole and USB-C cutout. Lithophane itself is generated separately (e.g. with LithoMaker) from a photo.

**Tags:** lithophane, photo, parametric

## Parameters

| parameter | default | notes |
| --- | --- | --- |
| `litho_width` / `litho_height` / `litho_depth` | 180 / 238 / 4 | lithophane panel size (mm) |
| `space_behind_litho` | 10 | depth behind the panel |
| `thick` | 2.5 | frame wall thickness |
| `fit_epsilon` | 1.4 | extra clearance for the panel fit |
| `window_overlap` | 4 | how much the window overlaps the panel |
| `wire_hole` | false | hole in the bottom corner |
| `hang_hole` | true | hole top-center for hanging |
| `usbc_hole` | true | hole for a USB-C plug |

## Build

- default: `make` or `make stl-lithophane-box-frame`
- ad-hoc: `make stl-lithophane-box-frame DEFS='-D litho_width=100 -D litho_height=130'`
- preview: `make preview`

## Print notes

TODO
