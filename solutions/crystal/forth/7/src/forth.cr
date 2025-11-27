module Stack
  extend self

  def evaluate(string : String)
    stack = [] of StackInstructions
    string.gsub(";", "; ").split(" ").each do |token|
      stack.push(StackInstructions.new(token))
    end
    instruction = stack.pop?
    while instruction
      stack = instruction.execute(stack)
      instruction = stack.pop?
    end
  end
end

class CustomInstruction
  def initialize(name : String)
    raise("Invalid Custom Name") unless name.match(/[A-Z]*/i)
    @name = name
    @instructions = [] of StackInstructions
  end

  def add_instruction(instruction : String)
    @instructions.push(StackInstructions.new(instruction))
  end

  def evaluate(stack)
    @instructions.each do |instruction|
      instruction.execute(stack)
    end
    stack
  end
end

class StackInstructions
  getter instruction : String | Int32 | CustomInstruction

  def initialize(instruction)
    @instruction =
      case instruction
      when /[0-9]/
        instruction.to_i
      else
        instruction
      end
  end

  def create_custom_instruction(stack)
    name = stack.pop
    custom_instruction = CustomInstruction.new(name)
    instruction = stack.pop
    while instruction != ":"
      custom_instruction.add_instruction(instruction)
      instruction = stack.pop
    end
    stack.push custom_instruction
  end

  def math_manipulation(stack, symbol)
    a = result.pop
    b = result.pop
    result.push(b.public_send(symbol, a))
  end

  def execute(stack)
    result = stack
    case @instruction
    when CustomInstruction
      instruction.evaluate(result)
    when /add/i
      result = math_manipulation(result, :+)
    when /substract/i
      result = math_manipulation(result, :-)
    when /multiply/i
      result = math_manipulation(result, :*)
    when /divide/i
      result = math_manipulation(result, :/)
    when /dup/i
      result.push(result[-1])
    when /drop/i
      result.pop
    when /swap/i
      a = result.pop
      b = result.pop
      result.push(a)
      result.push(b)
    when /over/i
      result.push(result[-2])
    when /:/i
      result = create_custom_instruction(result)
    else
      raise(ArgumentError.new)
    end
    result
  end
end
