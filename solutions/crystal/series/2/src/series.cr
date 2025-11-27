module Series
  extend self

  def slices(string_of_nums, limit)
    raise ArgumentError.new if limit < 1
    raise ArgumentError.new if string_of_nums.size < limit
    arr_of_strs = string_of_nums.split("")
    arr_of_strs.each_cons(limit).map { |x| x.join("") }.to_a
  end
end
