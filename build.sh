#!/bin/sh
# Cloudflare build script. Put this file in your GitHub repository TOGETHER WITH nairanotion.zip and wrangler.toml.
# Cloudflare build settings:  Build command = sh build.sh   |   Build output directory = dist
set -e

echo "Unpacking nairanotion.zip ..."
(unzip -oq nairanotion.zip) || python3 -m zipfile -e nairanotion.zip .
test -d nairanotion/public || { echo "ERROR: nairanotion.zip did not contain the nairanotion folder"; exit 1; }

echo "Installing packages ..."
(cd nairanotion && npm install --omit=dev --no-audit --no-fund)

echo "Preparing site and server functions ..."
rm -rf dist functions
mkdir -p dist functions
cp -r nairanotion/public/. dist/
cp nairanotion/cloudflare/_headers dist/_headers
cp nairanotion/cloudflare/_redirects dist/_redirects
cp -r nairanotion/cloudflare/functions/. functions/

echo "Done."
