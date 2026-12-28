#!/bin/sh
# Run from the project root after npm run build. Installing only the packed
# library lets npm resolve its peers without the repo's devDependencies.
set -eu
project=$(mktemp -d)
trap 'rm -rf "$project"' EXIT
archive=$(npm pack --silent --ignore-scripts --pack-destination "$project")
cd "$project"
echo '{"private":true}' > package.json
npm install --ignore-scripts --no-audit --no-fund "./$archive"
node --input-type=module -e 'import { FixedSizeTree, VariableSizeTree } from "react-vtree"'
