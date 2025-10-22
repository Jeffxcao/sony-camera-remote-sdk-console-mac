# Connection Timeout Troubleshooting for Sony ILCE-7RM5

## 🔍 Problem Identified

Your camera **ILCE-7RM5** is being detected as a **Network/IP device** (showing MAC address `D085E014E28B`) instead of a **USB device**. This causes the connection to time out because the SDK is trying to connect via network protocol even though it's physically connected via USB.

## ✅ Solutions

### Solution 1: Change Camera USB Connection Mode (Recommended)

Your camera needs to be set to the correct USB mode:

1. **Turn OFF** the camera
2. Connect the USB cable
3. **Turn ON** the camera
4. Go to camera menu and navigate to:
   - **Menu** → **Network** → **USB Connection Mode** → **PC Remote**
   - Or: **Menu** → **Setup** → **USB** → **USB Connection** → **PC Remote**
   - Or: **Menu** → **Network** → **PC Remote** → **USB Connection** (not Wi-Fi)

5. **Important**: Make sure **Wi-Fi** or **Network** features are **DISABLED** or set to off

The key is ensuring the camera uses USB protocol, not network protocol over USB.

### Solution 2: Disable Camera Network Features

If the camera is trying to use network protocol:

1. **Menu** → **Network** → **Wi-Fi** → **Off**
2. **Menu** → **Network** → **Bluetooth** → **Off** (if applicable)
3. **Menu** → **Network** → **PC Remote** → **PC Remote Function** → **Off**
4. Then set: **Menu** → **USB** → **USB Connection** → **PC Remote**

This ensures the camera only uses USB protocol.

### Solution 3: Check USB Cable and Connection

1. **Disconnect** the camera USB cable
2. **Turn OFF** the camera completely
3. **Close** the RemoteCli application
4. Use the **original Sony USB cable** (USB-C to USB-A or USB-C to USB-C depending on your camera)
5. Connect the cable **directly to the Mac** (avoid USB hubs)
6. **Turn ON** the camera
7. Wait for the camera to fully boot
8. Run the application

### Solution 4: Reset Camera Network Settings

Sometimes network settings can interfere:

1. **Menu** → **Network** → **Reset Network Settings**
2. Confirm the reset
3. Turn off the camera
4. Reconnect via USB
5. Set to USB PC Remote mode only

## 🔬 Diagnostic Steps

### Check What Mode Camera Is In

Run the application and look at the output when the camera is detected:

```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

**What you see now:**
```
[1] ILCE-7RM5 (D085E014E28B)  ← MAC Address = Network mode ❌
```

**What you SHOULD see for USB:**
```
[1] ILCE-7RM5 (/dev/cu.usbserial-XXXXX)  ← USB device path ✅
```
or
```
[1] ILCE-7RM5 (SERIALNUMBER)  ← USB Serial number ✅
```

### Verify USB Connection on Mac

Check if the camera is visible as a USB device:

```bash
system_profiler SPUSBDataType | grep -A 10 Sony
```

You should see something like:
```
Sony Corporation:
  Product ID: 0x0xxx
  Vendor ID: 0x054c (Sony Corporation)
  ...
```

### Check System Logs for USB Events

```bash
log show --predicate 'eventMessage contains "USB"' --last 5m | grep -i sony
```

## 🎯 Specific Steps for ILCE-7RM5 (Alpha 7R V)

For your specific camera model:

1. **Power on** the camera
2. Press **MENU** button
3. Navigate to: **Network** tab (globe icon)
4. Select **USB Connection Mode**
5. Choose: **PC Remote** (not Mass Storage, not MTP)
6. Exit menu
7. The camera should show "PC Remote" or "Remote Control" on screen

**Alternative path:**
- **MENU** → **Setup** (toolbox icon) → **USB** → **PC Remote**

## ⚠️ Common Issues with 7R V

The Sony Alpha 7R V (ILCE-7RM5) has both USB and Network capabilities and can sometimes default to network mode even when connected via USB. This is particularly common if:

- Wi-Fi was previously configured
- Network settings are still active
- Camera firmware is in network-priority mode

## 🔧 Advanced: Force USB Mode Detection

If the camera keeps being detected as network device, you may need to:

1. **Factory reset** the camera network settings
2. Ensure camera firmware is up to date
3. Try a different USB port on your Mac
4. Check if any camera software (Sony Imaging Edge) is running and close it

## 📝 Test Connection

After making changes:

1. Disconnect USB cable
2. Turn off camera
3. Turn on camera
4. Wait 5 seconds
5. Connect USB cable
6. Run RemoteCli
7. Check if camera shows with a device path instead of MAC address

## 🆘 If Still Not Working

If the camera is still detected as network device:

### Check Camera Display
- The camera LCD should show "PC Remote" or similar when correctly connected
- If it shows "USB Connected" or "Mass Storage", the mode is wrong

### Try USB Tethering Software
- Sony's official Imaging Edge Desktop uses the same SDK
- If that works but RemoteCli doesn't, there may be a driver issue

### Check macOS Permissions
Go to: **System Settings** → **Privacy & Security** → **USB**
- Ensure Terminal or your application has USB access

### Reinstall USB Drivers
The Sony SDK includes libusb. If needed:
```bash
brew install libusb
```

## 📊 Expected Behavior

**Correct USB Connection:**
```
RemoteSampleApp v2.00.00 running...
Remote SDK version: 2.0.00
Initialize Remote SDK...
Remote SDK successfully initialized.

Enumerate connected camera devices...
Camera enumeration successful. 1 detected.

[1] ILCE-7RM5 (USB_SERIAL_OR_PATH)  ← Not a MAC address

Connect to camera with input number...
input> 1

[USB Connection established]  ← Should connect without timeout
```

## 💡 Quick Fix Checklist

- [ ] Camera is in **PC Remote** mode (not Mass Storage)
- [ ] Camera **Wi-Fi is OFF**
- [ ] Camera **Network settings disabled**
- [ ] Using **original Sony USB cable**
- [ ] Connected **directly to Mac** (no hub)
- [ ] Camera fully **powered on** before connecting
- [ ] **No other Sony software** running (Imaging Edge, etc.)
- [ ] macOS has **USB permissions** for the app

---

**Next Step**: Try Solution 1 first, then restart both camera and application.

