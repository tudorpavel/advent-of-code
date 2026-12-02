ids = STDIN.read.split("\n").map(&:to_i)

sorted = ids.tally.to_a.sort_by { it[1] }

# part 1
puts sorted.last(3).map(&:first).reduce(&:*)
# part 2
puts sorted.first(3).map(&:first).reduce(&:*)
