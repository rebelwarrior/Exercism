# Please implement your solution to proverb in this file
class Proverb
  def self.recite(words : Array(String)) : Array(String)
    return [] of String if words.empty?

    previous_word = ""
    final_word = words.first?.to_s
    result = [] of String
    
    words.each_with_index do |word, index|
      result.push proverb_line(previous_word, word) unless index.zero?
      previous_word = word
    end
    result.push final_line(final_word)
  end

  def self.proverb_line(word : String, following_word : String) : String
    "For want of a #{word} the #{following_word} was lost."
  end

  def self.final_line(word : String) : String
    "And all for the want of a #{word}."
  end
end
