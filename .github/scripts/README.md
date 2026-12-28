# Scripts

Support tooling for the workflows in `.github/workflows/`, grouped by package.

## `command-code/` — standalone Command Code CLI

Everything for `build-command-code.yml`, which tracks the npm `command-code`
package and publishes self-contained `cmd` binaries (Bun runtime embedded, no
Node.js) as tap releases feeding `Casks/command-code.rb`.

- `build-command-code.sh <version> [target...]` — downloads the npm tarball,
  installs dependencies, patches `dist/cli.mjs`, builds
  `darwin-arm64`/`darwin-x64`/`linux-arm64`/`linux-x64` and packages them as
  `cmd-<version>-<target>.tar.gz` (targets default to all). Runners pass only
  the targets they can produce. Set `BUILD_COMMAND_CODE_WORKDIR` to control
  where artifacts land, `KEEP=1` to keep the work dir for debugging.
- `fix-cli.py` — patches the minified `dist/cli.mjs`: routes the quickjs
  variant loader through `wasm-shim.mjs` (pins the embedded `.wasm`) and adds a
  `__cmdPkg` fallback for the package.json version walk (broken under `$bunfs`).
  Idempotent.
- `wasm-shim.mjs` — quickjs variant wrapper pinning the bundled `.wasm` asset.
- `entry.mjs` — compile entry: installs the shim variant and pkg manifest
  globals, then loads `dist/cli.mjs`.
- `pkg-embed.mjs` — package manifest exposed as `__cmdPkg`; the build script
  rewrites its version literal for each build.
- `update-command-code-cask.rb <version> <4 sha256s>` — rewrites
  `Casks/command-code.rb` after a build; called by the release job.

## `homebrew/` — generic bump helpers

- `bump-cask.rb` / `bump-formula.rb` — fallbacks for `brew bump-*-pr`, which
  only rewrite root-level `url`/`sha256` stanzas and cannot handle
  multi-variant formulae/casks with per-platform URL blocks. They re-download
  every variant and match checksums to assets by trailing comment or adjacency.
- `url_template.rb` — resolves the shared `base_url` prefix indirection used by
  those casks/formulae (`require_relative`d by both bump scripts).
- `update-zeal-cask.rb` — rewrites `Casks/zeal.rb` after the Zeal build
  workflow produces new macOS tarballs.
