filename = "input.txt"

VALUES = {
  "r" => 0,
  "o" => 1,
  "y" => 2,
  "g" => 3,
  "b" => 4,
  "v" => 5
}.freeze

file = File.open(filename)
program = file.read.chomp!

def letter_cost(current, target)
  target_value = VALUES[target]

  if target_value > current
    return target_value - current
  elsif target_value < current
    return VALUES.length + target_value - current
  else
    return VALUES.length
  end
end

value = 0
total = 0

program.split("").each do |instruction|
  instruction_value = VALUES[instruction]
  total += letter_cost(value, instruction)
  value = instruction_value
end

# best letter at a certain point given the current value function
def best_letter(current)

end
program_instructions = program.chars.tally

puts total
