#!/usr/bin/env bash

set -eo pipefail
set -x 

cd "$(dirname "$0")"

main() {
    git clone git@github.com:Hoppix/npcmd.git
    pushd npcmd
    npm install
    npx --no-install tsc
    npm link
    popd
    npcmd
}

main "$@"
