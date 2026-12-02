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

value = 0
total = 0

program.split("").each do |instruction|
  instruction_value = values[instruction]

  if instruction_value > value
    total += instruction_value - value
    value = instruction_value
  elsif instruction_value < value
    steps = values.length + instruction_value - value
    total += steps
    value = instruction_value
  else
    total += values.length
  end
end

puts total
