class Squares
  def self.square_of_sum(integer : Int) : Int
    (1..integer).sum ** 2  
  end
  def self.sum_of_squares(integer : Int) : Int 
    (1..integer).map { |x| x ** 2 }.sum
  end
  def self.difference_of_squares(integer : Int) : Int 
    square_of_sum(integer) - sum_of_squares(integer)
  end
end