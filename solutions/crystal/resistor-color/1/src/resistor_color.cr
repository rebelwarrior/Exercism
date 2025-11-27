class ResistorColor
  def self.colors : Array(String)
    ["black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]
  end

  def self.color_code(color : String) : Int 
    result = -1
    self.colors.each_with_index do | c, i | 
      result = i if color == c 
    end
    result
  end
end
