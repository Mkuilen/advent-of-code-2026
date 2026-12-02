# frozen_string_literal: true

input_path = File.expand_path('input.txt', __dir__)
abort("File not found: #{input_path}") unless File.exist?(input_path)
input = File.read(input_path).lines.map(&:chomp)

program = input[0].split('')
pattern = ['r', 'o', 'y', 'g', 'b', 'v']
program_count = Array.new

pattern.each do |char|
  program_count << [char, program.count(char)]
end

new_program = Array.new
new_program << program_count[0][0] * program_count[0][1]
new_program << program_count[5][0] * program_count[5][1]
new_program << program_count[4][0] * program_count[4][1]
new_program << program_count[3][0] * program_count[3][1]
new_program << program_count[2][0] * program_count[2][1]
new_program << program_count[1][0] * program_count[1][1]

new_program = new_program.join.chars

robot_distance = 0
waypoint = pattern.cycle
new_program.each_with_index do |char, index|
  if robot_distance == 0 && index == 0
    robot_distance += 1
    waypoint.next
  end
  until waypoint.peek == char
    robot_distance += 1
    waypoint.next
  end
  unless index == new_program.length - 1
    robot_distance += 1
    waypoint.next
  end
end

print(robot_distance)
