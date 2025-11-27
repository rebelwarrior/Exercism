class Isogram
  def self.isogram?(string : String) : Bool
    chars = string.downcase.chars.reject! { |c| !c.alphanumeric? }
    chars.size == chars.uniq.size
  end
end
