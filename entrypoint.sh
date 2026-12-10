#!/bin/sh
set -eu

LISTEN_PORT="${PORT:-8080}"
echo "[railway-trivy-server] Starting Trivy server on 0.0.0.0:${LISTEN_PORT} (cache=${TRIVY_CACHE_DIR:-/root/.cache})"

if [ -n "${TRIVY_TOKEN:-}" ]; then
  echo "[railway-trivy-server] Bearer token authentication ENABLED."
  exec trivy server \
    --listen "0.0.0.0:${LISTEN_PORT}" \
    --token "${TRIVY_TOKEN}" \
    --cache-dir "${TRIVY_CACHE_DIR:-/root/.cache}"
else
  echo "[railway-trivy-server] WARNING: TRIVY_TOKEN is empty; starting without auth token (recommended only for private Railway networking)."
  exec trivy server \
    --listen "0.0.0.0:${LISTEN_PORT}" \
    --cache-dir "${TRIVY_CACHE_DIR:-/root/.cache}"
fi
