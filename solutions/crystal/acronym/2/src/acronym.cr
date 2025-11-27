class Acronym
  def self.abbreviate(string : String) : String 
    string
      .split(/\s|-|_/)
      # .reject {|w| w == ""}
      .map {|w|  w[0] }
      .join
      .upcase
  end
end

