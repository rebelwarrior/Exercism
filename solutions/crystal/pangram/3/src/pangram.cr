class Pangram
  def self.pangram?(sentence : String) : Bool
    alphabet_size = 26
    
    return false if sentence.size < alphabet_size
    
    unique_letters = 
      sentence
        .downcase
        .scan(/[a-z]/)
        .map { |m| m[0] }
        .compact.uniq.size
        
    unique_letters == alphabet_size
  end
end
