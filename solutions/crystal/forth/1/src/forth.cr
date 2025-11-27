# This is my first iteration, defining commands doesn't work.


class Forth

  def self.evaluate(string : String) : Array(Int32)
    instructions = string.split(" ").map {|x| Forth.tokenize(x)}.compact 
    Forth.process(instructions).flatten 
  end

  def self.tokenize(string : String) : String | Int32 | Symbol 
    case string
    when /[0-9]/
      string.to_i
    when /\+/ 
      :+ 
    when /-/
      :-
    when /\*/
      :*
    when /\//
      :/
    when /drop/i
      :drop
    when /swap/i
      :swap
    when /dup/i
      :dup
    when /over/i
      :over
    when /:/ 
      :define 
    when /;/
      :end_def
    else
      string 
    end
  end

  def self.process(arr : Array(Symbol | Int | String), result = [] of Int32 ) : Array(Int32)
    # result = [] of Int32 
     
    custom_commands = Hash(String, Array(Symbol | String | Int32)).new
    buffer = [] of Symbol | String | Int32
    store_custom_command = false 
    arr.each do |x|
      # puts "Processing element #{x.inspect}"
      if store_custom_command
        if x == :end_def
          store_custom_command = false
          raise(ArgumentError.new) if buffer[0].class == Int32
          custom_commands[buffer[0].to_s.downcase] = buffer[1..-1]
          # puts "Custom Command #{custom_commands.inspect}"
        else
          # puts "Buffer push #{x.inspect}"
          buffer.push(x)
        end
         
          
      elsif x.class == Int32
        result.push(x.to_i)
      elsif custom_commands[x.to_s.downcase]? #custom_commands.keys.includes?(x.to_s) 
        # puts "Custom Command content #{custom_commands[x].inspect}"
        process(custom_commands[x], result)
      else
        case x 
        when :define 
          store_custom_command = true
          buffer.clear()
        when :+
          a = result.pop
          b = result.pop 
          result.push(b + a) 
        when :-
          a = result.pop
          b = result.pop 
          result.push(b - a) 
        when :*
          a = result.pop
          b = result.pop 
          result.push(b * a) 
        when :/
          a = result.pop
          b = result.pop 
          result.push(b / a) 
        when :dup
          result.push(result[-1])
        when :drop
          result.pop 
        when :swap 
          a = result.pop
          b = result.pop 
          result.push(a)
          result.push(b)
        when :over 
          result.push(result[-2]) 
        else
          raise(ArgumentError.new) 
        end

      end
    end
    result 
  end
end