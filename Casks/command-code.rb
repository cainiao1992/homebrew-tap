cask "command-code" do
  arch arm: "arm64", intel: "x64"

  version "1.100.4"
  sha256 arm:          "d7f4c86a0e4b0519daef3bab92a55782a48f841609903af7c57ac946f6cee052",
         x86_64:       "ffb6db9a875359a7c1c88e6a6c2e84dece8ec4d9368eb0528d72be6cdfe8b43d",
         arm64_linux:  "03b4226ab61ebc7478d306101fc0636f636bf35e23d482cd752fab0887cfdf7d",
         x86_64_linux: "ef415f0bca40b8d6b2c60e3ab8ff691dcf5958c97c373475107a350072eb1a5b"

  # Standalone binaries built from the npm package with `bun build --compile`
  # (see .github/scripts/build-command-code.sh); they embed the Bun runtime, so
  # this cask has no Node.js dependency. Binaries are musl-linked ELF files on
  # Linux, which run on both musl and glibc systems.
  base_url = "https://github.com/cainiao1992/homebrew-tap/releases/download/command-code-#{version}/cmd-#{version}"

  # Each tarball holds a single binary named cmd-<version>-<os>-<arch>;
  # install it as `cmd`. macOS uses the darwin artifact, Linux the linux one.
  on_macos do
    url "#{base_url}-darwin-#{arch}.tar.gz"

    binary "cmd-#{version}-darwin-#{arch}", target: "cmd"
  end
  on_linux do
    url "#{base_url}-linux-#{arch}.tar.gz"

    binary "cmd-#{version}-linux-#{arch}", target: "cmd"
  end

  name "Command Code"
  desc "Coding agent that learns your coding taste"
  homepage "https://commandcode.ai/"

  livecheck do
    skip "Built from source by build-command-code.yml; releases are cut by CI"
  end

  # The bundled @vscode/ripgrep npm package cannot be embedded, so the CLI
  # resolves rg from PATH at runtime (COMMAND_CODE_RIPGREP_PATH overrides).
  depends_on formula: "ripgrep"

  zap trash: [
    "~/.commandcode",
    "~/.commandcode.json",
  ]
end
