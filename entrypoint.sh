#!/bin/bash
set -e

echo "Starting virtual display, VNC, noVNC, and Chromium with CDP..."
echo "  Display:    ${DISPLAY}"
echo "  Resolution: ${SCREEN_WIDTH}x${SCREEN_HEIGHT}x${SCREEN_DEPTH}"
echo "  CDP Port:   ${CDP_PORT}"
echo "  VNC Port:   5900"
echo "  noVNC Port: 6080"
echo ""
echo "Connect via:"
echo "  CDP:   ws://localhost:${CDP_PORT}"
echo "  noVNC: http://localhost:6080/vnc.html"

exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf
