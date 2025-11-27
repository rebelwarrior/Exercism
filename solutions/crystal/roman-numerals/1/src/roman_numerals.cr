struct Int
    def to_roman : String 
      p1 = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"]
      p2 = ["", "X", "XX", "XXX", "XL", "L", "LX", "LXX", "LXXX", "XC"]
      p3 = ["", "C", "CC", "CCC", "CD", "D", "DC", "DCC", "DCCC", "CM"]
      p4 = ["", "M", "MM", "MMM"]
      placement = [p1, p2, p3, p4]
      self
        .to_s
        .split("")
        .reverse[0..3]
        .map_with_index do |digit, index|
          placement[index][digit.to_i]
        end
        .reverse
        .join
    end
  end
