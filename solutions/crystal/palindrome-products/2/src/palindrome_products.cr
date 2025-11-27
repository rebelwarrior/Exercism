class PalindromeProducts
  @range : Range(Int32, Int32) # you can just declare the type
  def initialize(@min : Int32 , @max : Int32) : PalindromeProducts
    @range = Range.new(@min, @max) 
    self
  end
  def smallest : {Int32 | Nil, Array(Array(Int32)) | Array(Int32)}
    raise ArgumentError.new if @min > @max   
    @range.each do |n1| 
      @range.each do |n2| 
        if palindrome?(n1 * n2)
          return { n1 * n2, [[n1, n2]] }
        end
      end
    end
    {nil ,[] of Int32}
  end
  def largest : {Int32, Array(Array(Int32)) | Array(Int32)}
    raise ArgumentError.new if @min > @max  
    products = [] of Array(Int32)
    largest = 0 
    @range.reverse_each do |n1| 
      @range.reverse_each do |n2|
        n1n2 = n1 * n2  
        if palindrome?(n1n2)
          if largest > n1n2
            puts products.inspect
            #return {largest, products}
          else 
            largest = n1n2
            products.push [n1, n2].sort 
          end
        end
      end
    end
    {largest, products}
  end
  # def factorize(num : Int32) : Array(Array(Int32))
  #   #General Number Field Sieve (for large numbers?)
    
  # end
  def generate_products(n : Int32, m : Int32) : Array(Int32)
  end
  def palindrome?(num : Int32) : Bool 
    original = num.to_s 
    original == original.reverse 
  end
end

