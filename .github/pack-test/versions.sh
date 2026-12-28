#!/bin/bash
# versions.sh <package.json> <JSON list of macOS runners>: prints the Cribl versions and the macOS jobs to run.
# That is the newest patch of each release since the pack's minLogStreamVersion.
set -euo pipefail
all=$(curl -fsS --retry 3 https://cdn.cribl.io/dl/cribl_version_urls.json | jq -ce --slurpfile pack "$1" '
  def parts: split(".") | map(tonumber);
  [.[].version | select(test("^[0-9.]+$")) | select(parts >= ($pack[0].minLogStreamVersion | parts))]
  | group_by(parts[:2]) | map(max_by(parts)) | if . == [] then error("no Cribl version to test") end')
echo "all=$all"
echo "macs=$(jq -cn --argjson all "$all" --argjson macs "$2" '
  [$macs | to_entries[] | .value as $os | (if .key == 0 then $all[] else $all[-1] end) | {os: $os, version: .}]')"
