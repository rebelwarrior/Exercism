class Bob
  def self.hey(msg : String): String
    if msg.chomp == "" || /\A\s+\z/.match(msg)
      "Fine. Be that way!"
    elsif msg.upcase == msg && msg.downcase != msg
      "Whoa, chill out!"
    elsif msg.reverse.starts_with?('?')
      "Sure."
    else
      "Whatever."
    end
  end
end