
class NthPrime

  def self.prime(n : Int) : Int 
    raise(ArgumentError.new) if n < 1 
    list_of_primes = [2]
    while list_of_primes.size < n
      list_of_primes.push(next_prime(list_of_primes.last + 1 ))
    end
    list_of_primes[n - 1]
  end

  private def self.next_prime(initial_number) 
    return initial_number if prime_number?(initial_number)
    next_prime(initial_number + 1)
  end

  private def self.prime_number?(number)
    (2..Math.sqrt(number)).each do |divisor| 
      _,r = number.divmod divisor
      return false if r == 0
    end 
    true
  end
end


