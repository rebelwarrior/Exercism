class Raindrops
  def self.convert(num : Int): String
    a = [""]
    if num % 3 == 0
      a << "Pling"
    end
    if num % 5 == 0
      a << "Plang"
    end
    if num % 7 == 0
      a << "Plong"
    end
    if a.size == 1
      num.to_s
    else
      a.join
    end
  end
end