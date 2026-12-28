#!/bin/bash
# Tests the pack in the current folder, on a throwaway runner, with all of its options on.
# Linux: sample events, on every supported Cribl version. macOS: real events from every Source, on the newest version.
set -euo pipefail
tools=$(dirname "$0")
id=$(jq -r .name package.json)

row() { jq -rs --arg name "$1" --arg pipeline "$2" -f "$tools/row.jq" | tee -a "$GITHUB_STEP_SUMMARY"; }

# Short intervals keep the test short.
yq -i '.inputs[] *= {"disabled": false, "interval": 10}' default/inputs.yml
yq -i '(.[] | select(.type == "boolean") | .value) = "true"' default/vars.yml
cp -R data package.json default/
releases=$(curl -fsS https://cdn.cribl.io/dl/cribl_version_urls.json | jq --slurpfile pack package.json -f "$tools/releases.jq")
printf '| Tested | Pipeline | Events | Result |\n| --- | --- | --- | --- |\n' >> "$GITHUB_STEP_SUMMARY"

if [ "$RUNNER_OS" = Linux ]; then
  # Every Pipeline has a sample file with its name.
  diff <(basename -a default/pipelines/*/) <(basename -as .json data/samples/*)
  for version in $(jq -r '.[].version' <<< "$releases"); do
    for pipeline in $(basename -a default/pipelines/*/); do
      jq -c '.[]' "data/samples/$pipeline.json" |
        docker run --rm -i -v "$PWD/default:/opt/cribl/default/$id" --entrypoint /opt/cribl/bin/cribl \
          "cribl/cribl:$version" pipe -a "$id" -p "$pipeline" | row "Cribl $version" "$pipeline"
    done
  done
else
  sudo mkdir -p /opt/cribl/default /opt/cribl/local/edge
  sudo cp -R default "/opt/cribl/default/$id"
  sudo cp "$tools/outputs.yml" /opt/cribl/local/edge/
  curl -fsSo edge.pkg "$(jq -r 'last.macos_edge_pkg' <<< "$releases")"
  pkgutil --check-signature edge.pkg | grep "Developer ID Installer: Cribl"
  sudo installer -pkg edge.pkg -target /
  sleep 20
  if [ -f .github/test/events.sh ]; then bash .github/test/events.sh; fi
  sleep 20
  sudo /opt/cribl/bin/cribl stop
  yq -o json '. *= load("default/pipelines/route.yml")' default/inputs.yml | jq -r -f "$tools/routes.jq" |
    while read -r source pipeline; do
      sudo find "/tmp/events/$id.$source" -type f -exec cat {} + | row "$source" "$pipeline"
    done
fi
grep -q Passed "$GITHUB_STEP_SUMMARY" && ! grep Failed "$GITHUB_STEP_SUMMARY"
