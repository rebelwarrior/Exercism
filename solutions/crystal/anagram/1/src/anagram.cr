class Anagram
  def self.find(word : String, list_of_words : Array(String)) : Array(String)
    limit = word.size
    downcase_word = word.downcase
    sorted_word = downcase_word.split("").sort
    list_of_words.select do |w|
      w.size == limit &&
        w.downcase != downcase_word &&
        w.downcase.split("").sort == sorted_word
    end
  end
end
