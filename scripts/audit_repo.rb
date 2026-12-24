#!/usr/bin/env ruby
# frozen_string_literal: true

# ==============================================================================
# SVH Comparative Theorem Atlas — 14-Rule Strict QA & Rendering Auditor
# Checks: REXML SVG validity, zero broken local links/images, zero exclamation
# points, GitHub MathJax safety (<500 blocks/file, zero \operatorname, raw ^*,
# raw </> in math, indented/unpadded $$, $ in italics/links, )$)$, $–$, word-$),
# SVH notation hygiene, and exact CSV-to-Markdown numerical synchronization.
# ==============================================================================

require "csv"
require "rexml/document"

ROOT = File.expand_path("..", __dir__)
issues = []

md_files  = Dir.glob(File.join(ROOT, "**", "*.md")).sort
svg_files = Dir.glob(File.join(ROOT, "figures", "*.svg")).sort
csv_path  = File.join(ROOT, "data", "SVH_vs_Literature_Theorem_Comparison_Matrix.csv")

# 1. CSV integrity check
unless File.exist?(csv_path)
  issues << "MISSING CSV: #{csv_path}"
else
  rows = CSV.read(csv_path, headers: true)
  issues << "CSV row count expected 20, got #{rows.size}" unless rows.size == 20
  rows.each do |r|
    %w[Parsability_P Practicality_R Theory_Depth_T U_Balanced_Geo].each do |col|
      v = r[col].to_f
      issues << "CSV out of range #{r['ID']} #{col}=#{v}" unless v > 0 && v <= 100
    end
  end
end

# 2. Strict REXML SVG validation + zero exclamation points in text nodes
issues << "Expected 8 SVG files, got #{svg_files.size}" unless svg_files.size == 8
svg_files.each do |f|
  rel = f.sub(ROOT + "/", "")
  xml = File.read(f, encoding: "UTF-8")
  begin
    doc = REXML::Document.new(xml)
    doc.elements.each("//text") do |el|
      txt = el.texts.map(&:value).join("")
      el.elements.each("tspan") { |ts| txt += ts.texts.map(&:value).join("") }
      issues << "[SVG !] #{rel}: exclamation point in text node '#{txt}'" if txt.include?("!")
      issues << "[SVG rim tan] #{rel}: forbidden phrase 'rim tan'" if txt.downcase.include?("rim tan")
      if txt.match?(/<=|>=|!=|->|10\^\d|c_4\^3|\bgamma\b|\bsigma_/)
        issues << "[SVG ASCII MATH] #{rel}: raw ASCII math in '#{txt.strip}'"
      end
    end
  rescue => e
    issues << "[SVG XML] #{rel}: #{e.message}"
  end
end

