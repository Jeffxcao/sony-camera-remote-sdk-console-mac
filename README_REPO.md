# Sony Camera Remote SDK - Custom Build

This is a customized build of the Sony Camera Remote SDK v2.00.00 for macOS with hardcoded SSH credentials for Wi-Fi camera connection.

## 🎯 Project Overview

A command-line application to remotely control Sony cameras (specifically ILCE-7RM5 / Alpha 7R V) via Wi-Fi connection using the Sony Camera Remote SDK.

## ✨ Features

- **Wi-Fi Camera Control**: Connect to Sony cameras over Wi-Fi
- **Hardcoded SSH Authentication**: Automatic login with pre-configured credentials
- **Crash Prevention**: Improved error handling for network connectivity issues
- **Fingerprint Skip Option**: Option to bypass SSH fingerprint verification
- **USB Support**: Can also connect via USB (requires camera USB mode configuration)

## 🔧 Build Information

- **SDK Version**: 2.00.00
- **Build Type**: Release (optimized)
- **Architecture**: ARM64 (Apple Silicon)
- **Target OS**: macOS 12.1+ (Monterey or later)
- **Build Tool**: CMake + Xcode

## 📋 Prerequisites

- macOS 12.1 or later
- Xcode 14.1 or later
- CMake 3.10 or later
- Homebrew packages: `cmake`, `autoconf`, `automake`, `libtool`

## 🚀 Quick Start

### Build the Application

```bash
mkdir build
cd build
cmake -GXcode ..
xcodebuild -project RemoteCli.xcodeproj -configuration Release build
```

### Run the Application

```bash
cd build/Release
./RemoteCli
```

Or use the launcher script:

```bash
./run_camera_remote.sh
```

## 📡 Wi-Fi Connection Setup

1. **Camera Setup**:
   - Enable Wi-Fi on camera
   - Enable PC Remote mode
   - Connect camera to same Wi-Fi network as Mac

2. **Run Application**:
   - Application will detect camera via Wi-Fi
   - SSH credentials are automatically used
   - Choose option 2 to skip fingerprint (recommended)

## 🔐 Security Note

**⚠️ WARNING**: This repository contains hardcoded SSH credentials in the source code. 

- **Username**: BMj72W
- **Password**: V5ny5ua8

**Recommendations**:
- Keep this repository **PRIVATE**
- Do not share publicly
- Change credentials if security is a concern
- Consider using environment variables in production

## 📁 Project Structure

```
.
├── app/                    # Source code
│   ├── CameraDevice.cpp   # Camera connection logic (SSH credentials here)
│   ├── RemoteCli.cpp      # Main application
│   └── CRSDK/             # Sony SDK headers
├── build/                 # Build directory
├── external/              # External libraries (SDK binaries, OpenCV)
├── cmake/                 # CMake configuration
├── CMakeLists.txt         # Main CMake file
├── HOW_TO_RUN.md         # Detailed usage instructions
├── WIFI_CONNECTION_GUIDE.md  # Wi-Fi setup guide
├── TROUBLESHOOTING_CONNECTION.md  # Connection troubleshooting
└── SSH_CREDENTIALS_INFO.md    # SSH credentials documentation
```

## 📖 Documentation

- **HOW_TO_RUN.md** - Complete usage guide
- **WIFI_CONNECTION_GUIDE.md** - Wi-Fi connection setup
- **TROUBLESHOOTING_CONNECTION.md** - Connection issues and solutions
- **SSH_CREDENTIALS_INFO.md** - SSH authentication details
- **QUICK_START.md** - Quick reference guide

## 🔨 Modifications Made

This is a customized version of the Sony Camera Remote SDK with the following changes:

1. **Hardcoded SSH Credentials** (CameraDevice.cpp):
   - Username: BMj72W
   - Password: V5ny5ua8
   - Automatic authentication without prompts

2. **Improved Error Handling**:
   - Try-catch protection for fingerprint retrieval
   - Graceful fallback options
   - Better error messages

3. **User-Friendly Options**:
   - Option to skip fingerprint verification
   - Prevents crashes on network issues
   - Clear status messages

## 🐛 Known Issues

- Fingerprint retrieval may crash if camera is not properly accessible on network
- Use option 2 (skip fingerprint) for most reliable connection
- USB connection shows MAC address instead of USB path (camera network mode issue)

## 🛠️ Troubleshooting

### Connection Timeout
- Ensure camera and Mac are on same Wi-Fi network
- Check that PC Remote mode is enabled on camera
- Try skipping fingerprint verification (option 2)

### Application Crashes
- Use option 2 to skip fingerprint retrieval
- Verify camera is reachable on network
- Check camera Wi-Fi settings

### Camera Not Detected
- Verify camera Wi-Fi is enabled
- Check network connectivity
- Restart both camera and application

## 📜 License

This project uses the Sony Camera Remote SDK which has its own licensing terms. See the original SDK documentation for details.

Open source components:
- libssh2 (BSD License)
- OpenCV (Apache 2.0)
- libusb (LGPL)

## 🤝 Contributing

This is a private/personal build. For official Sony SDK support, refer to Sony's documentation.

## 📧 Support

For SDK-related questions, refer to:
- Camera_Remote_SDK_Readme_v2.00.00.pdf
- CrSDK_API_Reference_v2.00.00.zip
- RemoteSampleApp_IM_v2.00.00.pdf

---

**Last Updated**: October 22, 2025  
**Build Status**: ✅ Tested and working with Sony ILCE-7RM5

