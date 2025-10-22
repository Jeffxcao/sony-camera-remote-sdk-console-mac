#!/bin/bash

# Camera Connection Diagnostic Script
# This script helps diagnose Sony camera connection issues

echo "=================================================="
echo "Sony Camera Connection Diagnostic Tool"
echo "=================================================="
echo ""

echo "🔍 Step 1: Checking for Sony USB devices..."
echo "--------------------------------------------------"
USB_INFO=$(system_profiler SPUSBDataType 2>/dev/null | grep -A 15 "Sony")

if [ -z "$USB_INFO" ]; then
    echo "❌ No Sony USB device detected"
    echo ""
    echo "Possible reasons:"
    echo "  1. Camera is not connected via USB"
    echo "  2. Camera is turned off"
    echo "  3. USB cable is faulty"
    echo "  4. Camera is in wrong USB mode"
    echo ""
    echo "✅ What to do:"
    echo "  • Connect camera via USB cable"
    echo "  • Turn on the camera"
    echo "  • Set camera to: Menu → USB → PC Remote"
    echo "  • Try a different USB cable/port"
else
    echo "✅ Sony USB device found:"
    echo "$USB_INFO"
fi

echo ""
echo "🔍 Step 2: Checking USB device list..."
echo "--------------------------------------------------"
ls /dev/*usb* 2>/dev/null
if [ $? -eq 0 ]; then
    echo "✅ USB serial devices found"
else
    echo "⚠️  No USB serial devices found"
fi

echo ""
echo "🔍 Step 3: Checking for network camera detection..."
echo "--------------------------------------------------"
# Try to see if camera is trying to use network
if netstat -an 2>/dev/null | grep -q "15740"; then
    echo "⚠️  Warning: Camera SDK network port detected"
    echo "   Camera may be trying to use network mode instead of USB"
else
    echo "✅ No network port activity detected"
fi

echo ""
echo "🔍 Step 4: Checking Sony SDK libraries..."
echo "--------------------------------------------------"
SDK_DIR="/Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release"
if [ -f "$SDK_DIR/libCr_Core.dylib" ]; then
    echo "✅ Core SDK library found"
else
    echo "❌ Core SDK library missing"
fi

if [ -f "$SDK_DIR/Contents/Frameworks/CrAdapter/libCr_PTP_USB.dylib" ]; then
    echo "✅ USB adapter library found"
else
    echo "❌ USB adapter library missing"
fi

if [ -f "$SDK_DIR/Contents/Frameworks/CrAdapter/libusb-1.0.0.dylib" ]; then
    echo "✅ libusb library found"
else
    echo "❌ libusb library missing"
fi

echo ""
echo "🔍 Step 5: Quick camera detection test..."
echo "--------------------------------------------------"
echo "Running SDK camera enumeration..."
cd "$SDK_DIR" 2>/dev/null

if [ -f "./RemoteCli" ]; then
    # Run RemoteCli but only capture the enumeration part
    timeout 3 ./RemoteCli <<EOF 2>&1 | head -20
0
EOF
    echo ""
else
    echo "❌ RemoteCli executable not found"
fi

echo ""
echo "=================================================="
echo "Diagnostic Summary"
echo "=================================================="
echo ""
echo "📋 Common Issues and Solutions:"
echo ""
echo "Issue: Camera shows MAC address (like D085E014E28B)"
echo "  → Camera is in Network mode, not USB mode"
echo "  → Solution: Change camera USB setting to PC Remote"
echo "  → Menu → Network → USB Connection Mode → PC Remote"
echo ""
echo "Issue: Connection timeout"
echo "  → Camera may have Wi-Fi/Network enabled"
echo "  → Solution: Turn OFF camera Wi-Fi"
echo "  → Menu → Network → Wi-Fi → Off"
echo ""
echo "Issue: Camera not detected at all"
echo "  → USB cable or port issue"
echo "  → Solution: Try different cable/port"
echo "  → Use original Sony USB cable"
echo ""
echo "=================================================="
echo ""
echo "📖 For detailed troubleshooting, see:"
echo "   TROUBLESHOOTING_CONNECTION.md"
echo ""
echo "=================================================="

