# Shared build rules — included by every models/<name>/Makefile.
#
# A model Makefile defines these BEFORE its `include ../../rules.mk` line:
#
#   SCAD      entry .scad file
#             (default: model.scad if present, else the first *.scad in the dir)
#   DEFS      default -D flags passed to OpenSCAD
#   VARIANTS  space-separated names of parameter variants; each becomes a make
#             target that builds build/<name>-<variant>.stl using DEFS_<variant>
#   DEFS_<v>  -D flags for variant <v>
#
# Standard targets: stl (default), <each variant>, preview, clean.
# Ad-hoc parameters without editing: make stl DEFS='-D Height=200'

NAME     := $(notdir $(CURDIR))
SCAD     ?= $(strip $(if $(wildcard model.scad),model.scad,$(firstword $(wildcard *.scad))))
DEFS     ?=
VARIANTS ?=
OPENSCAD ?= openscad
# Headless OpenSCAD (2021.01) segfaults exporting PNG without a GL context;
# xvfb-run provides one. Set XVFB= to disable if rendering on a desktop session.
XVFB     ?= xvfb-run -a
IMGSIZE  ?= 1600,1200
COLORSCHEME ?= Cornfield
BUILD    := build

ifeq ($(SCAD),)
$(error no .scad file found in $(CURDIR) — set SCAD := <file> in this model's Makefile)
endif

.PHONY: all stl preview clean $(VARIANTS)
all: stl

# Ad-hoc DEFS overrides (make stl DEFS='-D x=1') build to a content-hashed
# filename so they never clobber the default build, and make's timestamp
# logic stays meaningful (same DEFS string -> same file -> up to date).
DEFS_KEY := $(shell printf '%s' '$(DEFS)' | md5sum | cut -c1-8)
STL_OUT  := $(BUILD)/$(NAME)$(if $(strip $(DEFS)),-$(DEFS_KEY)).stl

stl: $(STL_OUT)

preview: preview.png

$(STL_OUT): $(SCAD) $(wildcard *.scad) $(wildcard nutsnbolts/*.scad)
	@mkdir -p $(BUILD)
	$(OPENSCAD) -o $@ $(DEFS) $<

preview.png: $(SCAD) $(wildcard *.scad) $(wildcard nutsnbolts/*.scad)
	$(XVFB) $(OPENSCAD) -o $@ --imgsize=$(IMGSIZE) --colorscheme=$(COLORSCHEME) --camera=0,0,0,60,0,30,0 --viewall --autocenter $(DEFS) $<

# One rule per entry in VARIANTS: target "<variant>" builds build/<name>-<variant>.stl
# with DEFS_<variant> (which must be defined before this file is included).
define _variant_rule
$1:
	@mkdir -p $(BUILD)
	$(OPENSCAD) -o $(BUILD)/$(NAME)-$1.stl $(DEFS_$1) $(SCAD)
endef
$(foreach v,$(VARIANTS),$(eval $(call _variant_rule,$(v))))

clean:
	rm -rf $(BUILD)
