.PHONY: clean get build watch fmt fix lint run-dev run-prod

# Clean project
clean:
	flutter clean

# Get dependencies
get:
	flutter pub get

# Run build_runner one-time build
build:
	dart run build_runner build --delete-conflicting-outputs

# Run build_runner in watch mode
watch:
	dart run build_runner watch --delete-conflicting-outputs

# Format code
fmt:
	dart format .

# Apply safe fixes
fix:
	dart fix --apply

# Analyze code
lint:
	flutter analyze

# Run in Dev mode (macOS)
run-dev:
	flutter run -d macos --dart-define=ENV=dev

# Run in Prod mode (macOS)
run-prod:
	flutter run -d macos --dart-define=ENV=prod

# Run all code quality checks (format, fix, lint, build)
ready: fmt fix lint build
