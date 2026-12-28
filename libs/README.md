# Vendored libraries

Shared OpenSCAD dependencies used by models in this repo. Models reference these
via symlinks inside their directory (e.g. `models/pipe-cap/stack_cylinders.scad`
-> `../../libs/stack_cylinders.scad`), so the repo stays self-contained without
relying on any machine's `~/.local/share/OpenSCAD/libraries`.

Third-party libraries that carry their own license are pulled in as pinned
git submodules (pristine upstream provenance), not hand-copied snapshots.

| library | author | license | used by |
| --- | --- | --- | --- |
| `stack_cylinders.scad` | Joshua Henderson | CC-BY-SA 4.0 | pipe-cap, drill-press-collar, vacuum-adapter |
| `nutsnbolts/` (git submodule) | Johannes Kneer | GPL-3.0-or-later | drill-press-collar |
