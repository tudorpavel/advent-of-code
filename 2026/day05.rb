buttons = STDIN.read.chomp.split(' ').map do |str|
  case
  when str[1] == '*'
    ->(n) { n * str[2].to_i }
  when str[1] == '/'
    ->(n) { n / str[2].to_i }
  when str[2] == '-'
    ->(n) { n.to_s.gsub(str[1], str[4]).to_i }
  when str[1] == 'o'
    ->(n) { n.to_s(8).to_i }
  when str[1] == 'b'
    ->(n) { n.to_s[..-2].to_i }
  else
    ->(n) { (n.to_s + str[1]).to_i }
  end
end

########## Part 1 ##########

p1 = Set.new

1.upto(3) do |count|
  buttons.repeated_permutation(count) do |perm|
    p1 << perm.reduce(0) { |acc, btn| btn.call(acc) }
  end
end

puts p1.sum

########## Part 2 ##########

def call(n, proc)
  res = proc.call(n)
  return n if res.to_s.size > 4
  res
end

# BFS recurse the tree only on branches that found a never-before-seen num
#              0
# [9] [*9] [/2] [1->9] [oct] [bksp]
# 9   0    0    0      0     0
#
#              9
# [9] [*9] [/2] [1->9] [oct] [bksp]
# 9   81   4    9      11    0
q = [0]
p2 = Set.new

while !q.empty?
  n = q.shift
  buttons.each do |btn|
    res = call(n, btn)
    next if p2.include?(res)
    q << res
    p2 << res
  end
end

puts p2.sum
