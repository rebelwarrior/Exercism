module Series
  extend self

  def slices(string_of_nums, limit)
    raise ArgumentError.new if limit < 1
    raise ArgumentError.new if string_of_nums.size < limit
    arr_of_strs = string_of_nums.split("")
    output = [] of String
    last = limit - 1
    until arr_of_strs.size < limit
      output.push arr_of_strs[0..last].join("") # take in Ruby
      arr_of_strs.shift(1)
    end
    output
  end
end
