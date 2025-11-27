module IsbnVerifier
  extend self

  def valid?(number_string : String) : Bool
    num_arr = number_string.gsub("-", "")
      .split("")
      .reverse

    num_arr[0] = "10" if num_arr[0] == "X"

    return false unless num_arr.all?(/\d+/)
    return false unless num_arr.size == 10

    result = num_arr
      .map_with_index { |n, i| n.to_i16 * (i + 1) }
      .sum

    result % 11 == 0
  end
end
