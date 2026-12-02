lines = STDIN.read.split("\n")
ranges = lines.first.split(',').map { |range_str| range_str.split('-').map(&:to_i) }

part1 = 0
part2 = 0

ranges.each do |start, finish|
  start.upto(finish) do |n|
    1.upto(n.to_s.size / 2) do |slice_size|
      slices = n.to_s.chars.each_slice(slice_size).map(&:join)
      next if slices.uniq.size > 1

      part1 += n if slices.size == 2
      part2 += n
      break
    end
  end
end

puts part1
puts part2
