filename = "input.txt"

VALUES = {
  "r" => 0,
  "o" => 1,
  "y" => 2,
  "g" => 3,
  "b" => 4,
  "v" => 5
}.freeze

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

def compute_program_cost(program)
  value = 0
  total = 0

  program.split("").each do |instruction|
    instruction_value = VALUES[instruction]
    total += letter_cost(value, instruction)
    value = instruction_value
  end

  return total
end

def best_letter(current, available_instructions)
  best = { letter: nil, cost: -Float::INFINITY }
  available_instructions.each do |instruction, quantity|
    cost = letter_cost(current, instruction)
    if cost > best[:cost]
      best[:letter] = instruction
      best[:cost] = cost
    end
  end

  return best
end

def best_rearranged_program(program)
  program_instructions = program.chars.tally
  rearranged_program = ""
  program_cost = 0
  current = 0

  program.length.times do
    best = best_letter(current, program_instructions)
    current = VALUES[best[:letter]]
    rearranged_program << best[:letter]
    program_cost += best[:cost]

    if program_instructions[best[:letter]] == 1
      program_instructions.delete(best[:letter])
    else
      program_instructions[best[:letter]] -= 1
    end
  end

  return rearranged_program
end

file = File.open(filename)
program = file.read.chomp!

puts compute_program_cost(program)
puts compute_program_cost(best_rearranged_program(program))
