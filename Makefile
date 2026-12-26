SHELL := /bin/sh

REPO_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
PACKAGE_NAME := openrkn-gateway
PACKAGE_VERSION ?= 0.1.0
DIST_DIR := $(REPO_ROOT)/dist

.PHONY: help check test dist clean

help:
	@printf '%s\n' \
		'OpenRKN Gateway M0 targets:' \
		'  make check  Validate repository layout and metadata' \
		'  make test   Run all M0 automated tests' \
		'  make dist   Build a source archive in dist/' \
		'  make clean  Remove generated artifacts'

check: test

test:
	@set -e; for t in "$(REPO_ROOT)"/tests/m0/*.sh; do \
		printf '== %s ==\n' "$$t"; \
		sh "$$t"; \
	done

dist:
	@mkdir -p "$(DIST_DIR)"
	@tar --exclude=.git --exclude=./dist --exclude=./node_modules \
		--exclude=./.cache --exclude=./coverage \
		-czf "$(DIST_DIR)/$(PACKAGE_NAME)-$(PACKAGE_VERSION).tar.gz" \
		-C "$(dir $(REPO_ROOT))" "$(notdir $(REPO_ROOT))"

clean:
	@rm -rf "$(DIST_DIR)"

