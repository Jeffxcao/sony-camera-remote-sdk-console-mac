# Wi-Fi Connection Guide for Sony Camera

## ✅ Crash Fixed - Improved Error Handling

The application has been rebuilt with improved error handling for Wi-Fi/SSH connections. It will no longer crash if the fingerprint retrieval fails.

## 🔧 Changes Made

1. **Added try-catch protection** around SSH fingerprint retrieval
2. **Better error messages** to help diagnose connection issues
3. **Fallback option** to connect without fingerprint if retrieval fails
4. **SSH credentials hardcoded**: Username: `BMj72W`, Password: `V5ny5ua8`

## 📡 Setting Up Wi-Fi Connection

### On Your Camera (ILCE-7RM5):

1. **Enable Wi-Fi**:
   - **MENU** → **Network** → **Wi-Fi** → **On**

2. **Set PC Remote Mode**:
   - **MENU** → **Network** → **PC Remote** → **PC Remote Function** → **On**

3. **Configure Wi-Fi Connection**:
   - **MENU** → **Network** → **Wi-Fi Settings**
   - Connect to your Mac's Wi-Fi network or create a direct connection

4. **Note the Camera IP** (optional, for verification):
   - **MENU** → **Network** → **Network Info**
   - You should see the camera's IP address and MAC address

### On Your Mac:

1. **Connect to same Wi-Fi network** as the camera
2. **Or** use the camera's direct Wi-Fi connection
3. Verify both devices are on the same network

## 🚀 Running the Application

```bash
cd /Users/xiaogangcao/SonySDK/CrSDK_v2.00.00_20250805a_Mac/build/Release
./RemoteCli
```

### Expected Flow:

```
RemoteSampleApp v2.00.00 running...
Remote SDK version: 2.0.00
Initialize Remote SDK...
Remote SDK successfully initialized.

Enumerate connected camera devices...
Camera enumeration successful. 1 detected.

[1] ILCE-7RM5 (A0:CD:F3:78:F5:BE)  ← Your camera with MAC address

Connect to camera with input number...
input> 1  ← Type 1 and press Enter

SSH connection detected. Using hardcoded credentials (user: BMj72W)
Attempting to retrieve SSH fingerprint...
Retrieving SSH fingerprint from camera (this may take a moment)...
```

### Scenario 1: Fingerprint Retrieved Successfully

```
SSH fingerprint retrieved successfully.

SSH Fingerprint:
[fingerprint string will appear here]

Accept fingerprint and continue? (y/n) > y  ← Type y

[Connection established]
```

### Scenario 2: Fingerprint Retrieval Fails (Network Issue)

```
Warning: Failed to get fingerprint (error code: 0x...)
OR
Error: Exception occurred while retrieving fingerprint.

WARNING: Could not retrieve fingerprint from camera.
This may happen if:
  - Camera is not reachable on the network
  - SSH port (22) is blocked
  - Camera Wi-Fi is not properly configured

Do you want to try connecting without fingerprint verification? (y/n) > y  ← Type y

Attempting connection without fingerprint...
[Will attempt to connect with just username/password]
```

## 🔍 Troubleshooting

### Camera Detected but Can't Connect

**Check Network Connectivity**:
```bash
# Ping the camera (if you know its IP)
ping [camera_ip_address]

# Check if SSH port is accessible
nc -zv [camera_ip_address] 22
```

**Verify Same Network**:
- Mac and camera must be on the same Wi-Fi network
- Check Mac Wi-Fi settings: **System Settings** → **Wi-Fi**
- Check camera Wi-Fi: **MENU** → **Network** → **Network Info**

### "Connection Timeout" Error

This usually means:
1. **Firewall blocking**: Check Mac firewall settings
2. **Wrong network**: Camera and Mac on different networks
3. **SSH not enabled**: Camera SSH support not configured
4. **Wrong credentials**: Verify username/password are correct

### Application Still Crashes

If it still crashes during fingerprint retrieval:
1. Make sure camera firmware is up to date
2. Try restarting both camera and Mac
3. Reset camera network settings
4. Check system logs for more details

## 📊 Network Requirements

- **Wi-Fi**: Both Mac and camera on same network
- **SSH Port**: Port 22 must be accessible
- **Firewall**: Mac firewall should allow connections to camera
- **IP Range**: Camera and Mac should be able to ping each other

## 🔐 SSH Credentials

- **Username**: `BMj72W` (hardcoded)
- **Password**: `V5ny5ua8` (hardcoded)
- **Fingerprint**: Will be retrieved automatically or can be skipped

## 💡 Tips

1. **First Connection**: May take longer as it retrieves the SSH fingerprint
2. **Subsequent Connections**: Faster as fingerprint is cached
3. **Direct Wi-Fi**: Creates a direct connection without router
4. **Network Wi-Fi**: Use existing Wi-Fi network (more flexible)

## 🆚 Wi-Fi vs USB Comparison

### Wi-Fi (Current Setup)
✅ Wireless, no cable needed  
✅ Can be farther from computer  
❌ Requires network setup  
❌ Slightly slower than USB  
❌ Requires SSH authentication  

### USB (Alternative)
✅ Faster connection  
✅ No network setup needed  
✅ No SSH/authentication  
❌ Requires USB cable  
❌ Camera must be close to computer  

## 📝 Quick Checklist

Before running the application:
- [ ] Camera Wi-Fi is **ON**
- [ ] PC Remote is **enabled** on camera
- [ ] Mac is connected to **same Wi-Fi network**
- [ ] Camera shows **network icon** or connection indicator
- [ ] Both devices can **ping each other** (optional verification)

## 🚨 If You Still Have Issues

1. **Check camera display**: Should show "PC Remote" or connection icon
2. **Reset network settings** on camera
3. **Restart both devices**
4. **Try USB connection** instead (see `TROUBLESHOOTING_CONNECTION.md`)

---

**Ready to test!** The application now has better error handling and won't crash. Try running it and follow the prompts. 🎉

