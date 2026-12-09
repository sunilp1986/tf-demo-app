#!/usr/bin/env bash
# Run any Terraform version in Docker as linux/amd64 (old versions have no Apple Silicon build).
# Usage: ./tf.sh <terraform-version> <terraform args...>
#   ./tf.sh 0.11.14 init
set -euo pipefail
VERSION="$1"; shift
exec docker run --rm -it --platform linux/amd64 \
  -v "$PWD":/work -w /work \
  -e GIT_TERMINAL_PROMPT=0 \
  "hashicorp/terraform:${VERSION}" "$@"
