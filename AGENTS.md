# Repository Guidelines

Maintained by **Daniel G. Cosenza from FNX Labs**.

## Scope & Architecture
- Hardened OCI container image (`dgcosenza/vhs`) published with identical signed digests (`linux/amd64`, `linux/arm64`) to Docker Hub, GHCR, and GitLab Container Registry.
- Runtime prioritizes minimal base packages, least-privilege rootless execution (`vhs`, UID/GID `1976`), reproducible builds from official Go source on Debian 13 (`trixie-slim`), curated monospace and color emoji fonts, and CI-verified smoke tests and healthchecks.

## Non-Negotiable Security & Supply-Chain Rules
- **Zero fixable CVEs:** Both Trivy and Grype (on SPDX SBOM) must report `0` fixable findings of any severity before release. Never weaken or bypass security gates.
- **Image efficiency:** Dive efficiency must remain `>= 95%` (keep rootfs layers lean and waste-free).
- **Cryptographic provenance:** Verify pushed GHCR rootfs layers match the scanned local image; stage by commit tag, Cosign OIDC sign, attach SPDX/CycloneDX SBOMs + SLSA Build L3 provenance, and run `cosign verify` before promoting `:latest` or version tags.
- **Pinned tooling:** Pin all GitHub Actions to full 40-char commit SHAs and verify downloaded release binaries/archives with SHA-256 checksums.
- **Least privilege:** Never weaken container hardening defaults (`USER 1976:1976`, `--read-only`, `--cap-drop ALL`, `no-new-privileges`).

## Local Validation
Run before opening a PR or pushing changes:
```bash
.github/scripts/public-check.sh
hadolint --config .hadolint.yaml Dockerfile
shellcheck -S warning $(git ls-files '*.sh')
zizmor --offline .github/workflows
```

## Public Content & Attribution
- Preserve maintainer attribution (`Daniel G. Cosenza from FNX Labs`), dual MIT packaging / upstream MIT license badges, and the `<!-- versions:start -->` / `<!-- versions:end -->` README markers.
- Never commit secrets, personal emails, private hostnames, or deployment-specific details; `.github/scripts/public-check.sh` is mandatory and blocking.
