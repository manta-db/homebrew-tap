#!/usr/bin/env bash
# Points Casks/manta.rb at the latest release of Manta.
set -euo pipefail
tag=$(gh api repos/manta-db/manta/releases/latest --jq .tag_name)
version=${tag#v}
sums=$(gh release download "$tag" -R manta-db/manta -p SHA256SUMS.txt -O -)
sum() { awk -v file="Manta-$version-macos-$1.dmg" '$2 == file { print $1 }' <<<"$sums"; }
arm=$(sum arm64)
intel=$(sum x86_64)
[[ $version =~ ^[0-9]+(\.[0-9]+)+$ && $arm =~ ^[0-9a-f]{64}$ && $intel =~ ^[0-9a-f]{64}$ ]]
sed -i -E \
  -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s/(sha256 arm: +)\"[0-9a-f]{64}\"/\1\"$arm\"/" \
  -e "s/(intel: +)\"[0-9a-f]{64}\"/\1\"$intel\"/" \
  Casks/manta.rb
