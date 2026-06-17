#!/usr/bin/env ruby
# frozen_string_literal: true

require "yaml"
require "pathname"

ROOT = Pathname.new(File.expand_path("..", __dir__))
SKILLS = ROOT.join("skills")

ok = true

Dir[SKILLS.join("icra-*", "SKILL.md")].sort.each do |skill_file|
  text = File.read(skill_file, encoding: "UTF-8")
  unless text.start_with?("---\n") && text.split(/^---\s*$/, 3).length >= 3
    warn "bad frontmatter: #{skill_file}"
    ok = false
    next
  end

  frontmatter = text.split(/^---\s*$/, 3)[1]
  yaml = YAML.safe_load(frontmatter)
  folder_name = File.basename(File.dirname(skill_file))

  unless yaml.is_a?(Hash) &&
         yaml.keys.sort == %w[description name] &&
         yaml["name"] == folder_name &&
         yaml["description"].to_s.length > 20
    warn "bad yaml/name: #{skill_file} #{yaml.inspect}"
    ok = false
  end
end

Dir[SKILLS.join("icra-*", "manifest.yaml")].sort.each do |manifest|
  root = Pathname.new(File.dirname(manifest))
  yaml = YAML.safe_load(File.read(manifest, encoding: "UTF-8"))

  Array(yaml["always_load"]).each do |path|
    resolved = root.join(path).cleanpath
    next if resolved.file?

    warn "missing always_load #{manifest}: #{path} -> #{resolved}"
    ok = false
  end

  (yaml.dig("axes") || {}).each do |axis, config|
    (config["values"] || {}).each do |value, path|
      resolved = root.join(path).cleanpath
      next if resolved.file?

      warn "missing axis #{manifest}: #{axis}.#{value} #{path}"
      ok = false
    end
  end

  Array(yaml.dig("references", "on_demand")).each do |item|
    path = item["path"]
    next unless path

    resolved = root.join(path).cleanpath
    next if resolved.file?

    warn "missing reference #{manifest}: #{path}"
    ok = false
  end
end

if ok
  puts "validation passed"
else
  warn "validation failed"
  exit 1
end
