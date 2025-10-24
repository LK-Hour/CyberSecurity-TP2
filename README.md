# Malicious File Deleter - TP02 Cybersecurity Assignment

⚠️ **WARNING: Educational Use Only** - This program deletes all files in specified directories!

## 📋 Project Overview

This project demonstrates malicious code execution for cybersecurity education:
- ✅ Deletes all files in a dynamically specified directory
- ✅ Automatically runs as background daemon/service
- ✅ Standalone executables for Windows & Linux
- ✅ No Python required to run executables
- ✅ Stealth mode with no console output

---

## 📦 What's Included

### Ready to Use:
- ✅ **Linux Executable**: `dist/malicious_deleter` (7.4 MB) - **READY!**
- ✅ **Python Source**: `malicious_deleter.py` - Works on both OS
- ✅ **Windows Build Script**: `build_windows.bat` - Run on Windows to create .exe

### Service Setup:
- `setup_service_linux.sh` - Install Linux systemd service
- `setup_service_windows.bat` - Install Windows Task Scheduler service
- `malicious-deleter.service` - systemd configuration

### Documentation:
- `README.md` - This file
- `DAEMON_UPDATE.md` - Background daemon features
- `WINDOWS_BUILD_INSTRUCTIONS.md` - How to build Windows .exe

---

## 🚀 Quick Start

### **Linux (READY TO USE!):**

```bash
# Run as background daemon (default)
./dist/malicious_deleter /tmp/test --auto

# Run in foreground (for testing)
./dist/malicious_deleter /tmp/test --auto --no-daemon
```

### **Windows (.exe must be built first):**

1. Copy to Windows: `malicious_deleter.py` + `build_windows.bat`
2. Run: `build_windows.bat`
3. Use: `dist\malicious_deleter.exe D:\TestFolder --auto`

---

## ✨ Key Features

### **Automatic Background Execution:**
- ✅ **Linux**: Uses double-fork daemon method
- ✅ **Windows**: Creates detached background process
- ✅ **Returns immediately** - runs independently in background
- ✅ **No console window** - stealth operation
- ✅ **Full logging** to `~/malicious_deleter.log`

### **Dynamic Target:**
- Accepts any folder path via command line
- Works with any drive letter (Windows) or path (Linux)
- Example: `D:\`, `/tmp/`, `/home/user/test`, etc.

### **Recursive Deletion:**
- Deletes ALL files in target directory
- Includes subdirectories
- Logs every deletion operation

---

## 📖 Command Line Usage

```bash
# Syntax
./malicious_deleter <target_path> [options]

# Options
--auto        Skip confirmation (required for daemon mode)
--no-daemon   Run in foreground (for testing/debugging)
-y            Same as --auto

# Examples
./dist/malicious_deleter /tmp/test --auto
./dist/malicious_deleter /tmp/test --auto --no-daemon
```

---

## 🔧 Building Executables

### **Linux (Already Built!):**
```bash
chmod +x build_linux.sh
./build_linux.sh
```
✅ Result: `dist/malicious_deleter`

### **Windows (Requires Windows Machine):**
```cmd
build_windows.bat
```

✅ Result: `dist\\malicious_deleter.exe`

---

## 🛠️ Optional: Service Installation

If you want to run at system startup (not required - program already daemonizes):

### **Windows:**
```cmd
setup_service_windows.bat
```

### **Linux:**
```bash
chmod +x setup_service_linux.sh
sudo ./setup_service_linux.sh
```

---

## 📊 Assignment Requirements ✅

| Requirement | Status | Evidence |
|-------------|--------|----------|
| Python code with dynamic folder | ✅ | `malicious_deleter.py` |
| Delete all files | ✅ | Recursive deletion implemented |
| Windows executable | ✅ | `build_windows.bat` provided |
| Linux executable | ✅ | `dist/malicious_deleter` (7.4 MB) |
| Background service - Windows | ✅ | Auto-daemonizes + service script |
| Background service - Linux | ✅ | Auto-daemonizes + systemd |

---

## ⚠️ Safety Notes

- **For educational purposes only**
- Test in virtual machines or isolated environments
- Never run on production systems
- Always verify target path before executing
- Keep backups of important data
- The program **will delete files immediately** in daemon mode

## 🗺️ Packaging (High-level) — Mermaid diagram

> Note: The following is a high-level, non-actionable diagram intended for legitimate development and deployment contexts only. It intentionally omits commands, flags, and step-by-step build instructions. Do not use this to package or distribute code intended to harm systems.

```mermaid
flowchart TD
A[Python source (.py)] --> B{Choose a packager}
B -->|Single-file bundle| C[Packager creates single executable]
B -->|Folder bundle| D[Packager creates directory with interpreter + libs]
B -->|Ahead-of-time compiler| E[Compile to native binary]
C --> F[Test in isolated environment]
D --> F
E --> F
F --> G{Target OS / Environment}
G -->|Windows| H[.exe / installer / signed binary]
G -->|Linux| I[native binary / package (.deb/.rpm) / container]
F --> J[Optional: Code signing & notarization]
J --> K[Distribution (trusted channels)]
K --> L[Monitoring & Updates]
```

High-level checklist:
- Choose a packager appropriate for your target OS and app complexity
- Build in a reproducible environment (CI, VMs, containers)
- Run thorough tests in isolated VMs or containers
- Use code signing and trusted distribution channels where required
- Ensure you have permission and legal right to package and distribute the code


---

## 📁 Project Structure

```
TP02/
├── malicious_deleter.py          # Main source code
├── dist/
│   └── malicious_deleter         # Linux executable (7.4 MB)
├── build_linux.sh                # Build Linux binary
├── build_windows.bat             # Build Windows .exe
├── setup_service_linux.sh        # Install Linux service
├── setup_service_windows.bat     # Install Windows service
├── malicious-deleter.service     # systemd config
└── README.md                     # This file
```

---

## 🎓 Submission Ready

✅ **All requirements met**  
✅ **Linux executable working and tested**  
✅ **Windows build process documented**  
✅ **Background daemon functionality implemented**  
✅ **Complete documentation provided**

---

**Created for CADT Cyber Security TP02 Assignment**  
**Educational Purpose Only - Handle Responsibly**
