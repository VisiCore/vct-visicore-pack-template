#!/bin/bash
# samples.sh <pack> <Cribl version>: sends every sample file through its Pipeline, with the options off and on.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for option in false true; do
  bash "$here/prepare.sh" "$1" "$work/$option/pack" "$option"
  mkdir "$work/$option/out"
  docker run --rm --volume "$work/$option:/test" --volume "$here:/tools:ro" --entrypoint sh "cribl/cribl:$2" /tools/pipe.sh
done
python3 -I "$here/samples.py" "$work" "$2"
