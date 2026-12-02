program = STDIN.read.chomp

PATTERN = 'roygbv'
i = 0
p1 = 0

program.chars.each do |c|
  loop do
    p1 += 1
    i = (i + 1) % PATTERN.size
    break if PATTERN[i] == c
  end
end

puts p1
