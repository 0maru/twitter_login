#!/usr/bin/env bash
set -euo pipefail

version="${1:-$(awk '$1 == "flutter" { print $2 }' .tool-versions)}"
git clone --depth 1 --branch "${version%-stable}" https://github.com/flutter/flutter.git "$RUNNER_TEMP/flutter"
echo "$RUNNER_TEMP/flutter/bin" >> "$GITHUB_PATH"
