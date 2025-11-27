class ArmstrongNumbers
  def self.armstrong_number?(number : Int) : Bool
    array_of_digits = number.to_s.split("").map { |s| s.to_i }
    size = array_of_digits.size
    array_of_digits.map { |i| i**size }.sum == number
  end
end
