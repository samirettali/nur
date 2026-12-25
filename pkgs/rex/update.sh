#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl libxml2 nix

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
DEFAULT_NIX_FILE="$SCRIPT_DIR/default.nix"
FEED_URL="https://blob.superlogical.com/public/rex-app/preview-arm64/appcast.xml"

feed=$(curl --silent --fail --location "$FEED_URL")
# The feed lists the newest release first.
item() {
  xmllint --xpath "string(//channel/item[1]/*[local-name()='$1'])" - <<<"$feed"
}

latest_version=$(item shortVersionString)
latest_build=$(item version)
if [[ -z "$latest_version" || -z "$latest_build" ]]; then
  echo "no release found in $FEED_URL" >&2
  exit 1
fi

current_version=$(grep 'version = "' "$DEFAULT_NIX_FILE" | head -n1 | cut -d '"' -f 2)
current_build=$(grep 'build = "' "$DEFAULT_NIX_FILE" | head -n1 | cut -d '"' -f 2)

if [[ "$latest_version" == "$current_version" && "$latest_build" == "$current_build" ]]; then
  echo "rex is already up-to-date at version $latest_version"
  exit 0
fi

echo "Updating rex from $current_version to $latest_version"

url="https://blob.superlogical.com/public/rex-app/preview-arm64/Rex-${latest_version}-${latest_build}.dmg"
hash_base32=$(nix-prefetch-url --type sha256 "$url" 2>/dev/null)
src_hash=$(nix hash convert --hash-algo sha256 --to sri "$hash_base32")

sed -i -E \
  -e "s/^( *version = \").*(\";)/\1$latest_version\2/" \
  -e "s/^( *build = \").*(\";)/\1$latest_build\2/" \
  -e "s|^( *hash = \").*(\";)|\1${src_hash}\2|" \
  "$DEFAULT_NIX_FILE"

echo "Successfully updated rex to version $latest_version"
