class ArmstrongNumbers
  # Calculates wheather an Integer is an Armstrong Number
  def self.armstrong_number?(number : Int) : Bool
    array_of_digits = number.to_s.split("")
    size = array_of_digits.size
    array_of_digits.map { |s| s.to_i ** size }.sum == number
  end
end
