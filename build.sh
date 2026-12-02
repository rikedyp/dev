#!/usr/bin/env bash
# Rebuild the base image. Run on a fresh machine, after a prune, or after editing the Dockerfile.
# --pull refreshes the upstream image; drop it for a quick rebuild.
set -euo pipefail
docker build --pull -t rpark/dev-base:latest "$(dirname "$0")/.devcontainer"