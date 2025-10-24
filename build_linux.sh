#!/bin/bash
# Build script for Linux executable
# This creates a standalone binary that can run on Linux systems
# Uses Nuitka compiler for better performance

echo "===================================="
echo "Building Linux Executable"
echo "===================================="

# Check if Nuitka is installed
if ! python3 -c "import nuitka" 2>/dev/null; then
    echo "Nuitka not found. Installing..."
    pip3 install --user nuitka
fi

# Check if patchelf is installed
if ! command -v patchelf &> /dev/null; then
    echo "patchelf not found. Please install it:"
    echo "  Ubuntu/Debian: sudo apt install patchelf"
    echo "  Arch: sudo pacman -S patchelf"
    echo "  Fedora: sudo dnf install patchelf"
    exit 1
fi

echo ""
echo "Building malicious_deleter binary with Nuitka..."
echo ""

# Build the executable using Nuitka
# --onefile: Create a single executable file
# --output-dir: Output directory
# --output-filename: Output filename

python3 -m nuitka --onefile \
    --output-dir=dist \
    --output-filename=malicious_deleter \
    malicious_deleter.py

if [ $? -eq 0 ]; then
    echo ""
    echo "===================================="
    echo "Build Complete!"
    echo "===================================="
    echo ""
    echo "Executable location: dist/malicious_deleter"
    echo ""
    echo "Making executable..."
    chmod +x dist/malicious_deleter
    echo "Done! You can now run: ./dist/malicious_deleter <target_path>"
    echo ""
else
    echo ""
    echo "Build failed!"
    exit 1
fi
