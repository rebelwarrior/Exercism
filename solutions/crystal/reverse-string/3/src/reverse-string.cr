class ReverseString
  def self.reverse(string : String) : String 
    String.new(string.to_slice.reverse)
  end
end
