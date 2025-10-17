# Justfile for building, deploying, and running the LeakyApp
# # Default command
default:
    @just --list


# Build the app in debug mode
build:
	@echo "Building LeakyApp..."
	./gradlew assembleDebug

# Build the app in release mode
build-release:
	@echo "Building LeakyApp (release)..."
	./gradlew assembleRelease

# Install the app on a connected device
install:
	@echo "Installing LeakyApp on device..."
	./gradlew installDebug

# Deploy the app to a connected device
deploy:
	@echo "Deploying LeakyApp..."
	./gradlew installDebug

# Run the app on a connected device
run:
	@echo "Running LeakyApp..."
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/.MainActivity

# Build, install, and run the app
install-and-run:
	@echo "Building, installing, and running LeakyApp..."
	./gradlew installDebug
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/.MainActivity

# Clean build
clean:
	@echo "Cleaning LeakyApp..."
	./gradlew clean

# Build and run on device
build-run:
	@echo "Building and running LeakyApp..."
	./gradlew assembleDebug
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/.MainActivity

# Check connected devices
devices:
	@echo "Connected devices:"
	adb devices

# Get app info
app-info:
	@echo "App info:"
	adb shell dumpsys package com.example.leakyapp

# View logs for the app
logs:
	@echo "Viewing app logs..."
	adb logcat | grep -i "leakyapp"

# View logs with filter for memory allocation
memory-logs:
	@echo "Viewing memory allocation logs..."
	adb logcat | grep -E "(leakyapp|memory|alloc)"

# Run specific test on device
test:
	@echo "Running tests..."
	./gradlew connectedAndroidTest

# Build and deploy to device with logs
# Deploy to device with logs
deploy-with-logs:
	@echo "Deploying and viewing logs..."
	./gradlew installDebug
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/.MainActivity
	adb logcat | grep -i "leakyapp"

# Help documentation
help:
	@echo "LeakyApp Justfile Commands:"
	@echo "  build          - Build debug version"
	@echo "  build-release  - Build release version"
	@echo "  install        - Install on device"
	@echo "  deploy         - Deploy to device"
	@echo "  run            - Run app on device"
	@echo "  install-and-run - Build, install, and run"
	@echo "  clean          - Clean build"
	@echo "  devices        - List connected devices"
	@echo "  logs           - View app logs"
	@echo "  help           - Show this help"
