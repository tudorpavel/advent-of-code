barcodes = STDIN.read.split("\n")

def min_check?(barcode, count)
  b = barcode.chars
  (b.size - 1).downto(0) do |i|
    next if b[i] == '?'
    i.step(0, -count) do |j|
      return false unless b[j] == '?' || b[j] == b[i]
    end
  end
  true
end

def find_min(barcode)
  1.upto(barcode.size) do |count|
    next unless min_check?(barcode, count)
    return count
  end
end

puts barcodes.map { find_min(it) }.sum # p1
puts find_min(barcodes.join) # p2
