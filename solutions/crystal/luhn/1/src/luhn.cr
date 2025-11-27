
module Luhn
  extend self 
  def valid?(string : String) : Bool
    string = string.gsub(/\s/, "")
    return false if string == "0"
    return false if !string.match(/\A\d*\z/)
    
    checksum = 
      string
        .split("")
        .reverse 
        .map { |x| x.to_i32 }
        .map_with_index do |num, i|   
          if i.odd? 
            double = num * 2 
            if double > 9 
              double - 9
            else
              double 
            end
          else 
            num
          end 
        end
        .sum 
    
    checksum % 10 == 0
  end 
end