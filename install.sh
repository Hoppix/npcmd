#!/usr/bin/env bash

set -eo pipefail
set -x 

main() {
    tmp_dir="$(mktemp -d)"
    trap 'rm -rf "$tmp_dir"' EXIT

    git clone https://github.com/Hoppix/npcmd.git "$tmp_dir"
    pushd "$tmp_dir"
    npm install
    npx --no-install tsc
    # --install-links copies the package; a symlink would break once tmp_dir is deleted
    npm install -g --install-links .
    popd
    npcmd
}

main "$@"
