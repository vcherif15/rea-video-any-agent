#!/usr/bin/env bash
# Fetch the example case media (videos, shot frames, demo gif) that ships as a
# release asset instead of in git, and unpack it into docs/cases.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
URL="https://github.com/vcherif15/rea-video-any-agent/releases/download/examples-media/rea-video-examples-media.zip"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
echo "downloading example media..."
curl -L --fail -o "$TMP/media.zip" "$URL"
cd "$ROOT"
python3 -c "import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extractall('.')" "$TMP/media.zip"
echo "done: example media unpacked into docs/cases and docs/brand"
