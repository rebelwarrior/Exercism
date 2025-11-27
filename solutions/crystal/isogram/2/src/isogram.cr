class Isogram
  def self.isogram?(string : String) : Bool
    chars = string.downcase.chars.reject! { |c| !c.letter? }
    chars.size == chars.uniq.size
  end
end
