module ScrabbleScore
  extend self 

  def score(string : String) : Int
    string
      .split("")
      .map do |x|
        case x
        when /A|E|I|O|U|L|N|R|S|T/i
          1
        when /D|G/i
          2
        when /B|C|M|P/i
          3
        when /F|H|V|W|Y/i
          4
        when /K/i
          5
        when /J|X/i
          8
        when /Q|Z/i
          10
        else
          0
        end
      end
      .sum
  end
end