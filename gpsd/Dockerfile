ARG BUILD_FROM=ghcr.io/home-assistant/base:3.24
FROM ${BUILD_FROM}

# gpsd, plus its clients (gpspipe, cgps) for troubleshooting from a shell
RUN \
  apk add --no-cache gpsd gpsd-clients

# s6-overlay services (init-gpsd, gpsd)
COPY rootfs /
