#!/bin/bash
# install.sh <pack> <Cribl version>: installs Cribl Edge on a throwaway macOS runner, with only this pack and a file Destination.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
url=$(curl -fsS https://cdn.cribl.io/dl/cribl_version_urls.json | jq -er --arg v "$2" '.[] | select(.version == $v) | .macos_edge_pkg')
curl -fsS --retry 3 -o edge.pkg "$url"
echo "$(curl -fsS --retry 3 "$url.sha256" | cut -d' ' -f1)  edge.pkg" | shasum -a 256 -c
pkgutil --check-signature edge.pkg | grep "Developer ID Installer: Cribl"
bash "$here/prepare.sh" "$1" test-pack true
# Commands run every 30 seconds, so slow ones deliver during the test too.
yq -i '(.inputs[] | select(.type == "exec") | .interval) = 30' test-pack/inputs.yml
sudo ditto test-pack "/opt/cribl/default/$(jq -r .name test-pack/package.json)"
sudo ditto "$here/edge" /opt/cribl/local/edge
# The installer stops when anyone but root owns these files.
sudo chown -R root:wheel /opt/cribl
sudo installer -pkg edge.pkg -target /
