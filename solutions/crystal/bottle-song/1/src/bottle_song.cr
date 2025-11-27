module BottleSong
  NumToText = 
  ["No", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten"]

  def self.recite(start_bottles : Int32, take_down : Int32) : Array(String)
    result = [] of Array(String)
    take_down.times do |verse| 
      result.push verse(start_bottles - verse) 
      result.push [""]
    end
    result.pop
    result.flatten
  end

  def self.verse(n) : Array(String)
    [
    "#{NumToText[n]} green bottle#{"s" if n > 1} hanging on the wall,",
    "#{NumToText[n]} green bottle#{"s" if n > 1} hanging on the wall,",
    "And if one green bottle should accidentally fall,",
    "There'll be #{NumToText[n-1].downcase} green bottle#{"s" unless n == 2} hanging on the wall."
    ]
  end
end
