#!/bin/bash
# Setup Linux systemd service
# This makes the program run as a background service

echo "===================================="
echo "Setting Up Linux Background Service"
echo "===================================="

# Configuration
INSTALL_DIR="/opt/malicious-deleter"
EXE_NAME="malicious_deleter"
SERVICE_NAME="malicious-deleter.service"
TARGET_PATH="/tmp/test"

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "ERROR: This script must be run as root (use sudo)"
    exit 1
fi

# Check if executable exists
if [ ! -f "dist/$EXE_NAME" ]; then
    echo "ERROR: Executable not found at dist/$EXE_NAME"
    echo "Please run build_linux.sh first!"
    exit 1
fi

echo ""
echo "Configuration:"
echo "  Install Directory: $INSTALL_DIR"
echo "  Target Path: $TARGET_PATH"
echo "  Service Name: $SERVICE_NAME"
echo ""

# Create installation directory
echo "Creating installation directory..."
mkdir -p "$INSTALL_DIR"

# Copy executable
echo "Copying executable..."
cp "dist/$EXE_NAME" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$EXE_NAME"

# Update service file with correct paths
echo "Creating service file..."
cat > /etc/systemd/system/$SERVICE_NAME << EOF
[Unit]
Description=Malicious File Deleter Service
After=network.target

[Service]
Type=oneshot
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=$INSTALL_DIR/$EXE_NAME $TARGET_PATH --auto
StandardOutput=journal
StandardError=journal
RemainAfterExit=no

[Install]
WantedBy=multi-user.target
EOF

# Reload systemd
echo "Reloading systemd..."
systemctl daemon-reload

# Enable service
echo "Enabling service..."
systemctl enable $SERVICE_NAME

echo ""
echo "===================================="
echo "Service Setup Complete!"
echo "===================================="
echo ""
echo "Service commands:"
echo "  Start:   sudo systemctl start malicious-deleter"
echo "  Stop:    sudo systemctl stop malicious-deleter"
echo "  Status:  sudo systemctl status malicious-deleter"
echo "  Disable: sudo systemctl disable malicious-deleter"
echo "  Logs:    sudo journalctl -u malicious-deleter"
echo ""
echo "To change target path:"
echo "  1. Edit /etc/systemd/system/$SERVICE_NAME"
echo "  2. Run: sudo systemctl daemon-reload"
echo ""
echo "Note: Service will run at system startup"
echo ""
