module PythagoreanTriplet
  def self.triplets_with_sum(sum : Int32) : Array(Array(Int32))
    Range.new(1,(sum/2)).map { |a| 
        # b = ((b + c)² - a²) / (2(b + c))
        b_plus_c = sum - a 
        b = (b_plus_c ** 2 - a ** 2) // ( 2 * b_plus_c)
        c = (Math.sqrt ( a ** 2 + b ** 2 )).to_i32
        if a < b && a + b + c == sum
         [a,b,c]
        else 
          nil 
        end
    }.compact
  end
end
