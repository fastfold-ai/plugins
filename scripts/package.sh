#!/bin/sh
# Zip the plugin the way Claude's uploader and OpenAI's uploader both accept:
# the archive contains the plugin folder, and that folder contains the manifests.
set -e
cd "$(dirname "$0")/.."
version=$(python3 -c "import json; print(json.load(open('plugins/fastfold/plugin.json'))['version'])")
mkdir -p dist
rm -f "dist/fastfold-${version}.zip"
(cd plugins && zip -r "../dist/fastfold-${version}.zip" fastfold -x '*.DS_Store')
echo "dist/fastfold-${version}.zip"
