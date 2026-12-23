# Run from the website root. Only reads metadata and prints JSON.
require "yaml"
require "date"
require "json"

key = ARGV.fetch(0, "").delete_prefix("_books/").delete_suffix(".md")
abort "Usage: ruby book_brief.rb BOOK_SLUG" unless key.match?(/\A[a-zA-Z0-9_-]+\z/)
path = "_books/#{key}.md"
abort "Missing #{path}" unless File.file?(path)
front = File.read(path)[/\A---\s*\n(.*?)^---\s*$/m, 1]
abort "Missing YAML front matter" unless front
book = YAML.safe_load(front, permitted_classes: [Date, Time])
isbn = book.fetch("isbn").to_s
data = YAML.safe_load(File.read("_data/book_spines.yml")).fetch(isbn, {})
cover = book.fetch("cover").sub(%r{\A/}, "")
warnings = []
warnings << "Check original cover path" unless cover.start_with?("https://", "http://") || File.file?(cover)
warnings << "Find edition dimensions before finalizing" unless %w[height width].all? { |k| data[k].to_f.positive? }
warnings << "Verify palette against actual image" if %w[paper ink accent].any? { |k| !data[k].to_s.match?(/\A[0-9a-f]{6}\z/i) }
warnings << "Set main_color from the finished spine" unless data["main_color"].to_s.match?(/\A[0-9a-f]{6}\z/)
title = book.fetch("title")
row = [key, *data.values_at("height", "width", "paper", "ink", "accent"), title.split(": ").first, book.fetch("author"), cover]
puts JSON.pretty_generate({isbn: isbn, main_color: data["main_color"], title: title, collection_row: row, warnings: warnings})
