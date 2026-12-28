# models/vacuum-adapter — parametric stepped vacuum/hose-tube adapter.
#
# Source: ~/3d/a1/parts/CNC/model/misc/air_adapter_para.scad. Depends only on
# stack_cylinders.scad (vendored in libs/, symlinked here).
#
# Each side is male or female, with its own begin/end diameters and length;
# the middle section is a conical transition (see the ASCII diagram in the
# scad source).

SCAD := air_adapter_para.scad
VARIANTS := wen-planar

# "wen-planar" = the saved parameter set from air_adapter_para.json
# (Bambu: 45mm female A end, 30mm male B end, 40mm A length):
DEFS_wen-planar := -D a_begin_dia=45 -D a_end_dia=45 -D a_len=40 -D a_male=false -D b_len=30 -D b_male=true -D middle_len=20 -D thick=2.5

include ../../rules.mk
