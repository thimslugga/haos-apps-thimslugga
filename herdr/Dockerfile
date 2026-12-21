ARG BUILD_FROM=ghcr.io/home-assistant/base:3.24
FROM ${BUILD_FROM}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG BUILD_ARCH
ARG HERDR_VERSION=0.9.5
ARG HERDR_SHA256_AMD64=14d9e8bc8b4a9e0118d77c32266f76d461f09b40342eb23752960bd89f59929d
ARG HERDR_SHA256_AARCH64=17d7536f2da50859523680ef279dffcac8e4a235f4e46fe8da6c2ec44141897c
ARG HERDR_GUIDE_SHA256=088652fe2098c0af8fba8bfa12dfe2d6de802ccab9fc1f8eac42a5b6c2a6dba7
ARG HC_VERSION=0.1.23
ARG HC_SHA256_AMD64=c2779a183d8dae5183e08a3492b7fcb24e95d5da26386428365a884a9c02066d
ARG HC_SHA256_AARCH64=7ea2d4a3ed1d5b8b93331f72666aabf6e219dc73c1791a84ab4ff4a6ef93483d
ARG HA_CLI_VERSION=6.2.0
ARG HA_CLI_SHA256_AMD64=ab21ef90a4f3b1f3425a81f10555b87cb94aa6ddc00651924af02f82dd0898a6
ARG HA_CLI_SHA256_AARCH64=3ab09aeb4d11b359759ce298133de509eeba7e8a02193256652c3e1d6934480f

# SSH server, web terminal, ingress proxy, and tools for the shells in herdr panes
RUN \
  apk add --no-cache \
    bash \
    ca-certificates \
    curl \
    git \
    ncurses-terminfo-base \
    nginx \
    openssh-server \
    ttyd

# Install the pinned herdr release and verify its checksum
RUN \
  case "${BUILD_ARCH}" in \
    amd64) asset=herdr-linux-x86_64; sha="${HERDR_SHA256_AMD64}" ;; \
    aarch64) asset=herdr-linux-aarch64; sha="${HERDR_SHA256_AARCH64}" ;; \
    *) echo "Unsupported architecture: ${BUILD_ARCH}" >&2; exit 1 ;; \
  esac \
  && curl -fsSL -o /usr/local/bin/herdr \
    "https://github.com/herdrdev/herdr/releases/download/v${HERDR_VERSION}/${asset}" \
  && echo "${sha}  /usr/local/bin/herdr" | sha256sum -c - \
  && chmod a+x /usr/local/bin/herdr

# Install the pinned herdr-core (`hc`) release and verify its checksum
RUN \
  case "${BUILD_ARCH}" in \
    amd64) target=linux-x86_64; sha="${HC_SHA256_AMD64}" ;; \
    aarch64) target=linux-aarch64; sha="${HC_SHA256_AARCH64}" ;; \
    *) echo "Unsupported architecture: ${BUILD_ARCH}" >&2; exit 1 ;; \
  esac \
  && tmp=$(mktemp -d) \
  && curl -fsSL -o "${tmp}/hc.tar.gz" \
    "https://releases.herdr.dev/core/${HC_VERSION}/herdr-core-${target}.tar.gz" \
  && echo "${sha}  ${tmp}/hc.tar.gz" | sha256sum -c - \
  && tar -xzf "${tmp}/hc.tar.gz" -C "${tmp}" \
  && install -m 755 "${tmp}/herdr-core" /usr/local/bin/herdr-core \
  && ln -s herdr-core /usr/local/bin/hc \
  && install -D -m 644 -t /usr/share/licenses/herdr-core \
    "${tmp}/LICENSE" "${tmp}/THIRD-PARTY-NOTICES" \
  && rm -r "${tmp}" \
  && hc --version

# Home Assistant CLI (`ha`), pinned and checksum-verified. It reads
# SUPERVISOR_TOKEN from the environment and talks to http://supervisor.
RUN \
  case "${BUILD_ARCH}" in \
    amd64) sha="${HA_CLI_SHA256_AMD64}" ;; \
    aarch64) sha="${HA_CLI_SHA256_AARCH64}" ;; \
    *) echo "Unsupported architecture: ${BUILD_ARCH}" >&2; exit 1 ;; \
  esac \
  && curl -fsSL -o /usr/bin/ha \
    "https://github.com/home-assistant/cli/releases/download/${HA_CLI_VERSION}/ha_${BUILD_ARCH}" \
  && echo "${sha}  /usr/bin/ha" | sha256sum -c - \
  && chmod a+x /usr/bin/ha \
  && ha --help >/dev/null

# herdr agent skill (release-matched copy from the binary) and the agent guide.
# init-herdr links the skill into root's home for coding agents to load.
RUN \
  skill=/usr/share/herdr/skills/herdr \
  && mkdir -p "${skill}/references" \
  && herdr --skill >"${skill}/SKILL.md" \
  && curl -fsSL -o "${skill}/references/agent-guide.md" \
    "https://raw.githubusercontent.com/herdrdev/herdr/v${HERDR_VERSION}/distribution/agent-guide.md" \
  && echo "${HERDR_GUIDE_SHA256}  ${skill}/references/agent-guide.md" | sha256sum -c -

# Keep root's home (herdr config, sessions, shell history) in persistent /data
RUN \
  sed -i 's|^root:\(.*\):/root:/bin/sh$|root:\1:/data/home:/bin/bash|' /etc/passwd \
  && grep -q '^root:.*:/data/home:/bin/bash$' /etc/passwd

# s6-overlay services (init, sshd, ttyd, nginx) and their configs
COPY rootfs /
