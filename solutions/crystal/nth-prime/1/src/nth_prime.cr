
class NthPrime

  def self.prime(n : Int) : Int 
    raise(ArgumentError.new) if n < 1 
    list_of_primes = [2]
    while list_of_primes.size < n
      list_of_primes.push(next_prime(list_of_primes.last + 1 ))
    end
    list_of_primes.last 
  end

  def self.next_prime(initial_number) 
    return initial_number if prime_number?(initial_number)
    next_prime(initial_number + 1)
  end

  def self.prime_number?(number)
    (2...number).each do |divisor| 
      q,r = number.divmod divisor
      return false if r == 0
    end 
    true
  end
end

  

#   nth: (n)=>
#   if (n < 1)
#     throw "Prime is not possible"
#   else
#     lop = [2]
#     nth_index = (n - 1)
#     while lop[nth_index] == undefined
#        lop.push(Prime.recursive_add_to_lop( Prime.last_or_three(lop) , lop ) )
#     lop[lop.length - 1]


# recursive_add_to_lop: (int, arr)->
#   bool_array = (Prime.factors int, num for num in arr)
#   if bool_array.includes(true)
#     # not prime
#     Prime.recursive_add_to_lop (int + 2), arr
#   else
#     # next prime
#     int

# factors: (i, f)->
#   if i % f != 0
#     false
#   else
#     true
    
# last_or_three: (lop)->
#   # sets the initial value of the lop.last to 3 
#   if lop[lop.length - 1] <= 3
#     3
#   else
#     lop[lop.length - 1]
