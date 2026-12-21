# AGENTS.md

A Home Assistant OS app (add-on) repository. Each top-level app folder holds
one app that the Supervisor builds on the device. Follow the current Home
Assistant app docs: <https://contributors.home-assistant.io/apps/>.

## Layout

| Path                  | Purpose                                                                  |
| --------------------- | ------------------------------------------------------------------------ |
| `repository.yaml`     | Repository name, URL and maintainer shown in the app store.              |
| `gpsd/`               | GPSD app: serves a USB or serial GPS receiver on TCP port 2947.          |
| `herdr/`              | Herdr app: herdr and herdr-core over SSH and an ingress web terminal.    |
| `<app>/config.yaml`   | App configuration read by the Supervisor.                                |
| `<app>/Dockerfile`    | Image build; `ARG BUILD_FROM` defaults to `ghcr.io/home-assistant/base`. |
| `<app>/rootfs/`       | Files copied into the image, including s6-overlay services.              |
| `<app>/translations/` | Option and port labels for the Configuration tab.                        |
| `<app>/README.md`     | Short introduction shown in the app store.                               |
| `<app>/DOCS.md`       | Full documentation shown on the Documentation tab.                       |
| `<app>/CHANGELOG.md`  | Changes per version, newest first.                                       |

## Commands

```bash
ryl check .   # YAML
rumdl check . # Markdown
ls-lint       # file and directory names

app=gpsd # or herdr
shellcheck "${app}"/rootfs/etc/s6-overlay/s6-rc.d/*/{run,finish}
hadolint "${app}/Dockerfile"
podman build --build-arg BUILD_ARCH=amd64 "${app}" # build the image locally
```

## Agent skills

| Skill                           | Source                                                                                                             |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `home-assistant-best-practices` | [homeassistant-ai/skills](https://github.com/homeassistant-ai/skills) at `7311f27` (MIT)                           |
| `home-assistant-card`           | [denysdovhan/home-assistant-developer](https://github.com/denysdovhan/home-assistant-developer) at `e2fbf6a` (MIT) |
| `home-assistant-integration`    | [denysdovhan/home-assistant-developer](https://github.com/denysdovhan/home-assistant-developer) at `e2fbf6a` (MIT) |
| `spook`                         | [frenck/spook](https://github.com/frenck/spook/tree/main/plugins/spook/skills/spook) at `5e4ed72` (MIT)            |

Skills live in `.agents/skills/`. `.claude/skills/` holds symlinks to them, so
Claude Code loads the same copy. Load `home-assistant-best-practices` before
writing Home Assistant configuration, automations or dashboards,
`home-assistant-integration` for Python custom integrations,
`home-assistant-card` for custom Lovelace cards, and `spook` when the Home
Assistant instance has the Spook integration. `spook` also triggers on writing
automations, scripts, scenes, templates and dashboards, so it can load next to
`home-assistant-best-practices`. None of them covers apps (add-ons); for those,
follow the Home Assistant app docs linked above.

The skills are vendored unchanged, each with its upstream license file added
(`LICENSE`, or `LICENSE.md` for `spook`), and the linters skip them. Do not
edit them here. To update one, copy its skill folder from a newer upstream
commit over the copy here, keep the license file, and update the commit in the
table above.

## Rules

- Read this file and `README.md` before you change anything.
- Do not commit or push unless asked.
- Never write secrets, tokens or credentials into any file.
- Use Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`).

## Refactoring & Backward Compatibility

- Zero-User Assumption: This project currently has no external users or
  production consumers. Do not maintain backward compatibility, legacy shims,
  deprecation warnings, or migration paths.
- Delete Dead Code: Remove unused functions, obsolete types, and redundant
  abstractions immediately rather than commenting them out or marking them
  deprecated.
- Refactor Aggressively: Favor clean architecture over minimal diffs. If a
  feature or bug fix reveals a flawed design, restructure the affected modules
  directly: rename symbols, change public signatures, and reorganize files
  freely.
- Verify via Tests: Update tests to match the new design rather than twisting
  new code to pass outdated assertions.
