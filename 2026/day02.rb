program = STDIN.read.chomp

PATTERN = 'roygbv'
PRIORITY = 'rvbgyo'

def p1(prog)
  i = 0
  res = 0

  prog.chars.each do |c|
    loop do
      res += 1
      i = (i + 1) % PATTERN.size
      break if PATTERN[i] == c
    end
  end

  res
end

puts p1(program)

freq = program.chars.tally
ideal = PRIORITY.chars.reduce('') { |acc, c| acc += c * (freq[c] || 0) }

puts p1(ideal)
