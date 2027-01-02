# Charmbracelet VHS for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/vhs-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/vhs-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/vhs-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/vhs-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/vhs-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/vhs-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/vhs-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/vhs-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/vhs-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/vhs-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/vhs-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/vhs-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18707/badge)](https://www.bestpractices.dev/projects/18707)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvhs%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/vhs-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvhs%2Fsupply-chain.json)](https://github.com/dgcosenza/vhs-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fvhs%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/vhs-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/vhs-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/vhs-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/vhs-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/vhs-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/vhs-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/vhs-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/vhs-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/vhs-docker?label=version&logo=github)](https://github.com/dgcosenza/vhs-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/vhs-docker?label=released&logo=github)](https://github.com/dgcosenza/vhs-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/vhs-docker?logo=github)](https://github.com/dgcosenza/vhs-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/vhs?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/vhs)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/vhs/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/vhs)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/vhs-docker/pkgs/container/vhs)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/vhs-docker/blob/main/LICENSE)
[![Upstream License: MIT](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/charmbracelet/vhs/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/vhs-docker?logo=github)](https://github.com/dgcosenza/vhs-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (DevOps, Git & Tooling):** Declarative terminal recorder (Charmbracelet VHS v2) that turns scripted .tape files into reproducible GIF, MP4, and WebM CLI demos in CI without headless Chrome.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Charmbracelet VHS](https://github.com/charmbracelet/vhs) v2 for writing terminal GIFs, MP4s, and WebMs as code. Built natively from official Go source with `ffmpeg`, `bash`, and curated monospace and color emoji fonts (no headless Chromium or `ttyd` required). Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/vhs`](https://hub.docker.com/r/dgcosenza/vhs)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/vhs`](https://github.com/dgcosenza/vhs-docker/pkgs/container/vhs) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/vhs`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/vhs-docker`](https://github.com/dgcosenza/vhs-docker)
- **Upstream Application:** [`charmbracelet/vhs`](https://github.com/charmbracelet/vhs) (`MIT`)

---

## Overview

`dgcosenza/vhs` compiles official tagged releases of Charmbracelet VHS v2 (`charm.land/vhs/v2`) from source using a SHA-256-verified official Go toolchain (`CGO_ENABLED=0`) for `linux/amd64` and `linux/arm64`. VHS v2 renders terminal frames natively in pure Go without Chromium or `ttyd`, keeping the runtime minimal and attack surface low:

- **Rootless & read-only rootfs ready:** Runs as `USER 1976:1976` (`vhs`), verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true` for both offline `.tape` recording and `vhs serve`.
- **Curated rendering runtime:** Includes `ffmpeg`, `bash`, `ca-certificates`, `fontconfig`, and monospace/emoji font families (`JetBrains Mono`, `DejaVu`, `Fira Code`, `Hack`, `Liberation 2`, and `Noto Color Emoji`).
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| VHS | `2.0.1` |
| Go Toolchain | `1.26.12` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 228.8 MB, arm64: 223.2 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/vhs@sha256:a938c826b3f6c86c72fa51f4439e4966b7b913b19dca150df0da3e5f188cb822` |
| GHCR mirror | `ghcr.io/dgcosenza/vhs@sha256:a938c826b3f6c86c72fa51f4439e4966b7b913b19dca150df0da3e5f188cb822` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/vhs@sha256:a938c826b3f6c86c72fa51f4439e4966b7b913b19dca150df0da3e5f188cb822` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (46 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-109089`, `CVE-2026-109090`, `CVE-2026-113351`, `CVE-2026-115490`, `CVE-2026-115506`, `CVE-2026-116375`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373` (+36 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/vhs`), **GHCR** (`ghcr.io/dgcosenza/vhs`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/vhs`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/vhs-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `2.0.1-20261225`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `2.0.1`) | Moving | Latest Debian 13 rebuild of that VHS release. |
| `latest` | Moving | Latest verified VHS build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/vhs:2.0.1@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/vhs:2.0.1@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/vhs:2.0.1@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID `1976`, `vhs --version`, end-to-end GIF89a `.tape` recording, and `vhs serve` `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID `1976`, `vhs --version`, end-to-end GIF89a `.tape` recording, and `vhs serve` `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Record a Tape File

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=128m \
  -v "$PWD:/vhs" \
  dgcosenza/vhs:latest demo.tape
```

### Run the VHS SSH Server

```bash
docker run -d --name vhs-server \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=128m \
  -v "$PWD/data:/vhs" \
  -p 127.0.0.1:1976:1976 \
  dgcosenza/vhs:latest serve
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/vhs-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports, Paths & Environment

| Resource | Details | Purpose |
| --- | --- | --- |
| `1976/tcp` | VHS SSH server port (`VHS_PORT="1976"`, `VHS_HOST="0.0.0.0"`) | Listener for `vhs serve` mode |
| `/vhs` | `WORKDIR` & `VOLUME`, owner `vhs:vhs` (`1976:1976`) | Mount point for `.tape` files, rendered outputs, and SSH host key |
| `VHS_UID` / `VHS_GID` | Default `1976` / `1976` | Non-root user and group IDs used by `vhs serve` |
| `VHS_KEY_PATH` | Default `/vhs/vhs` | SSH host key path for `vhs serve` |
| `VHS_AUTHORIZED_KEYS_PATH` | Default `""` | Optional SSH authorized keys file for restricting `vhs serve` access |
| `XDG_CACHE_HOME` | Default `/tmp/.cache` | Font index cache location compatible with `--read-only` rootfs |
| `TZ` | Default `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/bin/sh", "-c", "/usr/local/bin/vhs --version >/dev/null || exit 1"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/vhs-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/vhs:latest

gh attestation verify oci://ghcr.io/dgcosenza/vhs:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/vhs-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/vhs-docker.git
cd vhs-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/vhs:local \
  .

./tests/smoke.sh dgcosenza/vhs:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/vhs-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Charmbracelet VHS (`MIT`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/vhs-docker/blob/main/THIRD-PARTY-NOTICES.md) and [VHS upstream license](https://github.com/charmbracelet/vhs/blob/main/LICENSE).
