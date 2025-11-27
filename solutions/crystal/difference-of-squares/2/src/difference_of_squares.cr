module Squares
  extend self

  def square_of_sum(integer : Int) : Int
    (1..integer).sum ** 2
  end

  def sum_of_squares(integer : Int) : Int
    (1..integer).sum { |x| x ** 2 }
  end

  def difference_of_squares(integer : Int) : Int
    square_of_sum(integer) - sum_of_squares(integer)
  end
end
