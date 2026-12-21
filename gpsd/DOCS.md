# GPSD app documentation

This app runs `gpsd` against a USB or serial GPS receiver and serves it on TCP
port `2947`, for the Home Assistant GPSD integration or any gpsd client.

## Installation

1. Plug in the GPS receiver.
2. Install the app, open its **Configuration** tab, and select the receiver
   under **GPS device**.
3. Start the app and check its **Log** tab for `Starting gpsd...`.

## Configuration

- `device` (required): the serial port of the receiver. The dropdown lists the
  serial devices on the system. Prefer a path under `/dev/serial/by-id/`, which
  stays the same across reboots, for example
  `/dev/serial/by-id/usb-u-blox_AG_-_www.u-blox.com_u-blox_7_-_GPS_GNSS_Receiver-if00`.
- `baud`: serial speed of the receiver, from `1200` to `921600`. Most USB
  receivers use `9600`.
- `gpsd_options` (optional): extra `gpsd` flags, for example `-D 2` for debug
  logging. The app always runs gpsd with `-N -G -S 2947 -b -n -s <baud>`, so do
  not repeat those. `-n` makes gpsd poll the receiver before a client
  connects, so a fix is ready when Home Assistant asks.

Example options:

```yaml
device: /dev/serial/by-id/usb-u-blox_AG_-_www.u-blox.com_u-blox_7_-_GPS_GNSS_Receiver-if00
baud: 9600
```

## Home Assistant integration

After starting the app:

1. Open **Settings** > **Devices & services**.
2. Select **Add integration** and search for **GPSD**.
3. Use:
   - Host: the app hostname shown on the app page, for example
     `0d84d441-gpsd`
   - Port: `2947`

Do not use `127.0.0.1` here. The integration runs in Home Assistant Core and
connects to the app over the internal app network.

## Watchdog

With the watchdog on, the Supervisor checks that port `2947` accepts
connections and restarts the app if it does not. The app also stops if gpsd
crashes, so the watchdog can restart it.

## Known limitations

- 32-bit ARM (`armv7`, `armhf`) is no longer supported. Home Assistant has
  deprecated it, and its base images are no longer updated.
- Port `2947` is exposed on the host, and gpsd has no authentication. Anyone
  on your network can read the position. Turn the port off under **Network** if
  only Home Assistant needs it; the integration uses the internal network.

## Support

Report problems at
<https://github.com/thimslugga/haos-apps-thimslugga/issues>.

## License

This app is MIT licensed. gpsd is BSD-2-Clause licensed.
