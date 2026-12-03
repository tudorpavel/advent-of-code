mat = STDIN.read.split("\n").map { |row| row.chars.map { it == '#' ? 1 : 0 } }

p1 = 0

mat.each_with_index do |row, i|
  row.each_with_index do |_cell, j|
    next if mat[i][j].zero?

    1.upto(mat.size - [i, j].max - 1) do |d|
      next if mat[i][j + d].zero? || mat[i + d][j].zero? || mat[i + d][j + d].zero?

      p1 += 1
    end
  end
end

puts p1
