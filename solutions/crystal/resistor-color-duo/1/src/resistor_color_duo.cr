class ResistorColorDuo
  def self.colors : Hash(String, String)
    {"black" => "0", "brown" => "1", "red" => "2", "orange" => "3",
     "yellow" => "4", "green" => "5", "blue" => "6", "violet" => "7",
     "grey" => "8", "white" => "9"}
  end

  def self.value(colors_array : Array(String)) : Int
    colors_array.map do |color|
      self.colors.fetch(color.downcase, "")
    end.join("").to_i
  end
end
