# Herdr

Run [herdr](https://herdr.dev) and
[herdr-core](https://github.com/herdrdev/herdr-core) on Home Assistant OS: a
terminal workspace where coding agents keep running after you close the
browser or disconnect SSH.

- Open herdr from the Home Assistant sidebar, or attach over SSH with
  `herdr --remote`.
- Ships the herdr agent skill and agent guide, linked into the skill
  folders of Claude Code and other agents.
- Includes the Home Assistant CLI (`ha`) with the Supervisor `manager` role,
  so agents and shells can manage apps, backups and Core.
- Keeps its home directory, sessions and SSH keys in the app's data folder.

Supported architectures: `amd64` and `aarch64`. See the Documentation tab for
setup and security notes.
