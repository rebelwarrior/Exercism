# Please implement your solution to sieve in this file
class Primes
  def self.sieve(limit)
    return [] of Int32 if limit <= 1
    return [2] if limit == 2
    return [2,3] if limit == 3 
    m_6 = multiples_of_six(limit)
    lpp = build_list_possible_primes(m_6)
    output = cross_off(lpp, limit)
    output.unshift(3)
    output.unshift(2)
  end
  
  # Primes are located only above or below multiples of 6 past the first few. 
  # How do you create a list of multiples of six? Or do I?
  # just create a set of 6 ^ x and ask for next? 
  # then get the num above and below and check for divison against 5

  # 1. Generate first prunned list up to limit. 
  # 1a. Get multiples of six up to (limit minus one) first. 
  # 1b. Get numbers up and down from it and append to primes starter list [2,3].
  # 2. Prune list by removing multiples of primes. (like sieve) 


  def self.multiples_of_six(max)
    limit = max + 1
    output = [] of Int32
    next_six = 6
    loop do
      break if next_six > limit
      output.push next_six
      next_six = next_six + 6
    end
    output
  end

  def self.build_list_possible_primes(list_of_mult_six)
    list_of_mult_six.map do |m| 
      [m.pred, m.succ]
    end.flatten
  end

  def self.cross_off(list_of_possible_primes, max)
    output = list_of_possible_primes
    list_of_possible_primes.each do | prime_num |
      p = prime_num
      loop do 
        p_n = p * prime_num 
        break if max < p_n 
        output.delete(p_n) 
        p += 1 
      end 
    end
    output
  end 

end


