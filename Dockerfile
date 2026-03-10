FROM debian:bookworm-slim

USER root

# Install Chromium, X11 display server, VNC server, web-based VNC client, and process management
# - chromium: Google Chromium browser
# - Xvfb: Virtual X11 display server (headless display)
# - x11vnc: VNC server to access the X11 display
# - noVNC: Web-based VNC client accessible via browser
# - websockify: WebSocket proxy for noVNC
# - supervisor: Process management for running multiple services
# - fluxbox: Lightweight window manager for the X11 session
# - dbus-x11: D-Bus session bus for X11 applications
RUN apt-get update && apt-get install -y \
    chromium \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    supervisor \
    fluxbox \
    dbus-x11 \
    socat \
    && rm -rf /var/lib/apt/lists/*

# Create user for running the application
RUN useradd -m -s /bin/bash pwuser

# Create directories for supervisor and logs with proper permissions
RUN mkdir -p /var/log/supervisor /var/run/supervisor \
    && chown -R pwuser:pwuser /var/log/supervisor /var/run/supervisor

# Set display and screen environment variables
ENV DISPLAY=:99
ENV SCREEN_WIDTH=1920
ENV SCREEN_HEIGHT=1080
ENV SCREEN_DEPTH=24
ENV CDP_PORT=9222
ENV HOME=/home/pwuser

# Copy configuration files and scripts
COPY --chmod=755 supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# Give pwuser access to home directory
RUN chown -R pwuser:pwuser /home/pwuser

# Switch to non-root user
USER pwuser

# Expose ports:
# 9222 - Chromium CDP remote debugging port
# 5900 - VNC server (internal, used by noVNC)
# 6080 - noVNC web interface
EXPOSE 9222 5900 6080

ENTRYPOINT ["/entrypoint.sh"]
