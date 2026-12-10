#!/usr/bin/bash
../.bootcode.js
echo "Package Upgrade"
node ./.serve.js
read -p "Bump path: | " path
export BUMPPATH="$path"
# Upgrade process.
echo "Upgrading resources.."
cp ./.version.json $BUMPPATH/.version.json
# Closure.
echo "Done."