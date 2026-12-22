#!/usr/bin/env bash
# Usage: hangar-check-chromium VERSION (as the coding user after install).
set -euo pipefail
[[ $(id -un) == squad-agent && ${1:-} =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]
cd "$HOME"
shot=$(mktemp --suffix=.png)
trap 'rm -f -- "$shot"' EXIT
npm exec --offline --yes --package="playwright-core@$1" -- \
  playwright-core screenshot --browser chromium --timeout 15000 about:blank "$shot"
test -s "$shot"
