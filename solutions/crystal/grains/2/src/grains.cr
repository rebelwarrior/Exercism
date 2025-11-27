module Grains
  extend self 
  def square(i : Int ) : Int
    raise(ArgumentError.new) if i > 64 
    2u64 ** (i - 1)
  end
  def total : Int 
    # sum of all the squares
    (1..64).reduce(0u64) { |acc, i| square(i) + acc }
  end
end
