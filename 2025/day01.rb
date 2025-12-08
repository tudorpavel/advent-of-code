lines = STDIN.read.split("\n")

dial = 50
part1 = 0
part2 = 0
lines.each do |line|
  num = line[1..].to_i
  zero_start = dial.zero?
  dial += if line[0] == 'L'
    -num
  else
    num
  end
  zero_count = (dial / 100).abs
  part2 += zero_count
  part2 -= 1 if zero_start && line[0] == 'L'
  dial = dial % 100
  if dial.zero?
    part1 += 1
    part2 += 1 if line[0] == 'L'
  end
end

puts part1
puts part2
