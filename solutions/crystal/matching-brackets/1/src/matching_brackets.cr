class MatchingBrackets
  def self.valid?(string : String): Bool 
    brackets = string.split(//).select!{ |s| bracket?(s) }
    puts brackets 
    return true if brackets.empty?
    pair?(brackets, [] of String) ? true : false
  end
  def self.bracket?(s : String): Bool
    s == "{" || s == "}" || 
    s == "(" || s == ")" || 
    s == "[" || s == "]" 
  end
  def self.open_bracket?(s : String): Bool
    s == "[" || s == "{" || s == "("
  end   
  def self.brackets_match?(prev, next_): Bool
    (prev == "{" && next_ == "}") ||
    (prev == "[" && next_ == "]") ||
    (prev == "(" && next_ == ")") || 
    false 
  end
  def self.pair?( string1 : Array(String), string2 : Array(String) ): Bool?
    if open_bracket?(string2.first)
      pair?( string1.unshift(string2[0]), string2[1..] )
    elsif brackets_match?(string1[0], string2[0])
      pair?(string1[1..], string2[1..])
    else 
      string1 == string2 
    end
  end          
end
