#
module ForthInstructions
  extend self
  CUSTOM_INSTRUCTIONS_NAMES = {} of String => Array(String?) 

  # The Names Component
  def execute(instruction : String, data_stack, stack)
    case instruction
    when CUSTOM_INSTRUCTIONS_NAMES.keys.includes?(instruction)
      puts "custom"
      CUSTOM_INSTRUCTIONS_NAMES[instruction].each do |ins|
        execute(ins.not_nil!, data_stack, stack)
      end
    when /[0-9]/; f_num(instruction, data_stack)
    when /\+/i;   f_add(data_stack)
    when /-/i;    f_sub(data_stack)
    when /\*/i;   f_mult(data_stack)
    when /\//i;   f_div(data_stack)
    when /dup/i;  f_dup(data_stack)
    when /drop/i; f_drop(data_stack)
    when /swap/i; f_swap(data_stack)
    when /over/i; f_over(data_stack)
    when /:/i;    f_create(data_stack, stack)
    else
      raise(ArgumentError.new)
    end
    # puts data_stack.inspect
    data_stack
  end

  def f_num(instruction, data_stack)
    data_stack.push(instruction.to_i)
    data_stack
  end

  def f_add(data_stack)
    a = data_stack.pop.to_i
    b = data_stack.pop.to_i 
    data_stack.push(b + a)
    data_stack
  end

  def f_sub(data_stack)
    a = data_stack.pop.to_i
    b = data_stack.pop.to_i 
    data_stack.push(b - a)
    data_stack
  end

  def f_mult(data_stack)
    a = data_stack.pop.to_i
    b = data_stack.pop.to_i 
    data_stack.push(b * a)
    data_stack
  end

  def f_div(data_stack)
    a = data_stack.pop.to_i
    b = data_stack.pop.to_i 
    data_stack.push(b // a)
    data_stack
  end

  def f_dup(data_stack)
    data_stack.push(data_stack[-1])
    data_stack
  end

  def f_drop(data_stack)
    data_stack.pop
    data_stack
  end

  def f_swap(data_stack)
    a = data_stack.pop
    b = data_stack.pop
    data_stack.push(a)
    data_stack.push(b)
    data_stack
  end

  def f_over(data_stack)
    data_stack.push(data_stack[-2])
    data_stack
  end

  def f_create(data_stack, stack)
    # custom_instruction_names = {} of String => String?
    custom_instruction = [] of String 
    instruction = ""
    while instruction != ";"  
      custom_instruction.push instruction if instruction != ""
      instruction = stack.pop 
    end
    raise(ArgumentError.new) if custom_instruction[0].match(/[0-9]/)
    # custom_instruction_names[custom_instruction[0]] = custom_instruction[1]?
    CUSTOM_INSTRUCTIONS_NAMES[custom_instruction[0]] = [custom_instruction[1]?]
    data_stack
  end
end


module Forth 
  extend self 
  include ForthInstructions 

  def evaluate(words : String)
    data_stack = [] of Int32
    # words.gsub(";", "; ").split(" ").each do |instruction|
    #   data_stack = ForthInstructions.execute(instruction, data_stack)
    # end 
    stack = words.gsub(";", "; ").split(" ").reverse
    while !stack.empty?
      instruction = stack.pop?.to_s
      data_stack = ForthInstructions.execute(instruction, data_stack, stack)
    end
    data_stack
  end
end







