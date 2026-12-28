# Vendored libraries

Shared OpenSCAD dependencies used by models in this repo. Models reference these
via symlinks inside their directory (e.g. `models/pipe-cap/stack_cylinders.scad`
-> `../../libs/stack_cylinders.scad`), so the repo stays self-contained without
relying on any machine's `~/.local/share/OpenSCAD/libraries`.

| library | author | license | used by |
| --- | --- | --- | --- |
| `stack_cylinders.scad` | Joshua Henderson | (personal) | pipe-cap, drill-press-collar, vacuum-adapter |
| `nutsnbolts/` | Johannes Kneer | GPL-3.0-or-later | drill-press-collar |
