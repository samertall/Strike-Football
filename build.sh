#!/usr/bin/env bash
set -euo pipefail
mkdir -p public
cat parts/strike-0{0..8} > public/index.html
echo "dc2adde88a0790e4ff3af98b775164c90b098cf9e0ce57e93773be884f6d4340  public/index.html" | sha256sum -c -
