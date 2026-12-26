# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG GO_VERSION=1.26.12
ARG GO_SHA256_AMD64=625e6b3f7170876645a980a9c5813c1bba8b3182ba2d06f002b8dcbb599b9f1f
ARG GO_SHA256_ARM64=f9d17b1a3568a74cf5ff519f43de64dd6b90460fb0fc875324b3df8aba991428
ARG VHS_VERSION=2.0.1

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/vhs-docker"

# ---- Stage 1: compile VHS from official Go source on Debian 13 -------------
FROM ${DEBIAN_BASE} AS golang-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG GO_VERSION
ARG GO_SHA256_AMD64
ARG GO_SHA256_ARM64
ARG VHS_VERSION
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git; \
    rm -rf /var/lib/apt/lists/*; \
    case "${TARGETARCH}" in \
        amd64) GO_SHA="${GO_SHA256_AMD64}" ;; \
        arm64) GO_SHA="${GO_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 3 \
        "https://go.dev/dl/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" \
        -o /tmp/go.tar.gz; \
    printf '%s  /tmp/go.tar.gz\n' "${GO_SHA}" | sha256sum -c -; \
    tar -C /usr/local -xzf /tmp/go.tar.gz; \
    rm -f /tmp/go.tar.gz; \
    export PATH="/usr/local/go/bin:${PATH}"; \
    git clone --depth 1 --branch "v${VHS_VERSION}" https://github.com/charmbracelet/vhs.git /src; \
    GOTOOLCHAIN=local go get \
        golang.org/x/net@v0.65.0 \
        golang.org/x/crypto@v0.62.0 \
        golang.org/x/sys@v0.51.0; \
    GOTOOLCHAIN=local go mod tidy; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath \
            -ldflags="-s -w -X main.Version=v${VHS_VERSION}" \
            -o /out/vhs .; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/VHS-LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        bash \
        ca-certificates \
        ffmpeg \
        fontconfig \
        fonts-dejavu-core \
        fonts-firacode \
        fonts-hack \
        fonts-jetbrains-mono \
        fonts-liberation2 \
        fonts-noto-color-emoji; \
    fc-cache -f; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    groupadd --gid 1976 vhs; \
    useradd --uid 1976 --gid 1976 --home-dir /vhs --no-create-home --shell /usr/sbin/nologin vhs; \
    install -d -o 1976 -g 1976 -m 0755 /vhs

COPY --from=golang-builder /out/vhs /usr/local/bin/vhs
COPY --from=golang-builder /opt/notices/ /usr/share/doc/vhs-notices/

RUN set -eux; \
    ln -sf /usr/local/bin/vhs /usr/bin/vhs; \
    /usr/local/bin/vhs --version; \
    ffmpeg -version | head -n 1

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG VHS_VERSION
ARG GO_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    XDG_CACHE_HOME=/tmp/.cache \
    VHS_PORT="1976" \
    VHS_HOST="0.0.0.0" \
    VHS_GID="1976" \
    VHS_UID="1976" \
    VHS_KEY_PATH="/vhs/vhs" \
    VHS_AUTHORIZED_KEYS_PATH=""

WORKDIR /vhs
VOLUME /vhs
EXPOSE 1976/tcp

USER 1976:1976

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/bin/sh", "-c", "/usr/local/bin/vhs --version >/dev/null || exit 1"]

ENTRYPOINT ["/usr/local/bin/vhs"]
CMD ["--help"]

LABEL org.opencontainers.image.title="Charmbracelet VHS (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Charmbracelet VHS terminal recorder compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/vhs" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${VHS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.vhs.upstream_version="${VHS_VERSION}" \
      io.github.dgcosenza.vhs.go_version="${GO_VERSION}"
