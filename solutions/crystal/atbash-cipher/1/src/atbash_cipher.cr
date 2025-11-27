class Atbash
  A = 'a'.ord
  Z = 'z'.ord

  def self.encode(string : String) : String
    string.downcase.chars
      .reject! { |c| !c.ascii_alphanumeric? }
      .map_with_index do |chr, i|
        if i % 5 == 0 && i != 0
          " " + encode_character(chr)
        else
          encode_character(chr)
        end
      end
      .join
  end

  private def self.encode_character(character : Char) : String
    if character.ascii_number?
      character.to_s
    elsif character.ascii_letter?
      new_codepoint = Z - character.ord + A
      new_codepoint.unsafe_chr.to_s
    else
      ""
    end
  end
end
