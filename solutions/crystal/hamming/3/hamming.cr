class ArgumentError < Exception
end


class Hamming
  def self.compute(a : String, b : String): Int
    raise ArgumentError.new unless a.size == b.size
    if a.size == 0 || a == b
      0
    else
      strand1 = a.split(//)
      strand2 = b.split(//)

      strand1.zip(strand2).map do |e|
        if e.first? == e.last?
          0
        else
          1
        end
      end.sum
    end
  end
end