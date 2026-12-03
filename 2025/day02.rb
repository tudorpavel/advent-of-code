lines = STDIN.read.split("\n")
ranges = lines.first.split(',').map { |range_str| range_str.split('-').map(&:to_i) }

part1 = Set.new
part2 = Set.new

ranges.each do |start, finish|
  2.upto(finish.to_s.size) do |times|
    0.upto(('9' * (finish.to_s.size / times)).to_i) do |i|
      candidate = (i.to_s * times).to_i
      next if candidate < start || candidate > finish

      part1 << candidate if times == 2
      part2 << candidate
    end
  end
end

puts part1.sum
puts part2.sum
