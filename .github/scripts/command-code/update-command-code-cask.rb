#!/usr/bin/env ruby
# frozen_string_literal: true

# Rewrites Casks/command-code.rb with a new version and the per-platform
# tarball sha256s produced by .github/workflows/build-command-code.yml.
#
# Usage: update-command-code-cask.rb <version> <sha_darwin_arm64> \
#          <sha_darwin_x64> <sha_linux_arm64> <sha_linux_x64>

version, sha_darwin_arm, sha_darwin_x64, sha_linux_arm, sha_linux_x64 = ARGV
unless version && sha_darwin_arm && sha_darwin_x64 && sha_linux_arm && sha_linux_x64
  raise "usage: update-command-code-cask.rb <version> <sha_darwin_arm64> " \
        "<sha_darwin_x64> <sha_linux_arm64> <sha_linux_x64>"
end

path = File.expand_path("../../../Casks/command-code.rb", __dir__)
before = File.read(path)

content = before.dup
content.sub!(/^  version ".*"$/, %Q{  version "#{version}"}) ||
  raise("version line not found in #{path}")

# The hash keys mirror the cask's `arch arm:/intel:` naming, suffixed with
# _linux for the on_linux variants.
{
  %r{^  sha256 arm:\s+"[0-9a-f]{64}",$} =>
    %Q{  sha256 arm:          "#{sha_darwin_arm}",},
  %r{^         x86_64:\s+"[0-9a-f]{64}",$} =>
    %Q{         x86_64:       "#{sha_darwin_x64}",},
  %r{^         arm64_linux:\s+"[0-9a-f]{64}",$} =>
    %Q{         arm64_linux:  "#{sha_linux_arm}",},
  %r{^         x86_64_linux:\s+"[0-9a-f]{64}"$} =>
    %Q{         x86_64_linux: "#{sha_linux_x64}"},
}.each do |pattern, replacement|
  content.sub!(pattern, replacement) || raise("sha256 line not found: #{pattern}")
end

raise "placeholder sha not replaced" if content.include?("0" * 64)

File.write(path, content)
