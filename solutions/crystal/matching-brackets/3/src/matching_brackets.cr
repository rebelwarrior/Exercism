class MatchingBrackets
  def self.valid?(string : String): Bool 
    brackets = string.split(//).select!{ |s| bracket?(s) }
    return true if brackets.empty?
    pair?(brackets, [] of String) ? true : false
  end
  def self.bracket?(s : String): Bool
    s == "{" || s == "}" || 
    s == "(" || s == ")" || 
    s == "[" || s == "]" 
  end
  def self.bracket?(_n : Nil): Bool; false; end
  def self.open_bracket?(s : String): Bool
    s == "[" || s == "{" || s == "("
  end   
  def self.open_bracket?(_n : Nil): Bool; false; end
  def self.brackets_match?(prev_ : String, next_ : String): Bool
    (prev_ == "{" && next_ == "}") ||
    (prev_ == "[" && next_ == "]") ||
    (prev_ == "(" && next_ == ")") 
  end
  def self.pair?( supplying_array : Array(String)| Nil, recieving_array : Array(String) ): Bool
    if supplying_array.nil? || supplying_array.empty?
      recieving_array == supplying_array
    elsif open_bracket?(supplying_array[0])
      pair?( supplying_array[1..]?, recieving_array.unshift(supplying_array[0]) )
    elsif !recieving_array.empty? && brackets_match?(recieving_array[0], supplying_array[0])
      tail_of_recieving_array = recieving_array[1..]? ? recieving_array[1..] : [] of String
      pair?(supplying_array[1..]?, tail_of_recieving_array)
    else 
      recieving_array == supplying_array 
    end
  end          
end
