# Farmalite Makefile
# Simple commands for building and deploying

.PHONY: help dev staging production quick-dev test-build production-release production-release-aab clean config status interactive

# Default target
help:
	@echo "🚀 Farmalite Build Commands"
	@echo ""
	@echo "Environment Commands:"
	@echo "  make dev                    Build dev environment"
	@echo "  make staging               Build staging environment"
	@echo "  make production            Build production environment"
	@echo ""
	@echo "Preset Commands:"
	@echo "  make quick-dev             Quick dev build (debug, no upload)"
	@echo "  make test-build            Full staging test build"
	@echo "  make production-release    Production release build"
	@echo ""
	@echo "Utility Commands:"
	@echo "  make clean                 Clean project"
	@echo "  make config                Show configuration"
	@echo "  make status                Show project status"
	@echo "  make interactive           Launch interactive wizard"
	@echo ""
	@echo "Advanced Examples:"
	@echo "  make dev-debug             Build dev in debug mode"
	@echo "  make dev-no-firebase       Build dev without Firebase upload"
	@echo "  make production-keep       Build production keeping version"

# Environment builds
dev:
	./doit dev

staging:
	./doit staging

production:
	./doit production

# Preset builds
quick-dev:
	./doit quick-dev

test-build:
	./doit test-build

production-release:
	./doit production-release

# Production AAB with obfuscation (Play Store)
production-release-aab:
	./doit production --aab

# Generate Play Store release notes after building AAB
.PHONY: release-note --release-note
release-note:
	./doit production --release-note

--release-note:
	./doit production --release-note

# Advanced builds with options
dev-debug:
	./doit dev --debug

dev-no-firebase:
	./doit dev --no-firebase

staging-debug:
	./doit staging --debug

staging-no-firebase:
	./doit staging --no-firebase

dev-keep:
	./doit dev --keep-build

production-keep:
	./doit production --keep-build

production-no-firebase:
	./doit production --no-firebase

# Utility commands
clean:
	./doit clean

config:
	./doit config

status:
	./doit status

interactive:
	./doit interactive

# Flutter specific commands
flutter-clean:
	cd ../../ && flutter clean

flutter-pub-get:
	cd ../../ && flutter pub get

flutter-doctor:
	flutter doctor

# Development workflow shortcuts
setup: flutter-pub-get
	@echo "✅ Project setup completed"

build-all: dev staging production
	@echo "✅ All environments built successfully"

# CI/CD friendly commands
ci-dev:
	./deploy.sh dev --no-firebase

ci-staging:
	./deploy.sh staging --no-firebase

ci-production:
	./deploy.sh production --no-firebase
