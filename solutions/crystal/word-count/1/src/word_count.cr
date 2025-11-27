module WordCount
  def self.count_words(sentence : String) : Hash(String, Int32)
    sentence
      .downcase
      .scan(/\b[[:alnum:]']+\b/)
      .map { |regexmatch| regexmatch[0] }
      .tally
  end
end
