class Pangram
  def self.pangram?(sentence : String): Bool
    if sentence.empty?
      false
    else
      sentence = sentence.downcase
      ! "abcdefghijklmnopqrstuvwxyz".split("").map { |c|
        sentence.includes?(c)
      }.includes?(false)
    end
  end
end