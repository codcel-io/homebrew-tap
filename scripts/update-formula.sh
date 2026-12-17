#!/usr/bin/env bash
# Point Formula/codcel.rb at a codcel CLI release.
#
#   ./scripts/update-formula.sh 0.2.0                  # reads SHA256SUMS from the GitHub release
#   ./scripts/update-formula.sh 0.2.0 path/SHA256SUMS  # or from a local file
#
# Sets the version and the four macOS/Linux checksums. Run it once the release
# exists on codcel-io/codcel-cli, then test the formula and publish it.
set -euo pipefail

version=${1:?usage: $0 <version> [SHA256SUMS file]}
version=${version#v}
here=$(cd "$(dirname "$0")/.." && pwd)
formula="$here/Formula/codcel.rb"

if [[ $# -ge 2 ]]; then
  sums=$(cat "$2")
else
  sums=$(curl -fsSL "https://github.com/codcel-io/codcel-cli/releases/download/v${version}/SHA256SUMS")
fi

tmp=$(mktemp)
trap 'rm -f "$tmp" "$tmp.bak"' EXIT
cp "$formula" "$tmp"

sed -i.bak -E "s/^  version \"[^\"]*\"/  version \"${version}\"/" "$tmp"

for target in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-musl x86_64-unknown-linux-musl; do
  archive="codcel-${version}-${target}.tar.gz"
  sha=$(printf '%s\n' "$sums" | awk -v f="$archive" '$2 == f || $2 == "*" f { print $1 }')
  [[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for $archive in SHA256SUMS" >&2; exit 1; }
  sed -i.bak -E "s/sha256 \"[0-9a-f]{64}\" # ${target}\$/sha256 \"${sha}\" # ${target}/" "$tmp"
  grep -q "sha256 \"${sha}\" # ${target}\$" "$tmp" || { echo "could not set checksum for $target" >&2; exit 1; }
done

cp "$tmp" "$formula"
echo "Formula/codcel.rb → ${version}"
