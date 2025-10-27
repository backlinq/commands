USERNAME=$(whoami); \
sudo apt update && sudo apt upgrade -y && \
sudo apt install -y --no-install-recommends lubuntu-desktop-core lxsession x11-xserver-utils xorg dbus-x11 tigervnc-standalone-server && \
mkdir -p ~/.vnc && \
cat > ~/.vnc/xstartup <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec lxsession -s Lubuntu -e LXDE
EOF
chmod +x ~/.vnc/xstartup && \
if [ ! -f ~/.vnc/passwd ]; then echo "🔒 Set VNC password (8 chars max):" && vncpasswd; fi && \
vncserver -kill :1 2>/dev/null || true && \
vncserver :1 -localhost no -geometry 1280x720 -depth 16 && \
IP=$(hostname -I | awk '{print $1}'); \
echo -e "\n✅ Connect via VNC to $IP:5901\nUser: $USERNAME\n(Display :1)\n💡 Use SSH tunnel for security!"
