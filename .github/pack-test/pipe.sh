#!/bin/sh
# Runs in Cribl's container. Each sample file goes through the Pipeline with the same name.
set -eu
export CRIBL_VOLUME_DIR=/tmp/cribl
mkdir -p "$CRIBL_VOLUME_DIR/default" "$CRIBL_VOLUME_DIR/local"
cp -r /opt/cribl/default/. "$CRIBL_VOLUME_DIR/default/"
cp -r /test/pack "$CRIBL_VOLUME_DIR/default/pack-under-test"
echo '{"name":"LogStream","dependencies":{"pack-under-test":"file:/tmp/cribl/default/pack-under-test"}}' > "$CRIBL_VOLUME_DIR/package.json"
for file in /test/pack/data/samples/*.json; do
  pipeline=$(basename "$file" .json)
  jq -c '.[]' "$file" | /opt/cribl/bin/cribl pipe -a pack-under-test -p "$pipeline" > "/test/out/$pipeline" 2>&1
done
