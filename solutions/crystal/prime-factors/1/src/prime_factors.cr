class PrimeFactors
  def self.factors(number : Int) : Array(Int64)
    # number.prime_division.flatten ## In Ruby # require 'prime'
    prime_factors(number)
  end

  def self.prime_factors(n) : Array(Int64)
    result = [] of Int64
    number = n 
    p = 2i64 # prime number
    while number >= (p ** 2)
      if number % p == 0 
        result.push p 
        number = (number // p) 
      else
        p += 1 
      end
    end
    result.push(number.to_i64)if number > 1
    result 
  end
end