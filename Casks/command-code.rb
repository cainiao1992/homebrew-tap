cask "command-code" do
  arch arm: "arm64", intel: "x64"

  version "1.100.3"
  sha256 arm:          "8be5ed6de1f711d2db657de509d307433439193f7e5d513a51a41765c67964df",
         x86_64:       "22a8ef6411fb44cc6145e47314e7177cbfdb280d254674894fee009ccf901ff1",
         arm64_linux:  "cf98580e904bbc8626ecc06070b0c48881b7436b39f670e0395a478244ea59e4",
         x86_64_linux: "a6880fd5b5c31c8b9b0d2ed3a505e69b46c061f0dfc9cb6c54e0d4c858fb973a"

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
    url "https://registry.npmjs.org/command-code/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  # The bundled @vscode/ripgrep npm package cannot be embedded, so the CLI
  # resolves rg from PATH at runtime (COMMAND_CODE_RIPGREP_PATH overrides).
  depends_on formula: "ripgrep"

  zap trash: [
    "~/.commandcode",
    "~/.commandcode.json",
  ]
end
