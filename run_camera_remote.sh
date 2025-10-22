#!/bin/bash

# Sony Camera Remote SDK Launcher Script
# This script runs the RemoteCli application

echo "=========================================="
echo "Sony Camera Remote SDK v2.00.00"
echo "=========================================="
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
RELEASE_DIR="$SCRIPT_DIR/build/Release"
EXECUTABLE="$RELEASE_DIR/RemoteCli"

# Check if the executable exists
if [ ! -f "$EXECUTABLE" ]; then
    echo "❌ Error: RemoteCli executable not found!"
    echo "Expected location: $EXECUTABLE"
    echo ""
    echo "Please build the application first:"
    echo "  cd $SCRIPT_DIR/build"
    echo "  xcodebuild -project RemoteCli.xcodeproj -configuration Release build"
    exit 1
fi

# Check if camera is connected (basic check)
echo "🔍 Checking USB devices..."
if system_profiler SPUSBDataType | grep -q "Sony"; then
    echo "✅ Sony device detected via USB"
else
    echo "⚠️  Warning: No Sony USB device detected"
    echo "   Make sure your camera is:"
    echo "   1. Connected via USB cable"
    echo "   2. Powered on"
    echo "   3. Set to PC Remote mode"
fi

echo ""
echo "📂 Working directory: $RELEASE_DIR"
echo "🚀 Starting RemoteCli..."
echo ""
echo "=========================================="
echo ""

# Change to the Release directory and run the executable
cd "$RELEASE_DIR" && ./RemoteCli

# Capture the exit code
EXIT_CODE=$?

echo ""
echo "=========================================="
if [ $EXIT_CODE -eq 0 ]; then
    echo "✅ Application closed successfully"
else
    echo "⚠️  Application exited with code: $EXIT_CODE"
fi
echo "=========================================="

exit $EXIT_CODE

