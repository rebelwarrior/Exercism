module SecretHandshake
  extend self

  def commands(number) : Array(String)
    result = [] of String
    # use Digital Masking
    num = number.to_i
    if num & 1 == 1
      result.push("wink")
    end
    if num & 2 == 2
      result.push("double blink")
    end
    if num & 4 == 4
      result.push("close your eyes")
    end
    if num & 8 == 8
      result.push("jump")
    end
    if num & 16 == 16
      result.reverse!
    end
    result
  end
end

# 1 = wink
# 10 = double blink
# 100 = close your eyes
# 1000 = jump
# 10000 = Reverse
