class Series
  getter nums : Array(Int64)

  def initialize(string : String)
    if string.empty?
      @nums = [] of Int64
    else
      @nums = string.split("").map { |s| s.to_i64 }
    end
  end

  def largest_product(digits : Int) : Int64
    return 1 if digits.zero?
    raise(ArgumentError.new) if @nums.size < digits

    @nums
      .each_cons(digits)
      .map { |a| a.reduce { |acc, i| acc * i } }
      .max
  end
end
