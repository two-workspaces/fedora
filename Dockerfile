FROM linuxserver/webtop:fedora-xfce-9741a20c-ls16

# MAX_RES capped the old base's Xvfb (15360x8640 pinned ~600 MB). Selkies 2.3 starts its own
# Xvfb and sizes the screen to the viewer's window, so MAX_RES no longer applies. Kept for older bases.
# Xfce, not KDE: fedora-kde had 4 OOM kills idle at 512 MB (2026-11-08), Xfce none at ~245 MB.
ENV MAX_RES=3840x2160

# The Selkies 2.3 base has no nginx: Selkies serves the desktop itself, asking for
# CUSTOM_USER / PASSWORD (basic auth) on everything but its own GET /api/health, the template's
# healthcheck path. It listens on loopback :3002 here, behind railway-proxy on Railway's port, which
# relays it untouched and keeps answering the old /healthcheck path that services deployed from
# this repo still probe after an update.
ENV CUSTOM_PORT=3002 SELKIES_ADDR=127.0.0.1
COPY root/ /
RUN chmod +x /custom-services.d/drop-file-cache /custom-services.d/railway-proxy /usr/local/bin/drop-file-cache /usr/local/bin/railway-proxy
