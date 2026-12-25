# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified official Go toolchain and upstream Charmbracelet VHS release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/vhs-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in VHS itself should also be reported upstream via <https://github.com/charmbracelet/vhs/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `vhs` (`1976:1976`), verified with `--read-only`, `--network none` (for offline tape recording), and `--cap-drop ALL`.

## Hardening recommendations

* Pin CI/CD and production builds by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, `--security-opt no-new-privileges:true`, and `--network none` when recording local tapes without publishing to remote hosts.
* When using `vhs serve`, configure `VHS_AUTHORIZED_KEYS_PATH` and bind only to localhost or a private reverse proxy.
