class ReverseString
  def self.reverse(string : String) : String 
    String.new(string.to_slice.clone.reverse!)
  end
end
