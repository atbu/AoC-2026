filename = "input.txt"

values = {
  "r" => 0,
  "o" => 1,
  "y" => 2,
  "g" => 3,
  "b" => 4,
  "v" => 5
}

file = File.open(filename)
program = file.read.chomp!

def letter_cost(current, target):
  target_value = values[target]

  if target_value > current
    return target_value - value
  elsif instruction_value < current
    return values.length + target_value - current
  else
    return values.length
  end
end

value = 0
total = 0

program.split("").each do |instruction|
  instruction_value = values[instruction]
  total += letter_cost(value, instruction)
  value = instruction_value
end

puts total
