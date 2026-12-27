SHELL := /bin/bash
# Everything generated goes to WORK, outside this folder if you set it in the environment.
WORK ?= .work
PYTHON ?= python3
# Local clones of collections to show in a preview, instead of those in collections.txt.
CLONES ?=
PORT ?= 18417

override WORK := $(abspath $(WORK))
export PATH := $(WORK)/venv/bin:$(PATH)
export ANSIBLE_HOME := $(WORK)/ansible

.PHONY: help build preview serve check clean

help: ## Show the targets
	@sed -n 's/^\([a-z-]*\):.*## /\1\t/p' $(MAKEFILE_LIST) | expand -t 12

$(WORK)/venv/.done: requirements/build.txt
	$(PYTHON) -m venv --clear $(WORK)/venv
	$(WORK)/venv/bin/python -m pip install -q --disable-pip-version-check --require-hashes -r $<
	touch $@

build: $(WORK)/venv/.done ## Build the site from collections.txt, in WORK/site
	tools/build $(WORK)

preview: $(WORK)/venv/.done ## The same with unpublished collections: make preview CLONES="../a ../b"
	tools/build $(WORK) $(CLONES)

check: ## The built site loads nothing from other hosts and has no broken links between its pages
	tools/check-site $(WORK)/site

serve: ## Show the built site on http://localhost:18417
	$(PYTHON) -m http.server --bind 127.0.0.1 --directory $(WORK)/site $(PORT)

clean: ## Delete what the other targets created
	rm -rf $(WORK)/venv $(WORK)/site $(WORK)/rst $(WORK)/collections $(WORK)/ansible
