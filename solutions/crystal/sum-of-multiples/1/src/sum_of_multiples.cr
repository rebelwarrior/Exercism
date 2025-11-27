module SumOfMultiples
  extend self

  def sum(factors : Array(Int32), limit : Int32) : Int
    sum_arr = [] of Int32
    limit.times do |i|
      factors.each do |num|
        if num <= limit
          new_multiple = (i * num)
          sum_arr << new_multiple if new_multiple < limit
        end
      end
    end
    sum_arr.uniq.sum
  end
end
