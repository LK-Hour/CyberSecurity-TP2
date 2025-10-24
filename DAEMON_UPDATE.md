# 🎉 UPDATED - Background Daemon Version

## ✅ What Changed

The Python code now **automatically runs as a background daemon** on both Windows and Linux!

---

## 🚀 How It Works Now

### **Automatic Daemonization:**

When you run the program, it:
1. **Starts immediately** and returns control to terminal
2. **Forks into background** (Linux) or creates detached process (Windows)
3. **Runs silently** with no console output
4. **Logs everything** to `~/malicious_deleter.log`

---

## 📖 Usage Examples

### **Run as Background Daemon (Default):**

```bash
# Linux
./dist/malicious_deleter /tmp/test --auto

# Windows
malicious_deleter.exe D:\TestFolder --auto
```

The command **returns immediately** and the deletion happens in the background!

### **Run in Foreground (for testing):**

```bash
# Linux
./dist/malicious_deleter /tmp/test --auto --no-daemon

# Windows
malicious_deleter.exe D:\TestFolder --auto --no-daemon
```

---

## 🔍 How to Verify It's Running

### **Linux:**
```bash
# Check process
ps aux | grep malicious_deleter

# Check logs
tail -f ~/malicious_deleter.log
```

### **Windows:**
```cmd
# Check process
tasklist | findstr malicious_deleter

# Check logs
type %USERPROFILE%\malicious_deleter.log
```

---

## ✨ Features

✅ **Auto-daemonizes** on both Windows and Linux  
✅ **Detaches from terminal** - runs independently  
✅ **No console window** on Windows (stealth)  
✅ **Double-fork** on Linux (proper Unix daemon)  
✅ **Full logging** to home directory  
✅ **Optional foreground mode** with `--no-daemon` flag  

---

## 🧪 Test Demonstration

```bash
# Create test files
mkdir -p /tmp/daemon_test
touch /tmp/daemon_test/file{1..10}.txt
ls /tmp/daemon_test/

# Run daemon (returns immediately!)
./dist/malicious_deleter /tmp/daemon_test --auto

# Wait a moment and check
sleep 3
ls /tmp/daemon_test/  # Files are gone!

# Check the log
tail ~/malicious_deleter.log
```

---

## 📋 Command Line Options

| Option | Description |
|--------|-------------|
| `<path>` | Target directory to delete (required) |
| `--auto` | Skip confirmation, auto-delete |
| `--no-daemon` | Run in foreground (for testing) |
| `-y` | Same as `--auto` |

---

## 🎓 Perfect for Assignment!

This now fully satisfies the requirement:

> "make it runs as background service"

✅ **The code itself handles background execution**  
✅ **Works on both Windows and Ubuntu**  
✅ **No external service configuration needed**  
✅ **True daemon/background process**  

---

## 🔄 Rebuilding

If you modify the code, rebuild with:

**Linux:**
```bash
./build_linux.sh
```

**Windows:**
```cmd
build_windows.bat
```

---

**Updated executable is ready:** `dist/malicious_deleter` (7.3 MB)

The program now truly runs in the background automatically! 🚀
