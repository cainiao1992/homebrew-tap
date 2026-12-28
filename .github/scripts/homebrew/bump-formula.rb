#!/usr/bin/env ruby
# frozen_string_literal: true

# Bumps a Homebrew formula's version, URLs and checksums.
#
# `brew bump-formula-pr` only rewrites root-level `url`/`sha256` stanzas, so it
# cannot handle formulae that define per-platform URLs inside `if OS.mac?` or
# `on_macos`/`on_linux` blocks (e.g. multi-variant releases). This script
# rewrites every stable `url`/`sha256` pair instead. URLs may embed
# `#{version}`, a hardcoded version tag, or a local string variable such as the
# shared `base_url` prefix these formulae use (`url_template.rb` resolves it).
#
# Checksums are matched to URLs by asset name, the convention used by
# `oven-sh/homebrew-bun`'s `scripts/release.rb`:
#
#     url "https://…/bun-linux-aarch64.zip"
#     sha256 "…" # bun-linux-aarch64.zip
#
# The trailing comment is the lookup key, so neither the stanza order nor the
# checksum order has to be kept in sync by hand. A formula that annotates only
# some of its checksums is rejected rather than guessed at; a formula with no
# annotations at all falls back to pairing by position, which is how formulae
# maintained elsewhere (e.g. by their own release workflow) keep working.
#
# The file is only written when every checksum re-download succeeds, so a
# failed bump leaves the formula untouched.
#
# Usage: brew ruby .github/scripts/bump-formula.rb <formula> <new-version>

require "digest"
require "open3"
require_relative "url_template"

