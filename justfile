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

# Build, install, and run the app
install-and-run:
	@echo "Building, installing, and running LeakyApp..."
	./gradlew installDebug
	adb shell am start -a android.intent.action.MAIN -n com.example.leakyapp/com.example.leakyapp.MainActivity

# Clean build
clean:
	@echo "Cleaning LeakyApp..."
	./gradlew clean

# Check connected devices
devices:
	@echo "Connected devices:"
	adb devices -l

# Starts the adb service
adb-start:
    adb start-server

# Stops the adb service
adb-stop:
    adb kill-server

# Restarts the adb service
adb-reset: adb-stop adb-start devices

# View logs for the app
logs:
	@echo "Viewing app logs..."
	adb logcat | grep -i "leakyapp"

trace:
	@echo "Tracing app..."
	adb shell am start \
	    -a android.intent.action.MAIN \
		-n com.example.leakyapp/com.example.leakyapp.MainActivity \
		-e android.intent.extra.TRACE_FILE /data/data/com.example.leakyapp/files/trace.txt

profile:
	@echo "Profiling app..."
	adb shell am start \
		-a android.intent.action.MAIN \
		-n com.example.leakyapp/com.example.leakyapp.MainActivity \
		-e android.intent.extra.PROFILE_FILE /data/data/com.example.leakyapp/files/profile.txt
