# Sony Camera Remote SDK - Quick Start Guide

## ✅ Build Complete!

The Sony Camera Remote SDK application has been successfully built and is ready to use on your Mac.

## 🚀 Quick Start (3 Steps)

### 1. Connect Your Camera
- Connect your Sony camera to your Mac using a USB cable
- Turn on your camera
- Enable PC Remote mode on your camera:
  - Navigate to: `Menu` → `Network` → `PC Remote` → `PC Remote Function` → `On`
  - (Menu path may vary by camera model)

### 2. Run the Application

**Option A - Easy Launch (Recommended):**
```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac
./run_camera_remote.sh
```

**Option B - Direct Launch:**
```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

### 3. Connect to Camera
When the application starts and detects your camera, type `1` and press Enter to connect.

## 📁 Files Created

- **`HOW_TO_RUN.md`** - Detailed instructions and troubleshooting guide
- **`run_camera_remote.sh`** - Convenient launcher script
- **`build/Release/RemoteCli`** - The main application executable
- **`build/Release/Contents/Frameworks/CrAdapter/`** - USB and network adapter libraries

## 🔧 Build Information

- **SDK Version**: 2.00.00
- **Build Type**: Release (optimized)
- **Architecture**: ARM64 (Apple Silicon native)
- **Compiler**: Apple Clang 17.0.0
- **Build Tool**: Xcode 26.0.1
- **Target OS**: macOS 12.1+ (Monterey or later)

## 📚 Documentation

For more detailed information:
- **`HOW_TO_RUN.md`** - Complete usage guide with troubleshooting
- **`Camera_Remote_SDK_Readme_v2.00.00.pdf`** - SDK overview and requirements
- **`CrSDK_API_Reference_v2.00.00.zip`** - API documentation
- **`RemoteSampleApp_IM_v2.00.00.pdf`** - Implementation manual

## 🔌 USB Connection Features

The application is built with USB support and includes:
- **libusb-1.0.0.dylib** - USB device communication
- **libCr_PTP_USB.dylib** - Sony PTP/USB protocol adapter
- Automatic camera detection over USB
- Full camera control via USB connection

## 💡 Tips

1. **First Time Use**: macOS may ask for USB device access permissions - allow them
2. **Camera Wake**: If camera goes to sleep, wake it up before running the app
3. **Multiple Cameras**: If you have multiple Sony cameras, you can select which one to connect to
4. **Logs**: The application runs in the terminal and shows real-time status messages

## ⚠️ Important Notes

- Keep your camera firmware up to date for best compatibility
- Use the original Sony USB cable or a high-quality replacement
- Make sure the camera battery is sufficiently charged
- Some camera features may only be available when in specific shooting modes

## 🆘 Need Help?

If you encounter issues:
1. Check **`HOW_TO_RUN.md`** for troubleshooting steps
2. Verify camera is in PC Remote mode
3. Try a different USB port or cable
4. Restart both the camera and the application

## 🎉 You're All Set!

Connect your camera via USB and run the application. Happy shooting! 📸

---

**Last Build**: October 22, 2025
**Build Status**: ✅ Successful
**Ready for Use**: Yes

