# GPSD

Run [gpsd](https://gpsd.io) against a USB or serial GPS receiver and share its
position with Home Assistant on TCP port `2947`.

- Pick the receiver from a dropdown; the app gets access to that device only.
- gpsd opens the receiver read-only and never writes to it.
- Works with the Home Assistant GPSD integration.

Supported architectures: `amd64` and `aarch64`. See the Documentation tab for
setup.
