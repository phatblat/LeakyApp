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

# View logs for the app
logs:
	@echo "Viewing app logs..."
	adb logcat | grep -i "leakyapp"

# Trace recipe
trace:
	@echo "Tracing app..."
	adb shell am start \
	    -a android.intent.action.MAIN \
		-n com.example.leakyapp/com.example.leakyapp.MainActivity \
		-e android.intent.extra.TRACE_FILE /data/data/com.example.leakyapp/files/trace.txt

# Profile recipe
profile:
	@echo "Profiling app..."
	adb shell am start \
		-a android.intent.action.MAIN \
		-n com.example.leakyapp/com.example.leakyapp.MainActivity \
		-e android.intent.extra.PROFILE_FILE /data/data/com.example.leakyapp/files/profile.txt

# Perfetto trace recipe
perfetto2:
	@echo "Generating perfetto trace..."
	adb shell am start \
	    -a android.intent.action.MAIN \
		-n com.example.leakyapp/com.example.leakyapp.MainActivity \
		-e android.intent.extra.PERFETTO_FILE /data/data/com.example.leakyapp/files/perfetto_trace.pftrace

# Pull perfetto trace with timestamped filename
pull-perfetto:
	@echo "Pulling perfetto trace file with timestamp..."
	@timestamp=$(date -u +"%Y-%m-%d_%H%M%S"); \
	adb pull /data/data/com.example.leakyapp/files/perfetto_trace.pftrace ./trace_$$timestamp.pftrace

# Pull trace file from device
pull-trace:
	@echo "Pulling trace file from device..."
	adb pull /data/data/com.example.leakyapp/files/trace.txt ./trace.txt

# Pull profile file from device
pull-profile:
	@echo "Pulling profile file from device..."
	adb pull /data/data/com.example.leakyapp/files/profile.txt ./profile.txt

# Pull both trace and profile files
pull-trace-files:
	@echo "Pulling trace and profile files from device..."
	adb pull /data/data/com.example.leakyapp/files/trace.txt ./trace.txt
	adb pull /data/data/com.example.leakyapp/files/profile.txt ./profile.txt

perfetto:
    @echo "Starting Perfetto..."
    cat config.pbtx | adb shell perfetto -c - --txt -o /data/misc/perfetto-traces/trace.pftrace
    @timestamp=$(date -u +"%Y-%m-%d_%H%M%S"); \
    adb pull /data/misc/perfetto-traces/trace.pftrace ./trace_$$timestamp.pftrace

# [script]
date:
    echo "Getting current date..."
    date
    timestamp=$(date -u +"%Y-%m-%d_%H%M%S"); \
    echo $timestamp
