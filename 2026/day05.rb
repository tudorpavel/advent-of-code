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

p1 = Set.new

0.upto(buttons.size-1) do |i|
  p1 << buttons[i].call(0)
  0.upto(buttons.size-1) do |j|
    p1 << buttons[j].call(buttons[i].call(0))
    0.upto(buttons.size-1) do |k|
      p1 << buttons[k].call(buttons[j].call(buttons[i].call(0)))
    end
  end
end

puts p1.sum
