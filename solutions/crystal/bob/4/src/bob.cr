module Bob
  def self.hey(msg : String) : String
    if msg.empty? || msg.strip.empty?
      "Fine. Be that way!"
    elsif msg.upcase == msg && msg.downcase != msg && msg.strip.ends_with?('?')
      "Calm down, I know what I'm doing!"
    elsif msg.upcase == msg && msg.downcase != msg 
      "Whoa, chill out!"
    elsif msg.strip.ends_with?('?')
      "Sure."
    else
      "Whatever."
    end
  end
end
