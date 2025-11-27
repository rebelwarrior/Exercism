class Binary
  def self.to_decimal(string : String) : Int
    unless string.match(/\A[0-1]*\z/)
      raise ArgumentError.new("Contains more than Binary Numerical Characters.")
    end
    sequence = string.split("").reverse.each_with_index.reduce(0) do |acc, (n, i)|
      if n == "1"
        (2 ** i) + acc
      else
        acc
      end
    end
  end
end
