class RunLengthEncoding
  def self.encode(string : String) : String 
    rl = 0
    enc = Array(String).new
    word = Array.new 0, Array(String).new()
    
    string.split("").each do |x| 
      if rl == 0 
        enc.push(x)
        rl += 1 
      elsif enc.last == x 
        rl += 1 
      else 
        word.push([rl.to_s, enc.last]) 
        enc.push(x)
        rl = 1 
      end 
    end
    word.push([rl.to_s, enc.last])
    result = word.map do |pair| 
      if pair[0] == "1" 
        pair[1]
      else 
        "#{pair[0]}#{pair[1]}"
      end
    end
    result.join
  end
  def self.decode(string : String) : String
    output = [] of String  
    instructions = string
        .split(/([0-9]+)|([A-Z])/i)
        .reject {|s| s == ""} # remove empty
    until instructions.size <= 0  
      instruction = instructions.shift
      if instruction.match(/\A([0-9]+)\z/)
        next_letter = instructions.shift
        output.push (next_letter * instruction.to_i)
      else 
        output.push instruction 
      end
    end
    output.join 
  end
end