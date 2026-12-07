barcodes = STDIN.read.split("\n")

def min_check?(barcode, count)
  b = barcode.chars
  (b.size - 1).downto(0) do |i|
    next if b[i] == '?'
    i.step(0, -count) do |j|
      return false unless ['?', b[i]].include?(b[j])
    end
  end
  true
end

p1 = 0

barcodes.each do |b|
  1.upto(b.size) do |count|
    next unless min_check?(b, count)
    p1 += count
    break
  end
end

puts p1
