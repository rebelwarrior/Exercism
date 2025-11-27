class Triangle
  @x : (Int32 | Float64)
  @y : (Int32 | Float64)
  @z : (Int32 | Float64)
  getter valid : Bool

  def initialize(dimensions : Tuple(Int32, Int32, Int32)) : Nil
    @x, @y, @z = dimensions.to_a[0..2]
    @valid = check_validity(dimensions)
    raise(ArgumentError.new) unless @valid
  end

  def initialize(dimensions : Tuple(Float64, Float64, Float64)) : Nil
    @x, @y, @z = dimensions.to_a[0..2]
    @valid = check_validity(dimensions)
    raise(ArgumentError.new) unless @valid
  end

  # Checks if the Triagle dimensions make a valid triangle.
  private def check_validity(dimensions) : Bool
    sorted_dimensions = dimensions.to_a[0..2].sort
    largest = sorted_dimensions[2]
    smallest = sorted_dimensions[0]
    sum_of_smallest_sides = sorted_dimensions[0..1].sum
    if smallest <= 0
      false
    elsif largest > sum_of_smallest_sides
      false
    else
      true
    end
  end

  # Returns true if all sides are equal
  # and the triangle is valid.
  def equilateral? : Bool
    return false unless self.valid
    @x == @y && @y == @z
  end

  # Returns true if any two sides are the same
  # and the triangle is valid.
  def isosceles? : Bool
    return false unless self.valid
    @x == @y || @y == @z || @x == @z
  end

  # Returns true for a valid triangle that is not
  # equilateral or isosceles.
  def scalene? : Bool
    return false unless self.valid
    if self.isosceles? || self.equilateral?
      false
    else
      true
    end
  end
end
