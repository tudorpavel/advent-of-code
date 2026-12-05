mat = STDIN.read.split("\n").map { |row| row.chars.map { it == '#' ? 1 : 0 } }
p1 = 0
p2 = 0

mat.each_with_index do |row, i|
  row.each_with_index do |_cell, j|
    next if mat[i][j].zero?

    # .#.
    # x.#
    # .#.
    #
    # moving clockwise from x:
    0.upto(i) do |f| # forward
      1.upto([mat.size-i-1, mat.size-j-f-1].min) do |r| # right
        next if mat[i-f][j+r].zero? ||
                mat[i-f+r][j+r+f].zero? ||
                mat[i+r][j+f].zero?

        p1 += 1 if f.zero?
        p2 += 1
      end
    end
  end
end

puts p1
puts p2
