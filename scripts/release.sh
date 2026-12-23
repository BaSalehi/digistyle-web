#!/usr/bin/env bash
# Publishes a release for a final version tag such as v2.4.0.
set -euo pipefail
tag="${1:?usage: release.sh <tag>}"
if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Refusing to release '$tag': not a final version tag." >&2
  exit 1
fi
echo "Releasing $tag"
