lines = STDIN.read.split("\n")
ranges = lines.first.split(',').map { |range_str| range_str.split('-').map(&:to_i) }

part1 = 0
part2 = 0

ranges.each do |start, finish|
  start.upto(finish) do |n|
    next if n.to_s.size.odd?

    a, b = n.to_s.chars.each_slice(n.to_s.size / 2).map(&:join).map(&:to_i)
    part1 += n if a == b
  end
end

puts part1
