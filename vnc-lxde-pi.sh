bash -c 'set -e; sudo apt update && sudo apt upgrade -y; sudo apt install -y lubuntu-desktop-core lxsession x11-xserver-utils xorg dbus-x11 tigervnc-standalone-server tigervnc-common; mkdir -p ~/.vnc; cat > ~/.vnc/xstartup << "EOF"
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec startlxde
EOF
chmod +x ~/.vnc/xstartup; chown $USER:$USER ~/.vnc/xstartup; if [ ! -f ~/.vnc/passwd ]; then echo "🔒 Set VNC password (8 chars max):"; vncpasswd; else echo "✅ VNC password exists."; fi; vncserver -kill :1 2>/dev/null || true; vncserver :1 -localhost no -geometry 1280x720 -depth 16; IP=$(hostname -I | awk "{print \$1}"); echo "=================================="; echo "LXDE + VNC ready! Connect to $IP:5901"; echo "User: $USER | Display: :1"; echo "Use SSH tunnel for security!"; echo "=================================="'
