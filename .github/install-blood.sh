#!/bin/sh
# Installs the pinned Blood release and packages on a GitHub runner. Stops if the download is not the exact file expected.
set -eu
file="blood-$BLOOD_TOOLCHAIN-macos-arm64.tar.gz"
to="$HOME/.blood/toolchains/v$BLOOD_TOOLCHAIN"
curl -fsSL --proto '=https' --retry 3 -o "$RUNNER_TEMP/$file" "https://github.com/anomalyco/blood/releases/download/v$BLOOD_TOOLCHAIN/$file"
echo "$BLOOD_SHA256  $RUNNER_TEMP/$file" | shasum -a 256 -c -
mkdir -p "$to"
tar -xzf "$RUNNER_TEMP/$file" -C "$to"
echo "$to" >> "$GITHUB_PATH"
"$to/blood" --version
# The packages in package.lock, checked against their hashes.
"$to/blood" pkg fetch
