#!/usr/bin/env ruby
# frozen_string_literal: true

# Resolves the `url` templates used by the tap's bump scripts.
#
# The formulae and casks here build per-platform URLs from a shared prefix:
#
#     base_url = "https://…/download/v#{version}/tool"
#     url "#{base_url}-macos-arm64.tar.gz"
#
# Release tooling cannot follow that indirection: `brew bump-*-pr` only rewrites
# the literal `url` text, and the re-download step needs absolute URLs, so a
# template ends up handed to curl as-is ("URL rejected: No host part in the
# URL"). This module turns each `url` stanza back into the absolute URL it
# evaluates to.
#
# Variables are bound by position, the way Ruby scopes them: an interpolated
# name resolves to the nearest preceding `name = "…"` assignment, so a
# per-platform `base_url` assigned inside an `if OS.mac?` branch resolves to its
# own branch's value. Anything more dynamic than a string literal (a ternary, a
# heredoc, a method call) is rejected instead of guessed at.

# Turns `url` templates into the absolute URLs they evaluate to.
module UrlTemplate
  # Interpolation of a bare variable name. A regexp, not a string, so
  # `Lint/InterpolationCheck` cannot "simplify" it.
  INTERPOLATION = /#\{([A-Za-z_]\w*)\}/
  ASSIGNMENT = /\A[ \t]*(?<name>[a-z_]\w*)[ \t]*=[ \t]*"(?<value>(?:[^"\\]|\\.)*)"[ \t]*\z/
  URL_STANZA = /\A[ \t]*url[ \t]+"(?<raw>(?:[^"\\]|\\.)*)"/
  SHA_STANZA = /\A[ \t]*sha256[ \t]+"(?<sha>[0-9a-f]{64})"(?<rest>.*)\z/
  # Blocks that pin their own URL/checksums instead of the package's release: a
  # `resource` downloads its own payload and `livecheck` pins the page it scans.
  RESOURCE_BLOCK = /\A(?<indent>[ \t]*)resource\s+"[^"]+"\s+do[ \t]*\z/
  LIVECHECK_BLOCK = /\A(?<indent>[ \t]*)livecheck\s+do[ \t]*\z/
  NON_STABLE_BLOCK = /\A(?<indent>[ \t]*)(?:resource\s+"[^"]+"|livecheck)\s+do[ \t]*\z/

  # A `name = "…"` assignment.
  Assignment = Struct.new(:line, :name, :value)

  # A `url "…"` stanza: the template as written and the URL it resolves to.
  Stanza = Struct.new(:line, :raw, :url)

  # A literal `sha256 "…"` stanza; `rest` keeps any trailing comment.
  Sha = Struct.new(:line, :sha, :rest)

  module_function

  # Every string-literal assignment, in file order.
  def assignments(text)
    text.each_line.with_index(1).filter_map do |line, number|
      match = ASSIGNMENT.match(line.chomp)
      Assignment.new(number, match[:name], match[:value]) if match
    end
  end

  # Expands `#{name}` placeholders. `version` comes from the caller (the version
  # being bumped to) instead of the file.
  def resolve(raw, line, assigns, version, trail = [])
    resolved = raw.gsub(INTERPOLATION) do
      name = Regexp.last_match(1)
      next version.to_s if name == "version"

      abort "bump: circular `#{name}` assignment" if trail.include?(name)

      assignment = assigns.select { |a| (a.name == name) && (a.line < line) }.max_by(&:line)
      abort "bump: cannot resolve `#{name}` on line #{line}" if assignment.nil?

      resolve(assignment.value, assignment.line, assigns, version, trail + [name])
    end
    abort "bump: unresolved interpolation left in `#{raw}` on line #{line}" if resolved.include?('#{')

    resolved
  end

  # Every `url` stanza, resolved. Templates that do not resolve to an absolute
  # URL abort here rather than reach curl with a bare suffix.
  def urls(text, assigns, version)
    text.each_line.with_index(1).filter_map do |line, number|
      match = URL_STANZA.match(line.chomp)
      next if match.nil?

      url = resolve(match[:raw], number, assigns, version)
      unless url.match?(%r{\Ahttps?://})
        abort "bump: `url` on line #{number} does not resolve to an absolute URL (#{url})"
      end

      Stanza.new(number, match[:raw], url)
    end
  end

  # Every stanza that pins a literal SHA-256.
  def shas(text)
    text.each_line.with_index(1).filter_map do |line, number|
      match = SHA_STANZA.match(line.chomp)
      Sha.new(number, match[:sha], match[:rest]) if match
    end
  end

  # Line ranges covered by `resource`/`livecheck` blocks.
  def non_stable_spans(text)
    block_spans(text, NON_STABLE_BLOCK)
  end

  # Line ranges covered by `livecheck` blocks alone: a stamped formula repins its
  # `resource` payloads along with its stable URLs, but never the livecheck page.
  def livecheck_spans(text)
    block_spans(text, LIVECHECK_BLOCK)
  end

  def block_spans(text, pattern)
    spans = []
    opened = nil
    text.each_line.with_index(1) do |line, number|
      if opened.nil?
        match = pattern.match(line.chomp)
        opened = [number, match[:indent]] if match
      elsif line.chomp == "#{opened[1]}end"
        spans << (opened[0]..number)
        opened = nil
      end
    end
    abort "bump: unterminated block starting on line #{opened[0]}" if opened

    spans
  end
end
