#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/node_modules/jscoq/docs
cp quick-help.html dist/node_modules/jscoq/docs/
cp index.html 01-programming-in-rocq.html 02-proving-a-property.html scratchpad.html style.css rocq.js dist/
