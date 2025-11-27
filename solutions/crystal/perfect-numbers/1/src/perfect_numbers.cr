class PerfectNumbers
  def self.classify(number : Int) : String?
    raise ArgumentError.new("Number must be larger than zero.") if number <= 0
    aliquot_sum = get_proper_divisors(number).sum
    case 
    when aliquot_sum == number 
      "perfect"
    when aliquot_sum > number 
      "abundant"
    when aliquot_sum < number
      "deficient"
    end
  end

  def self.get_proper_divisors(number : Int) : Array(Int32)
    # number.prime_division.flatten.uniq ## In ruby # require 'prime'
    (1...number).select { |n| number % n == 0 }
  end
end