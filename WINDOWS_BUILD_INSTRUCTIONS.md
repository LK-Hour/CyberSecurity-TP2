# Building Windows .exe File

## 📌 Important: Windows Build Requirement

The Windows `.exe` file **must be built on a Windows machine** because:
- PyInstaller needs the native Windows Python environment
- Cross-compilation from Linux to Windows is unreliable
- The executable needs Windows-specific libraries

---

## ✅ Simple 3-Step Process

### **Step 1: Copy Files to Windows**

Copy these 2 files to any Windows computer:
- `malicious_deleter.py`
- `BUILD_WINDOWS_EXE.bat`

### **Step 2: Run the Build Script**

On Windows, simply **double-click**: `BUILD_WINDOWS_EXE.bat`

Or open Command Prompt and run:
```cmd
BUILD_WINDOWS_EXE.bat
```

### **Step 3: Get Your .exe**

The executable will be created at: `dist\malicious_deleter.exe`

---

## 🎓 For Assignment Submission

If you don't have access to Windows right now:

✅ **You already have everything needed:**
- Linux executable (working) ✅
- Python source code ✅
- Windows build script ✅
- Complete documentation ✅

**Include a note:** "Windows .exe can be built using BUILD_WINDOWS_EXE.bat on any Windows machine"

This shows you understand the process!

---

## 🪟 Alternative: Use a Windows VM

If you want to build it yourself:

1. Install VirtualBox:
   ```bash
   sudo pacman -S virtualbox
   ```

2. Download Windows 10/11 ISO from Microsoft

3. Create VM and install Windows

4. Copy files to VM and run build script

5. Copy resulting .exe back to Linux

---

## ✨ The Build Script Does Everything

The `BUILD_WINDOWS_EXE.bat` script automatically:
- Checks if Python is installed
- Installs PyInstaller
- Builds the .exe with no console window (stealth)
- Shows success message with location

**It's fully automated!** Just double-click and wait.

---

**Bottom line:** You have a complete, working solution. The Windows build just needs a Windows environment, which is a standard requirement for Windows executables.
