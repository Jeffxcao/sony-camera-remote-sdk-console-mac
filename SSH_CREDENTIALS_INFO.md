# SSH Credentials - Hardcoded Configuration

## ✅ Changes Applied

The application has been modified to use hardcoded SSH credentials for network camera connections.

### Modified File
- **`app/CameraDevice.cpp`** - Lines 150-182

### Hardcoded Credentials
- **Username**: `BMj72W`
- **Password**: `V5ny5ua8`

## How It Works

When connecting to a camera that supports SSH (network connection), the application will:

1. **Automatically use the hardcoded username** instead of "admin"
2. **Skip the password prompt** and use the hardcoded password
3. Display a message: `"Using hardcoded SSH credentials (user: BMj72W)"`

### Before (Original Behavior)
```
Please SSH password > [waiting for user input]
```

### After (New Behavior)
```
Using hardcoded SSH credentials (user: BMj72W)
[automatically connects with hardcoded password]
```

## When These Credentials Are Used

The SSH credentials are **only used** when:
- Camera is detected as a **network device** (IP/Wi-Fi connection)
- Camera has **SSH support enabled**
- This is **NOT used for USB connections** (USB doesn't need SSH)

## Important Notes

⚠️ **Security Warning**: The credentials are now compiled into the application binary. This is convenient but less secure. Do not distribute this binary to untrusted parties.

✅ **USB Connections**: If you're using USB connection (which you mentioned in the timeout issue), these credentials won't be used at all. USB connections don't require SSH authentication.

## Network Connection vs USB Connection

### Network Connection (Uses SSH)
- Camera shows as: `ILCE-7RM5 (MAC_ADDRESS)` like `(D085E014E28B)`
- Uses Wi-Fi or Ethernet
- Requires SSH credentials (now hardcoded)
- May have timeout issues if network is not properly configured

### USB Connection (No SSH)
- Camera shows as: `ILCE-7RM5 (/dev/cu.usbserial-XXXXX)` or `(USB_SERIAL)`
- Direct USB cable connection
- Does NOT use SSH credentials
- No username/password needed

## Your Current Situation

Based on your earlier error showing `ILCE-7RM5 (D085E014E28B)`, your camera is being detected as a **network device** even though it's physically connected via USB. This means:

1. The SSH credentials **WILL be used** by the application
2. The timeout you experienced may be:
   - Network connection issue (Wi-Fi not configured)
   - Camera needs USB mode setting changed
   - Camera is in network mode instead of USB mode

## Recommended Action

To use **USB connection** (faster, no SSH needed):
1. On camera: **MENU** → **Network** → **Wi-Fi** → **OFF**
2. On camera: **MENU** → **USB** → **Connection Mode** → **PC Remote**
3. Restart the camera
4. Run the application

To use **Network connection** (with hardcoded SSH):
1. Ensure camera Wi-Fi is connected to same network as Mac
2. SSH credentials are now hardcoded (no prompt)
3. Application should connect automatically

## Testing

Run the application to test:
```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

Watch for the message:
```
Using hardcoded SSH credentials (user: BMj72W)
```

If you see this message, the hardcoded credentials are being used.

## Reverting Changes

If you need to revert to the original behavior (prompting for password):
1. Edit `app/CameraDevice.cpp`
2. Restore the original password input code
3. Rebuild the application

Original code is documented in the file with comments.

## Build Information

- **Last Build**: October 22, 2025
- **Build Status**: ✅ Successful
- **Modified Files**: 1 (app/CameraDevice.cpp)
- **Credentials Embedded**: Yes

---

**Note**: These credentials will be used automatically for any SSH-enabled camera connection. Make sure the credentials are correct for your specific camera/network setup.

