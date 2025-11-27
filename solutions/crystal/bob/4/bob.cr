class Bob
  def self.hey(msg : String): String
    if msg.empty? || msg.strip.empty?
      "Fine. Be that way!"
    elsif msg.upcase == msg && msg.downcase != msg
      "Whoa, chill out!"
    elsif msg.ends_with?('?')
      "Sure."
    else
      "Whatever."
    end
  end
end