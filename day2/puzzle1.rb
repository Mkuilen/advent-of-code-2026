# frozen_string_literal: true

input_path = File.expand_path('input.txt', __dir__)
abort("File not found: #{input_path}") unless File.exist?(input_path)
input = File.read(input_path).lines.map(&:chomp)

program = input[0].split('')
print(program)
print("\n")
pattern = ['r', 'o', 'y', 'g', 'b', 'v']

robot_distance = 0
waypoint = pattern.cycle
program.each_with_index do |char, index|
  until waypoint.peek == char
    robot_distance += 1
    waypoint.next
  end
  unless index == program.length - 1
    robot_distance += 1
    waypoint.next
  end
end

print(robot_distance)