# Herdr app documentation

This app runs [herdr](https://herdr.dev), a terminal workspace manager for
coding agents. You can reach it two ways:

- **Web terminal:** open `Herdr` in the Home Assistant sidebar. It runs `herdr`
  in your browser through Home Assistant ingress.
- **SSH:** connect to port `2222` with a key from `authorized_keys`, then run
  `herdr`, or attach from your own computer with `herdr --remote`.

Both ways attach to the same persistent herdr session. Panes keep running when
you close the browser tab or detach with `ctrl+b q`.

## Included

- `herdr` 0.9.5, the terminal workspace UI
- [herdr-core](https://github.com/herdrdev/herdr-core) 0.1.23 (`hc`), which
  runs programs and agents in terminals that stay alive. The app starts its
  core at boot. Run `hc --help`, or give an agent `hc --skill`.
- The herdr agent skill (`herdr --skill`) with the
  [agent guide](https://herdr.dev/agent-guide.md) as
  `references/agent-guide.md`. Both come from the herdr 0.9.5 release.
- The [Home Assistant CLI](https://github.com/home-assistant/cli) 6.2.0
  (`ha`), ready to use in the web terminal, SSH sessions and every herdr
  pane, for example `ha core check`, `ha apps`, `ha backups new`.

At start, the app links the skill into `~/.claude/skills/herdr` and
`~/.agents/skills/herdr`. If you replace either link with your own directory,
the app keeps your copy.

Coding agents themselves (Claude Code, Codex and others) are not included.
Only `/data` survives restarts and updates: anything installed elsewhere, for
example with `apk add`, is gone after the app restarts.

Supported architectures: `amd64` and `aarch64`. herdr does not publish builds
for 32-bit ARM.

## Configuration

- `authorized_keys`: list of SSH public keys allowed to log in as `root`.
  While this list is empty, SSH accepts no logins. Password login is always
  disabled.

Example options:

```yaml
authorized_keys:
  - ssh-ed25519 AAAA... you@laptop
```

The SSH port maps to host port `2222` by default. Change it under `Network`
on the app page.

## Remote attach from your computer

With herdr installed locally:

```bash
herdr --remote ssh://root@homeassistant.local:2222
```

herdr uses the `herdr` binary already installed in the app, so it does not
need to install anything on the remote side.

## Data

Everything under `/data` survives restarts and updates:

- `/data/home`: root's home directory, including herdr and herdr-core config,
  sessions, installed agent skills and shell history
- `/data/ssh`: SSH host keys and the generated `authorized_keys` file

## Security

The web terminal and SSH both give a root shell inside the app container. Only
add keys you trust.

The app has Supervisor API access with the `manager` role, so `ha` can manage
apps, backups, Home Assistant Core, the host and OS updates. It cannot change
the security settings of apps or the host's SSH keys. Every shell and coding
agent in the app has these rights: an agent can restart Home Assistant or
remove an app. The role lowers the app's security rating by one.

The web terminal is only reachable through Home Assistant ingress, which
handles login. Inside the app, `ttyd` listens on loopback only, and nginx on the
ingress port accepts connections from the Supervisor (`172.30.32.2`) and
nothing else.

## Known limitations

- 32-bit ARM is not supported: herdr publishes no builds for it.
- Coding agents are not included, and only `/data` survives restarts.
- The app is marked experimental.

## Support

Report problems at
<https://github.com/thimslugga/haos-apps-thimslugga/issues>. For herdr itself,
see <https://herdr.dev>.

## License

This app is MIT licensed. herdr and herdr-core are Apache-2.0; the herdr-core
license and third-party notices are in `/usr/share/licenses/herdr-core` inside
the app.
