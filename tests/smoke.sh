#!/usr/bin/env bash
# Smoke test for dgcosenza/vhs.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 1976):
#   1. Non-root UID/GID 1976, VHS version output, ffmpeg & fontconfig fonts,
#      and end-to-end GIF89a recording from a real .tape file.
#   2. Live `vhs serve` mode + Docker HEALTHCHECK healthy under --read-only --cap-drop ALL.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/vhs:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-vhs-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify rootless UID/GID 1976, vhs --version, fonts, and end-to-end GIF recording under --network none --read-only --cap-drop ALL"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /vhs:uid=1976,gid=1976,size=64m \
  --tmpfs /tmp:noexec,nosuid,size=128m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "1976"
    test "$(id -g)" = "1976"

    VER_OUT="$(vhs --version)"
    echo "$VER_OUT"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$VER_OUT" | grep -qF "v${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$VER_OUT" | grep -qE "v[0-9]+\.[0-9]+\.[0-9]+"
    fi

    ffmpeg -version | head -n 1
    fc-list : family | grep -qi "JetBrains Mono"
    fc-list : family | grep -qi "DejaVu"

    cat > /tmp/smoke.tape <<EOF
Output "/tmp/smoke.gif"
Set Shell bash
Set Width 600
Set Height 240
Type "echo ok"
Enter
Sleep 500ms
EOF

    vhs validate /tmp/smoke.tape
    vhs /tmp/smoke.tape
    test -s /tmp/smoke.gif
    HEADER="$(head -c 6 /tmp/smoke.gif)"
    test "$HEADER" = "GIF89a"
  '

echo "== 2. Verify live vhs serve + Docker HEALTHCHECK under --read-only --cap-drop ALL"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /vhs:uid=1976,gid=1976,size=64m \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  "$IMAGE" serve

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1976"
echo "Smoke test passed."
