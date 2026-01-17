# Farmalite Root Makefile
# Convenience wrapper that forwards to scripts/build/

.PHONY: help dev staging production quick-dev test-build production-release production-release-aab clean config status interactive
.PHONY: gen-json
.PHONY: lint-feedback
.PHONY: dev-debug dev-no-firebase staging-debug staging-no-firebase production-keep production-no-firebase
.PHONY: flutter-clean flutter-pub-get flutter-doctor setup build-all ci-dev ci-staging ci-production

# Environment builds
dev:
	@$(MAKE) -C scripts/build dev

staging:
	@$(MAKE) -C scripts/build staging

production:
	@$(MAKE) -C scripts/build production

# Preset builds
quick-dev:
	@$(MAKE) -C scripts/build quick-dev

test-build:
	@$(MAKE) -C scripts/build test-build

production-release:
	@$(MAKE) -C scripts/build production-release

production-release-aab:
	@$(MAKE) -C scripts/build production-release-aab

# Advanced builds
dev-debug:
	@$(MAKE) -C scripts/build dev-debug

dev-no-firebase:
	@$(MAKE) -C scripts/build dev-no-firebase

staging-debug:
	@$(MAKE) -C scripts/build staging-debug

staging-no-firebase:
	@$(MAKE) -C scripts/build staging-no-firebase

dev-keep:
	@$(MAKE) -C scripts/build dev-keep

production-keep:
	@$(MAKE) -C scripts/build production-keep

production-no-firebase:
	@$(MAKE) -C scripts/build production-no-firebase

# Utility commands
clean:
	@$(MAKE) -C scripts/build clean

config:
	@$(MAKE) -C scripts/build config

status:
	@$(MAKE) -C scripts/build status

interactive:
	@$(MAKE) -C scripts/build interactive

# Lints/checks
lint-feedback:
	@bash scripts/checks/no_raw_feedback.sh

# Flutter commands
flutter-clean:
	@$(MAKE) -C scripts/build flutter-clean

flutter-pub-get:
	@$(MAKE) -C scripts/build flutter-pub-get

flutter-doctor:
	@$(MAKE) -C scripts/build flutter-doctor

# Workflow commands
setup:
	@$(MAKE) -C scripts/build setup

build-all:
	@$(MAKE) -C scripts/build build-all

# CI/CD commands
ci-dev:
	@$(MAKE) -C scripts/build ci-dev

ci-staging:
	@$(MAKE) -C scripts/build ci-staging

ci-production:
	@$(MAKE) -C scripts/build ci-production

# Help
help:
	@echo "🚀 Farmalite Build Commands (forwarded to scripts/build/)"
	@echo ""
	@$(MAKE) -C scripts/build help

# Dev utility: generate fromJson/toJson for models
# Usage examples:
#   make gen-json FILE=lib/app/modules/onboarding/models/onboarding_model.dart CLASS=OnboardingModel
#   make gen-json FILE=path/to/model.dart CLASS=MyModel WRITE=1 FORCE=1
#   make gen-json FILE=path/to/model.dart CLASS=MyModel SKIP=widget,icon ENUMS=Status,Priority WRITE=1
gen-json:
	@if [ -z "$(FILE)" ]; then \
	  echo "Usage: make gen-json FILE=<path.dart> [CLASS=Name] [WRITE=1] [FORCE=1] [SKIP=a,b] [ENUMS=A,B]"; \
	  exit 1; \
	fi; \
	CMD="dart run scripts/dev/generate_json_methods.dart $(FILE)"; \
	if [ -n "$(CLASS)" ]; then CMD="$$CMD $(CLASS)"; fi; \
	if [ -n "$(WRITE)" ]; then CMD="$$CMD --write"; fi; \
	if [ -n "$(FORCE)" ]; then CMD="$$CMD --force"; fi; \
	if [ -n "$(SKIP)" ]; then CMD="$$CMD --skip $(SKIP)"; fi; \
	if [ -n "$(ENUMS)" ]; then CMD="$$CMD --enums $(ENUMS)"; fi; \
	echo "Running: $$CMD"; \
	$$CMD
