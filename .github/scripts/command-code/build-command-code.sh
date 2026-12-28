#!/bin/bash
# Build standalone Command Code CLI binaries from the npm package with
# `bun build --compile`. The binaries embed the Bun runtime, so the cask
# has no Node.js dependency.
#
# Usage: build-command-code.sh <version> [target...]
#
# Targets: darwin-arm64 darwin-x64 linux-arm64 linux-x64 (default: all).
#
# Produces cmd-<version>-<target> tarballs in $work_dir/out, then prints
# the SHA-256 values for the cask.
#
# Requirements:
#   - bun (darwin builds)
#   - docker (linux builds; alpine image, binaries link musl + libstdc++)
set -euo pipefail

version="${1:?usage: build-command-code.sh <version> [target...]}"
shift || true
targets=("$@")
[ ${#targets[@]} -eq 0 ] && targets=(darwin-arm64 darwin-x64 linux-arm64 linux-x64)
for t in "${targets[@]}"; do
  case "$t" in
    darwin-arm64 | darwin-x64 | linux-arm64 | linux-x64) ;;
    *) echo "unknown target: $t" >&2; exit 1 ;;
  esac
done
work_dir="${BUILD_COMMAND_CODE_WORKDIR:-${TMPDIR:-/tmp}/command-code-build-$$}"
out_dir="$work_dir/out"
mkdir -p "$out_dir"
# Set KEEP=1 to keep the work dir (artifacts + logs) for debugging.
[ "${KEEP:-0}" = "1" ] || trap 'rm -rf "$work_dir"' EXIT

# Resolve before the cd below: $0 may be a relative path.
script_dir="$(cd "$(dirname "$0")" && pwd)"

cd "$work_dir"

echo "==> Downloading command-code@$version from npm"
curl -sL -o pkg.tgz "https://registry.npmjs.org/command-code/-/command-code-$version.tgz"
mkdir package
tar -xzf pkg.tgz -C package --strip-components=1

echo "==> Installing production dependencies"
cd package
# The published package.json still lists devDependencies referencing
# @commandcode/* packages that were never pushed to npm; npm resolves them
# even with --omit=dev and dies on the first 404. Strip the block first.
python3 - <<'PY'
import json
pkg = json.load(open("package.json"))
pkg.pop("devDependencies", None)
json.dump(pkg, open("package.json", "w"), indent=2)
PY
npm install --ignore-scripts --omit=dev --no-save

# react-devtools-core is ink's optional peer; upstream's tarball does not
# ship a resolvable copy and the package is not even on npm, so stub it.
# Ink only loads the real thing when DEV=true.
mkdir -p node_modules/react-devtools-core
cat > node_modules/react-devtools-core/package.json <<'JSON'
{"name":"react-devtools-core","version":"0.0.0-stub","main":"index.js","type":"module","exports":{".":"./index.js"}}
JSON
cat > node_modules/react-devtools-core/index.js <<'JS'
export default undefined;
JS

echo "==> Patching dist/cli.mjs"
python3 "$script_dir/fix-cli.py"

cp "$script_dir/wasm-shim.mjs" wasm-shim.mjs
cp "$script_dir/entry.mjs" entry.mjs
sed "s/\"1.100.3\"/\"$version\"/" "$script_dir/pkg-embed.mjs" > pkg-embed.mjs

build_darwin() {
  bun build --compile --target="bun-$1" --outfile "$out_dir/cmd-$version-$1" ./entry.mjs
}

build_linux() {
  docker run --rm --platform "linux/$2" -v "$work_dir":/work -v "$out_dir":/out \
    alpine:3.21 /bin/sh -c '
      apk add --no-cache nodejs npm libstdc++ >/dev/null
      npm i -g bun@1.5.0 >/dev/null 2>&1
      cd /work/package
      bun build --compile --target="bun-'"$3"'" --outfile "/out/cmd-'"$version"'-'"$3"'" ./entry.mjs'
}

for t in "${targets[@]}"; do
  echo "==> Building $t"
  case "$t" in
    darwin-*) build_darwin "$t" ;;
    linux-*) build_linux linux "$([ "${t##*-}" = arm64 ] && echo arm64 || echo amd64)" "$t" ;;
  esac
done

echo "==> Packaging"
cd "$out_dir"
for f in cmd-"$version"-*; do
  tar -czf "$f.tar.gz" "$f"
  rm "$f"
done
shasum -a 256 ./*.tar.gz
