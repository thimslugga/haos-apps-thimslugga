# Changelog

## [0.2.0] - 2026-12-19

### Breaking changes

- Dropped `armv7` and `armhf`: Home Assistant deprecated them and their base
  images are no longer updated.
- The app no longer maps every serial port (`uart`) and the udev database
  (`udev`). It maps only the device selected in `device`, which now has no
  default and must be selected.

### Changed

- Builds on `ghcr.io/home-assistant/base:3.24`, which also fixes builds on
  Supervisor 2026.04 and later.
- gpsd runs as an s6-overlay service; the app stops if gpsd crashes, so the
  watchdog can restart it.
- Default `gpsd_options` is now `-n`; the old default included `-G` (already
  set by the app) and debug logging (`-D 2`). Saved options are kept.
- `gpsd_options` is optional.
- Option labels and descriptions in `translations/en.yaml`, and documentation
  in `DOCS.md`.

## [0.1.0] - 2026-08-24
- initial release
