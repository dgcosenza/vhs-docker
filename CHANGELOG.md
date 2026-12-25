# Changelog

All notable changes to `dgcosenza/vhs` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [2.0.1] - 2026-12-25

### Automated Daily Build
- Verified components: VHS `2.0.1`, Go Toolchain `1.26.12`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (45 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/vhs@sha256:3794a3b73bde264f442d8c1428f34d6129b1137baa102ff902ff9404551920a5` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
