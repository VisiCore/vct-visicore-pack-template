#!/bin/bash
# prepare.sh <pack> <folder> <true or false>: makes a test copy of the pack in the layout that Cribl loads.
# Turns on a copy of every Source, as a user would, and sets every vct_enable_ option to the given value.
set -euo pipefail
mkdir -p "$2"
cp -R "$1/default/." "$1/data" "$1/package.json" "$2/"
touch "$2/inputs.yml" "$2/vars.yml"
yq -i '(.inputs // {}) |= with_entries(.key |= sub("^_", "")) | .inputs[].disabled = false' "$2/inputs.yml"
OPTION=$3 yq -i '(.[] | select(key | test("^vct_enable_")) | .value) = strenv(OPTION)' "$2/vars.yml"
for f in inputs vars pipelines/route; do yq -o json "$2/$f.yml" > "$2/$(basename "$f").json"; done
