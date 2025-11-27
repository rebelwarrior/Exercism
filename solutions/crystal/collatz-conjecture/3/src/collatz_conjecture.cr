class CollatzConjecture
  def self.steps(input)
    raise ArgumentError.new() if input < 1
    count = 0
    until input == 1
      input = compute(input)
      count += 1
    end
    count
  end

  private def self.compute(n)
    if n % 2 != 0 
      3 * n + 1
    else 
      n / 2 
    end
  end
end
