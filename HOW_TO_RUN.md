# Sony Camera Remote SDK - How to Run

## Build Status
✅ **Build Successful!**

The application has been successfully built and is ready to use.

## Application Location
- **Executable**: `/Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release/RemoteCli`
- **Required Libraries**: All necessary libraries are automatically copied to the Release folder

## How to Run with USB Connection

### Step 1: Prepare Your Camera
1. **Connect your Sony camera to your Mac via USB cable**
2. **Set the camera to USB connection mode**:
   - On most Sony cameras, go to: `Menu` → `Network` → `PC Remote` → `PC Remote Function` → `On`
   - Or: `Menu` → `Network` → `USB Connection` → `PC Remote`
   - The exact menu path may vary depending on your camera model

### Step 2: Run the Application

Open Terminal and run:

```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

### Step 3: Using the Application

Once the camera is detected, you'll see:
```
RemoteSampleApp v2.00.00 running...

Remote SDK version: 2.0.00
Initialize Remote SDK...
Working directory: /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
Remote SDK successfully initialized.

Enumerate connected camera devices...
Camera enumeration successful. 1 detected.

[1] [Your Camera Model] ([Camera ID])

Connect to camera with input number...
input>
```

Type `1` and press Enter to connect to your camera.

### Available Commands

After connecting to the camera, you can use various commands. Type `?` or `help` to see available commands. Common commands include:

- **Take a photo**: Use the shutter command
- **Get camera settings**: View current camera properties
- **Change settings**: Modify ISO, aperture, shutter speed, etc.
- **Download images**: Transfer photos from the camera
- **Disconnect**: Safely disconnect from the camera

## Troubleshooting

### Camera Not Detected

If the camera is not detected:

1. **Check USB Connection**: Ensure the USB cable is properly connected
2. **Camera Settings**: Verify that PC Remote mode is enabled on your camera
3. **Camera Lock**: Make sure the camera is not locked or in sleep mode
4. **USB Port**: Try a different USB port
5. **USB Cable**: Use the original Sony USB cable or a high-quality replacement
6. **Permissions**: macOS may prompt for USB access permissions - make sure to allow them

### Library Loading Issues

If you get library loading errors, ensure you're running the executable from the Release directory where all the required libraries are located:

```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

## Supported Camera Models

This SDK supports Sony cameras with PC Remote functionality via USB. Check your camera manual or the SDK documentation (`Camera_Remote_SDK_Readme_v2.00.00.pdf`) for the complete list of supported models.

## Additional Information

- **SDK Version**: 2.00.00
- **Build Configuration**: Release (optimized)
- **Architecture**: ARM64 (Apple Silicon)
- **macOS Version**: Compatible with macOS 12.1 (Monterey) and later

## Rebuilding

If you need to rebuild the application:

```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build
xcodebuild -project RemoteCli.xcodeproj -configuration Release build
```

Or open the Xcode project:

```bash
open /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/RemoteCli.xcodeproj
```

Then build from Xcode using Cmd+B.

## Support

For more detailed information about the SDK API and camera features, refer to:
- `Camera_Remote_SDK_Readme_v2.00.00.pdf`
- `CrSDK_API_Reference_v2.00.00.zip`
- `RemoteSampleApp_IM_v2.00.00.pdf`

---

**Note**: Make sure your camera firmware is up to date for best compatibility with the SDK.