# Formulae pinned to a build-stamped directory (upstream renames the release
# directory on every build: "…/download/<os>/<arch>/<unix-ts>_<version>/<asset>")
# cannot be rewritten from the version alone. The server's
# "…/redirect/latest/<os>/<arch>/release/<asset>" alias redirects to the current
# directory, so follow it and repin every `url`/`sha256` pair — resources
# included, otherwise ffprobe/ffplay would keep pointing at the previous build.
STAMPED_URL =
  %r{\A(?<origin>https://[^/]+)/download/(?<platform>[^/]+/[^/]+)/\d+_(?<version>[^/"]+)/(?<asset>[^/"]+)\z}
STAMPED_VARIABLE = /\A#\{(?<name>[A-Za-z_]\w*)\}(?<suffix>.*)\z/

ASSET_COMMENT = /#\s*(\S+)/
DOWNLOAD = "/tmp/bump-formula-download"

def download(url)
  _out, err, status = Open3.capture3("curl", "-fsSL", "-o", DOWNLOAD, url)
  abort "download failed for #{url}: #{err.strip}" unless status.success?

  Digest::SHA256.file(DOWNLOAD).hexdigest
end

def redirect_target(alias_url)
  target, err, status = Open3.capture3("curl", "-fsS", "-o", File::NULL, "-w", "%{redirect_url}", alias_url)
  abort "#{alias_url} failed: #{err.strip}" unless status.success?

  target.strip
end

# Pairs a checksum with the URL it belongs to by adjacency: every stanza here
# keeps its checksum on the neighbouring line.
def adjacent_sha(name, occurrence, shas, used)
  neighbours = [occurrence.line + 1, occurrence.line - 1]
  sha = shas.find { |candidate| neighbours.include?(candidate.line) && !used.include?(candidate.line) }
  abort "#{name}: no `sha256` stanza next to #{occurrence.url}" if sha.nil?

  used << sha.line
  sha
end

name, new_version = ARGV
abort "usage: bump-formula.rb <formula> <new-version>" if name.nil? || new_version.nil?

file = "Formula/#{name}.rb"
original = File.read(file)
contents = original

old_version = contents[/^[ \t]*version[ \t]+"([^"]+)"/, 1]
assigns = UrlTemplate.assignments(contents)
occurrences = UrlTemplate.urls(contents, assigns, old_version)

if occurrences.any? { |occurrence| STAMPED_URL.match?(occurrence.url) }
  # `resource` payloads live in the same stamped directory and are repinned with
  # it; the livecheck page is not part of the release and stays untouched.
  spans = UrlTemplate.livecheck_spans(contents)
  occurrences = occurrences.reject { |occurrence| spans.any? { |span| span.cover?(occurrence.line) } }
  unless occurrences.all? { |occurrence| STAMPED_URL.match?(occurrence.url) }
    abort "#{name}: stamped and plain URLs mixed; bump this formula by hand"
  end

  old_version ||= occurrences.filter_map { |occurrence| STAMPED_URL.match(occurrence.url)&.[](:version) }.first
  shas = UrlTemplate.shas(contents)
  lines = contents.lines
  used = []
  checksums = {}

  occurrences.each do |occurrence|
    match = STAMPED_URL.match(occurrence.url)
    abort "bump-formula: malformed stamped URL #{occurrence.url}" if match.nil?

    alias_url = "#{match[:origin]}/redirect/latest/#{match[:platform]}/release/#{match[:asset]}"
    target = redirect_target(alias_url)
    resolved = STAMPED_URL.match(target)&.[](:version)
    abort "#{name}: #{alias_url} redirected to an unexpected path #{target}" if resolved.nil?

    # A platform whose build under the alias still reports the old version means
    # upstream has not published everywhere yet: leave the formula alone and let
    # the next scheduled run pick it up.
    if resolved != new_version
      puts "#{name}: #{match[:platform]} still on #{resolved}, waiting for #{new_version}"
      exit 0
    end

    sha = adjacent_sha(name, occurrence, shas, used)
    new_sha = checksums[target] ||= download(target)
    lines[sha.line - 1] = lines[sha.line - 1].sub(%Q("#{sha.sha}"), %Q("#{new_sha}")) if sha.sha != new_sha

    # A `#{base_url}/<asset>` template is repinned on its assignment so the
    # formula keeps its shared prefix instead of inlining one URL per asset.
    variable = STAMPED_VARIABLE.match(occurrence.raw)
    candidates = variable && assigns.select { |a| (a.name == variable[:name]) && (a.line < occurrence.line) }
    assignment = candidates&.max_by(&:line)
    if assignment && "#{assignment.value}#{variable[:suffix]}" == occurrence.url
      unless target.end_with?(variable[:suffix])
        abort "#{name}: #{variable[:name]} does not end in #{variable[:suffix]}"
      end

      new_value = target.delete_suffix(variable[:suffix])
      lines[assignment.line - 1] = lines[assignment.line - 1].sub(%Q("#{assignment.value}"), %Q("#{new_value}"))
    else
      lines[occurrence.line - 1] = lines[occurrence.line - 1].sub(%Q(url "#{occurrence.raw}"), %Q(url "#{target}"))
    end
  end

  contents = lines.join
  if contents == original
    puts "#{name}: already at #{new_version}"
    exit 0
  end

  File.write(file, contents)
  puts "#{name}: #{old_version} -> #{new_version} (#{occurrences.size} urls repinned)"
else
  # Formulae pinned by hardcoded release tags carry no `version` stanza — audit
  # rejects one that only repeats the tag scanned from the URL. Read the version
  # off the release tag instead ("…/download/v2.3.0/curl-impersonate-v2.3.0.…").
  derived_version = old_version.nil?
  if derived_version
    old_version = occurrences.filter_map { |occurrence| occurrence.url[%r{/releases/download/v?([^/"]+)/}, 1] }.first
    abort "#{name}: no `version` stanza and no `/releases/download/<tag>/` URL" if old_version.nil?
  end

  # Replace every version occurrence in the file (the `version` stanza and any
  # hardcoded version tags inside URLs). The guards avoid partial-match
  # corruption. `#{version}` placeholders stay intact in the file and are only
  # expanded when URLs are resolved. `\b` cannot match inside a glued tag
  # ("…/v1.2.3/tool-v1.2.3", the tag is glued to a `v`), so that branch uses
  # digit lookarounds: the `v` is left untouched and stays in the rewritten URL,
  # while a leading `1` in "12.3.0" still cannot match "2.3.0".
  version_pattern =
    if derived_version
      /(?<!\d)#{Regexp.escape(old_version)}(?!\d)/
    else
      /\b#{Regexp.escape(old_version)}\b/
    end
  contents = contents.gsub(version_pattern, new_version)

  assigns = UrlTemplate.assignments(contents)
  occurrences = UrlTemplate.urls(contents, assigns, new_version)
  shas = UrlTemplate.shas(contents)

  # Strip `resource` and `livecheck` stanzas so their pinned URLs/checksums are
  # never rewritten or counted as stable URLs.
  spans = UrlTemplate.non_stable_spans(contents)
  stable_urls = occurrences.reject { |occurrence| spans.any? { |span| span.cover?(occurrence.line) } }
  stable_shas = shas.reject { |sha| spans.any? { |span| span.cover?(sha.line) } }
  abort "#{name}: no `url`/`sha256` stanzas found" if stable_shas.empty?

  named_shas = stable_shas.map { |sha| [sha, sha.rest[ASSET_COMMENT, 1]] }

  pairs =
    if named_shas.none? { |(_sha, asset)| asset.nil? }
      urls_by_asset = stable_urls.to_h { |occurrence| [occurrence.url.split("/").last, occurrence] }
      if urls_by_asset.size != stable_urls.size
        abort "#{name}: repeated asset names make `# <asset-name>` matching ambiguous"
      end

      named_shas.map do |(sha, asset)|
        url = urls_by_asset[asset]
        abort "#{name}: no `url` stanza ends in #{asset}" if url.nil?

        [sha, url]
      end
    else
      if named_shas.any? { |(_sha, asset)| !asset.nil? }
        abort "#{name}: only some `sha256` stanzas name their asset in a trailing comment"
      end

      if stable_urls.size != stable_shas.size
        abort "#{name}: #{stable_urls.size} `url` stanzas but #{stable_shas.size} `sha256` stanzas"
      end

      puts "#{name}: no `# <asset-name>` comments; pairing checksums by position"
      stable_shas.zip(stable_urls)
    end

  # Re-download every variant first; abort without writing if any fails. A
  # repeated old value always maps to one new value (same checksum implies the
  # same asset), so the rewrite below can replace globally; conflicting mappings
  # would mean a broken formula.
  checksums = {}
  sha_map = {}
  pairs.each do |sha, occurrence|
    new_sha = checksums[occurrence.url] ||= download(occurrence.url)
    next if sha.sha == new_sha

    if sha_map.key?(sha.sha) && sha_map[sha.sha] != new_sha
      abort "#{name}: conflicting new checksums for #{sha.sha}"
    end

    sha_map[sha.sha] = new_sha
  end

  updated = contents
  sha_map.each { |old_sha, new_sha| updated = updated.gsub(old_sha, new_sha) }

  if updated == original
    puts "#{name}: already at #{new_version}"
    exit 0
  end

  File.write(file, updated)
  puts "#{name}: #{old_version} -> #{new_version} (#{sha_map.size} checksums updated)"
end

git_add = Open3.capture3("git", "add", file).last
abort "#{name}: git add failed" unless git_add.success?

git_commit = Open3.capture3("git", "commit", "-m", "#{name} #{new_version}").last
abort "#{name}: git commit failed" unless git_commit.success?
