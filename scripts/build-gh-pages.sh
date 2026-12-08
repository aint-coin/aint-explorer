#!/usr/bin/env bash
#
# Builds the explorer and stages the static site in ./docs so that it can be
# published with GitHub Pages (branch master, folder /docs).
#
set -euo pipefail

cd "$(dirname "$0")/.."

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "${NODE_MAJOR}" -ge 17 ]; then
    # webpack 4 uses the legacy OpenSSL hash functions removed in Node 17+
    export NODE_OPTIONS="--openssl-legacy-provider ${NODE_OPTIONS:-}"
fi

yarn app:prod

rm -rf docs
cp -r dist docs

# Custom domain of the published site (served from the domain root)
cp CNAME docs/CNAME
# The app uses a browser router, so unknown paths have to fall back to the app shell
cp docs/index.html docs/404.html
# Do not run the Jekyll pipeline over the published files
touch docs/.nojekyll

echo "GitHub Pages site staged in ./docs"
