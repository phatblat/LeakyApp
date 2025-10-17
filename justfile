# Justfile for building, deploying, and running the LeakyApp

# Default command - show list of available commands
default:
	@just --list

# Build the app in debug mode
build:
	@echo "Building LeakyApp..."
	./gradlew assembleDebug

# Install the app on a connected device
install:
	@echo "Installing LeakyApp on device..."
	./gradlew installDebug

# Run the app on a connected device
run:
	@echo "Running LeakyApp..."
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/com.example.leakyapp.MainActivity

# Clean build
clean:
	@echo "Cleaning LeakyApp..."
	./gradlew clean

# Check connected devices
devices:
	@echo "Connected devices:"
	adb devices -l

# View logs for the app
logs:
	@echo "Viewing app logs..."
	adb logcat | grep -i "leakyapp"

perfetto:
    @echo "Starting Perfetto..."
    cat config.pbtx | adb shell perfetto -c - --txt -o /data/misc/perfetto-traces/trace.pftrace
    @timestamp=$(date -u +"%Y-%m-%d_%H%M%S"); \
    adb pull /data/misc/perfetto-traces/trace.pftrace ./trace_$timestamp.pftrace
