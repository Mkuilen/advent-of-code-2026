# frozen_string_literal: true

input_path = File.expand_path('input.txt', __dir__)
abort("File not found: #{input_path}") unless File.exist?(input_path)
input = File.read(input_path).lines.map(&:chomp)

ids = Array.new

input.each do |line|
  next if ids.any? { |id| id[0] == line.to_i }

  ids << [line.to_i, input.count(line)]
end

ids = ids.sort_by { |id| -id[1] }

print(ids[0][0] * ids[1][0] * ids[2][0])
