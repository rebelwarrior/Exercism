class Pangram
  def self.pangram?(sentence : String) : Bool
    aplhabet_size = 26
    unique_letters = sentence.downcase.scan(/[a-z]/).map { |m| m[0] }.uniq.size
    unique_letters == aplhabet_size
  end
end
