#!/usr/bin/env ruby
# frozen_string_literal: true

# Bumps a cask that `brew bump-cask-pr` cannot handle.
#
# bump-cask-pr rewrites `version`/`sha256` through Homebrew's cask AST, and it
# refuses any cask whose stanzas sit inside nested system blocks (`on_macos`/
# `on_linux` wrapping `on_arm`/`on_intel`): it skips those tags as "unsupported
# nested system stanza", leaves the file untouched and fails with "Unable to
# update cask". The multi-variant casks here need that nesting because every
# OS/arch pair — plus the AVX2/baseline and musl/glibc variants — has its own
# asset. This script rewrites the `version` stanza and re-downloads each variant
# instead, so the bump workflow can fall back to it.
#
# The pairing convention is adjacency: every `url` stanza must sit next to the
# literal `sha256` it belongs to (a blank line or comment may separate them).
# URLs may embed `#{version}` or a local string variable such as the shared
# `base_url` prefix these casks use (`url_template.rb` resolves it). A checksum
# held in a variable or in a `sha256` hash is rejected instead of guessed at:
# inline it as a literal next to its URL.
#
# Usage: brew ruby .github/scripts/bump-cask.rb <cask> <new-version>

require "digest"
require "open3"
require_relative "url_template"

# How far a `sha256` stanza may sit from the `url` it belongs to.
PAIR_DISTANCE = 2
DOWNLOAD = "/tmp/bump-cask-download"

def download(url)
  _out, err, status = Open3.capture3("curl", "-fsSL", "-o", DOWNLOAD, url)
  abort "download failed for #{url}: #{err.strip}" unless status.success?

  Digest::SHA256.file(DOWNLOAD).hexdigest
end

name, new_version = ARGV
abort "usage: bump-cask.rb <cask> <new-version>" if name.nil? || new_version.nil?

file = "Casks/#{name}.rb"
original = File.read(file)

old_version = original[/^[ \t]*version[ \t]+"([^"]+)"/, 1]
abort "#{name}: no root `version` stanza" if old_version.nil?
abort "#{name}: composite version #{old_version} has to be bumped by hand" if old_version.include?(",")

contents =
  if old_version == new_version
    puts "#{name}: already at #{new_version}; verifying checksums"
    original
  else
    original.sub(%Q(version "#{old_version}"), %Q(version "#{new_version}"))
  end

assigns = UrlTemplate.assignments(contents)
spans = UrlTemplate.non_stable_spans(contents)
occurrences = UrlTemplate.urls(contents, assigns, new_version)
occurrences = occurrences.reject { |occurrence| spans.any? { |span| span.cover?(occurrence.line) } }
shas = UrlTemplate.shas(contents).reject { |sha| spans.any? { |span| span.cover?(sha.line) } }
abort "#{name}: no `url`/`sha256` stanzas found" if occurrences.empty? || shas.empty?

used = []
pairs = occurrences.map do |occurrence|
  sha = shas.reject { |candidate| used.include?(candidate.line) }
            .select { |candidate| (candidate.line - occurrence.line).abs <= PAIR_DISTANCE }
            .min_by { |candidate| (candidate.line - occurrence.line).abs }
  if sha.nil?
    abort "#{name}: no literal `sha256` next to #{occurrence.url}; " \
          "keep the checksum inline and on the neighbouring line"
  end

  used << sha.line
  [sha, occurrence]
end

lines = contents.lines
checksums = {}
sha_map = {}
pairs.each do |sha, occurrence|
  new_sha = checksums[occurrence.url] ||= download(occurrence.url)
  next if sha.sha == new_sha

  if sha_map.key?(sha.sha) && sha_map[sha.sha] != new_sha
    abort "#{name}: conflicting new checksums for #{sha.sha}"
  end

  sha_map[sha.sha] = new_sha
  lines[sha.line - 1] = lines[sha.line - 1].sub(%Q("#{sha.sha}"), %Q("#{new_sha}"))
  asset = occurrence.url.split("/").last
  puts "#{name}: #{asset} -> #{new_sha}"
end

updated = lines.join
if updated == original
  puts "#{name}: already at #{new_version}"
  exit 0
end

File.write(file, updated)

git_add = Open3.capture3("git", "add", file).last
abort "#{name}: git add failed" unless git_add.success?

git_commit = Open3.capture3("git", "commit", "-m", "#{name} #{new_version}").last
abort "#{name}: git commit failed" unless git_commit.success?

puts "#{name}: #{old_version} -> #{new_version} (#{sha_map.size} checksums updated)"
