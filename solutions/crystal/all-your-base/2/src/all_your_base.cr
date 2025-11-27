module AllYourBase
  extend self

  def rebase(input_base, num_arr, output_base)
    raise ArgumentError.new if input_base < 2 || output_base < 2
    raise ArgumentError.new if num_arr.any? { |n| n < 0 || n >= input_base }
    base10 = rebase_to_base10(input_base, num_arr)
    return [0] if base10 == 0
    base10_to_new_base(output_base, [] of Int32, base10)
  end

  private def rebase_to_base10(input_base, num_arr)
    num_arr
      .reverse
      .map_with_index { |x, i| x * input_base ** i }
      .sum
  end

  private def base10_to_new_base(new_base, remainders, number)
    while number > 0
      remainders = remainders.unshift(number.remainder(new_base))
      number = number / new_base
    end
    remainders
  end
end
