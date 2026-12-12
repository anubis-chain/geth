#!/bin/sh
# Run from a clone to download the release pinned by this checkout.
set -eu
cd "$(dirname "$0")"
if [ -e geth ] || [ -L geth ]; then
    echo 'A file named geth already exists. Use a fresh checkout to stage the update.' >&2
    exit 1
fi
tag=$(sed -n 's/^release_tag=//p' VERSION)
test -n "$tag"
root=$(pwd)
stage=$(mktemp -d "./.geth-download.XXXXXX")
trap 'rm -f "$stage/geth"; rmdir "$stage"' EXIT
trap 'exit 1' HUP INT TERM
curl --fail --location --silent --show-error --proto '=https' --proto-redir '=https' --retry 3 \
    --output "$stage/geth" "https://github.com/anubis-chain/geth/releases/download/$tag/geth"
(
    cd "$stage"
    sha256sum --check "$root/checksums/SHA256SUMS"
)
chmod 0755 "$stage/geth"
ln -T "$stage/geth" ./geth
