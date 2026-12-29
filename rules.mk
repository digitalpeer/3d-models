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
# Prefer the nightly OpenSCAD build; fall back to stable.
OPENSCAD ?= $(shell command -v openscad-nightly >/dev/null 2>&1 && echo openscad-nightly || echo openscad)
# Nightly renders PNG headless without a display. Stable 2021.01 segfaults
# exporting without a GL context — if that happens, set XVFB=xvfb-run -a.
XVFB     ?=
IMGSIZE  ?= 1600,1200
# Custom "Studio" scheme (colorschemes/render/studio.json in this repo) when
# installed into the user colorscheme dir; fall back to built-in Cornfield.
COLORSCHEME ?= $(shell test -f $(HOME)/.config/OpenSCAD/color-schemes/render/studio.json && echo Studio || echo Cornfield)
BUILD    := build

# Multi-entry models: set SCADS := a.scad b.scad ... (instead of SCAD).
# Each entry gets a target named after its base name; default `stl` builds all.
SCADS ?=

ifeq ($(strip $(SCAD)$(SCADS)),)
$(error no .scad file found in $(CURDIR) — set SCAD := <file> in this model's Makefile)
endif

ifneq ($(strip $(SCADS)),)
SCAD := $(firstword $(SCADS))
scadb = $(patsubst %.scad,%,$(notdir $(1)))
define _scadfile_rule
$(BUILD)/$(NAME)-$(call scadb,$1).stl: $1 $(wildcard nutsnbolts/*.scad)
	@mkdir -p $(BUILD)
	$(OPENSCAD) -o $(BUILD)/$(NAME)-$(call scadb,$1).stl $(DEFS_$(call scadb,$1)) $1
$(call scadb,$1): $(BUILD)/$(NAME)-$(call scadb,$1).stl
endef
$(foreach f,$(strip $(SCADS)),$(eval $(call _scadfile_rule,$(f))))
endif

.PHONY: all stl preview clean $(VARIANTS)
all: stl

# Ad-hoc DEFS overrides (make stl DEFS='-D x=1') build to a content-hashed
# filename so they never clobber the default build, and make's timestamp
# logic stays meaningful (same DEFS string -> same file -> up to date).
DEFS_KEY := $(shell printf '%s' '$(DEFS)' | md5sum | cut -c1-8)
STL_OUT  := $(BUILD)/$(NAME)$(if $(strip $(DEFS)),-$(DEFS_KEY)).stl
ifneq ($(strip $(SCADS)),)
STL_OUT := $(foreach f,$(strip $(SCADS)),$(BUILD)/$(NAME)-$(patsubst %.scad,%,$(notdir $(f))).stl)
endif

stl: $(STL_OUT)

preview: preview.png

ifneq ($(strip $(SCADS)),)
# Multi-entry models: the per-file rules generated above own these targets.
else
$(STL_OUT): $(SCAD) $(wildcard *.scad) $(wildcard nutsnbolts/*.scad)
	@mkdir -p $(BUILD)
	$(OPENSCAD) -o $@ $(DEFS) $<
endif

preview.png: $(SCAD) $(wildcard *.scad) $(wildcard nutsnbolts/*.scad)
	$(XVFB) $(OPENSCAD) -o $@ --render --imgsize=$(IMGSIZE) --colorscheme=$(COLORSCHEME) --camera=0,0,0,60,0,30,0 --viewall --autocenter $(DEFS) $<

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
