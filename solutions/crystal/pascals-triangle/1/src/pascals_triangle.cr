# Please implement your solution to pascals-triangle in this file
class PascalsTriangle
  def self.rows(rows : Int)
    return [] of Int32 if rows <= 0
    previous_row = [] of Int32
    result = Array.new(rows, [] of Int32)
    result.map do |r|
      previous_row = next_row(previous_row)
    end
  end

  def self.next_row(previous_row : Array(Int32)) : Array(Int32)
    result = Array.new((previous_row.size + 1), 0)
    result[0] = 1
    result[-1] = 1
    result.map_with_index do |n, i|
      if n.zero?
        previous_row[i - 1] + previous_row[i]
      else
        n
      end
    end
  end
end
