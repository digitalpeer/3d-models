# Top-level driver for the 3d-models repo. Run `make` for help.
#
# Layout:
#   models/<name>/   one directory per model: *.scad + Makefile + README.md + preview.png
#   rules.mk          shared build logic included by each model Makefile
#   libs/             vendored scad dependencies (models symlink into these)
#   scripts/           new-model.sh (scaffold), build-index.sh (gallery README)
#
# STL/3MF build outputs are gitignored; preview.png files are committed.

SHELL := /bin/bash
MODELS := $(sort $(notdir $(patsubst %/,%,$(wildcard models/*/))))

# Note: stl-<model> / preview-<model> are provided by the pattern rules below.
# Do NOT list them in .PHONY: make 4.3 treats a phony-declared goal whose only
# rule is a pattern rule as "Nothing to be done" and never runs the recipe.
.PHONY: help list stls previews index new clean install-colorscheme

.DEFAULT_GOAL := help

help:
	@echo "make list                list models"
	@echo "make stls                build default STL for every model"
	@echo "make stl-<model>         build one model (ad-hoc params: make stl-fan-grill DEFS='-D hole_d=5')"
	@echo "make previews            render preview.png for every model"
	@echo "make preview-<model>     render one preview"
	@echo "make index               regenerate the README.md gallery"
	@echo "make install-colorscheme install the Studio preview colorscheme"
	@echo "make new NAME=<name>     scaffold a new model directory"
	@echo "make clean               remove all build/ dirs"
	@echo ""
	@echo "Parameter variants live in each model's Makefile (VARIANTS / DEFS_<v>);"
	@echo "build one with: make -C models/<model> <variant>"
	@echo ""
	@echo "models: $(MODELS)"

list:
	@for m in $(MODELS); do echo "$$m"; done

stls:
	@rc=0; for m in $(MODELS); do echo "== $$m"; $(MAKE) -C models/$$m stl || rc=1; done; exit $$rc

previews:
	@rc=0; for m in $(MODELS); do echo "== $$m"; $(MAKE) -C models/$$m preview || rc=1; done; exit $$rc

index:
	@scripts/build-index.sh

install-colorscheme:
	@mkdir -p $(HOME)/.config/OpenSCAD/color-schemes/render
	@cp colorschemes/render/studio.json $(HOME)/.config/OpenSCAD/color-schemes/render/
	@echo "Installed Studio colorscheme; run 'make previews' to re-render previews."

new:
	@scripts/new-model.sh "$(NAME)"

clean:
	@rm -rf models/*/build

stl-%:
	@$(MAKE) -C models/$* stl $(if $(DEFS),DEFS="$(DEFS)")

preview-%:
	@$(MAKE) -C models/$* preview