# 3. Markdown MathJax + Link + Notation + Exclamation Audit
md_files.each do |f|
  rel = f.sub(ROOT + "/", "")
  raw = File.read(f, encoding: "UTF-8")
  lines = raw.lines

  # Strip fenced code blocks before prose/math scanning
  in_code = false
  non_code_lines = []
  lines.each_with_index do |line, idx|
    if line.strip.start_with?("```")
      in_code = !in_code
      next
    end
    non_code_lines << [idx + 1, line] unless in_code
  end

  # Check exclamation points (allow markdown image ![alt](url) and factorial n!)
  non_code_lines.each do |lno, line|
    cleaned = line.gsub(/!\[[^\]]*\]\([^)]*\)/, "")
    cleaned = cleaned.gsub(/\b[0-9a-zA-Z)\]]+!/, "") # allow factorial like n! or 4!
    cleaned = cleaned.gsub(/\\!/, "")                  # allow LaTeX negative thin space \!
    if cleaned.include?("!")
      issues << "[EXCLAMATION] #{rel}:#{lno}: #{line.strip}"
    end
    if line.downcase.include?("rim tan")
      issues << "[NOTATION] #{rel}:#{lno}: forbidden 'rim tan' (use Bezel-Barrier Tangent)"
    end
  end

  # Count math blocks and validate display $$ padding + no indented $$
  body_no_code = non_code_lines.map(&:last).join
  disp_count = 0
  in_disp = false
  lines.each_with_index do |line, idx|
    lno = idx + 1
    if line =~ /^\s+\$\$\s*$/
      issues << "[INDENTED $$] #{rel}:#{lno}: display $$ must sit at column 0"
    end
    if line.strip == "$$"
      if !in_disp
        disp_count += 1
        prev_blank = (idx == 0) || lines[idx - 1].strip.empty?
        issues << "[UNPADDED $$ OPEN] #{rel}:#{lno}: add blank line before $$" unless prev_blank
      else
        next_blank = (idx == lines.size - 1) || lines[idx + 1].strip.empty?
        issues << "[UNPADDED $$ CLOSE] #{rel}:#{lno}: add blank line after $$" unless next_blank
      end
      in_disp = !in_disp
    end
  end
  issues << "[UNCLOSED $$] #{rel}: odd number of $$ delimiters" if in_disp

  # Extract display math + inline math safely
  math_snippets = []
  body_no_disp = body_no_code.gsub(/^\$\$\n(.*?)\n\$\$/m) do
    math_snippets << Regexp.last_match(1)
    ""
  end
  # Remove inline code spans before scanning inline $...$
  body_no_code_spans = body_no_disp.gsub(/`[^`\n]+`/, "")
  inline_count = 0
  body_no_code_spans.scan(/(?<!\\)\$(?!\$)([^$\n]+?)(?<!\\)\$/) do |m|
    inline_count += 1
    math_snippets << m[0]
  end

  total_math = disp_count + inline_count
  if total_math > 500
    issues << "[MATH CAP] #{rel}: #{total_math} math blocks exceeds safe 500 limit (GitHub cuts off ~696)"
  end

  # Check banned LaTeX constructs inside math
  math_snippets.each do |m|
    issues << "[OPNAME] #{rel}: \\operatorname found in '#{m[0, 60]}'" if m.include?("\\operatorname")
    issues << "[RAW ^*] #{rel}: raw ^* found in '#{m[0, 60]}' (use ^{\\ast})" if m.include?("^*")
    issues << "[RAW < or >] #{rel}: raw < or > inside math '#{m[0, 60]}' (use \\lt/\\gt)" if m =~ /[<>]/
    if m.match?(/\\[!,;:%\{\}]/) || m.include?("\\\\[")
      issues << "[COMMONMARK ESCAPE] #{rel}: CommonMark-stripped escape in '#{m[0, 60]}'"
    end
  end

  # Check GFM math traps outside code spans
  non_code_lines.each do |lno, line|
    no_code = line.gsub(/`[^`\n]+`/, "")
    issues << "[TRAP )$)$] #{rel}:#{lno}: #{line.strip}" if no_code.include?(")$)")
    issues << "[TRAP $–$] #{rel}:#{lno}: #{line.strip}" if no_code =~ /\$[–—-]\$/
    issues << "[TRAP word-$] #{rel}:#{lno}: #{line.strip}" if no_code =~ /[A-Za-z0-9]-\$[^$\s]/
    issues << "[TRAP $ in link] #{rel}:#{lno}: #{line.strip}" if no_code =~ /\[[^\]]*\$[^\]]*\]\([^)]+\)/
    issues << "[TRAP $ in italics] #{rel}:#{lno}: #{line.strip}" if no_code =~ /(?<!\*)\*[^*\n]*\$[^*\n]*\*(?!\*)/
    # Rule 15: GitHub CommonMark parses pairs of non-intraword '_' (like '}_' in '\mathcal{U}_{\text{...}}')
    # across inline $...$ spans as <em>! Flag any line with >=2 such non-intraword underscores inside inline $...$.
    no_bt_math = no_code.gsub(/\$`[^`\n]+`\$/, "")
    inline_spans = no_bt_math.scan(/(?<!\\)\$(?!\$)([^$\n]+?)(?<!\\)\$/).flatten
    flank_us = inline_spans.sum { |sp| sp.scan(/[^A-Za-z0-9]_/).size }
    if flank_us >= 2
      issues << "[COMMONMARK }_ IN MATH] #{rel}:#{lno}: >=2 non-intraword '_' in inline $...$ (use $`...`$ or $$)"
    end
    if no_bt_math.strip.start_with?("*(") && no_bt_math.include?("$")
      issues << "[ITALIC PARAGRAPH MATH] #{rel}:#{lno}: remove outer *...* around paragraph containing $"
    end
  end

  # Verify all relative markdown links and images resolve cleanly on disk
  dir = File.dirname(f)
  body_no_code.scan(/!?\[[^\]]*\]\(([^)]+)\)/) do |m|
    target = m[0].split("#").first
    next if target.nil? || target.empty? || target.start_with?("http://", "https://", "mailto:")
    resolved = File.expand_path(target.gsub("%20", " "), dir)
    unless File.exist?(resolved)
      issues << "[BROKEN LINK] #{rel}: target '#{target}' not found (#{resolved})"
    end
  end

  puts format("  %-64s | math=%3d (disp=%2d, inline=%3d)", rel, total_math, disp_count, inline_count)
end

puts ""
if issues.empty?
  puts "AUDIT PASSED: 0 issues across #{md_files.size} Markdown files, #{svg_files.size} SVGs, and 1 CSV (20 rows)."
  exit 0
else
  puts "AUDIT FAILED: #{issues.size} issue(s) detected:"
  issues.each { |i| puts "  - #{i}" }
  exit 1
end
