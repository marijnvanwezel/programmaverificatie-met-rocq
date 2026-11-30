#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

archive=$(mktemp)

trap 'rm -f "$archive"' EXIT

curl -fsSL --retry 3 "https://registry.npmjs.org/jscoq/-/jscoq-0.17.1.tgz" -o "$archive"
echo "34e417ce5130f8bbaa937b29c07c623a0a283a52e0ec96d9bc4a722990ff16f7  $archive" | sha256sum -c -

mkdir -p "dist/node_modules/jscoq/docs"
tar -xzf "$archive" --strip-components=1 -C "dist/node_modules/jscoq" package/{backend,coq-pkgs,dist,dist-webpack,examples/scratchpad.html,frontend,jscoq.js}

mkdir -p dist/node_modules/jscoq/docs
cp quick-help.html dist/node_modules/jscoq/docs/
cp index.html scratchpad.html style.css rocq.js dist/

wasm_lib() {
  local pkg=$1 version=$2 sum=$3
  curl -fsSL --retry 3 "https://registry.npmjs.org/$pkg/-/${pkg##*/}-$version.tgz" -o "$archive"
  echo "$sum  $archive" | sha256sum -c -
  mkdir -p "dist/node_modules/$pkg"
  tar -xzf "$archive" --strip-components=1 -C "dist/node_modules/$pkg" --wildcards 'package/bin/*.wasm'
}

wasm_lib ocaml-wasm 4.12.0-0 487cb8bb8128f163dbedf46e47945667a0fc34ea9789f9aae6dcb09b4105c106
wasm_lib @ocaml-wasm/4.12--zarith 1.13.0-0 83f263cbcc249289ecf31599b589b7f75848c4914bbb595fc5a37667f4cb1e1e
wasm_lib @ocaml-wasm/4.12--janestreet-base 0.16.0-0 0f982c62d688657a36fd121f3469414806dd65c622cdfe7efecdd4fe0cdad4b7

convert dist/node_modules/jscoq/frontend/classic/images/coq-logo.png -background none -gravity center -extent 100x100 -strip dist/favicon.png
