class Triangle
  getter x : Int32
  getter y : Int32
  getter z : Int32
  getter valid : Bool

  def initialize(dimensions : Array(Int32)) : Nil
    @x, @y, @z = dimensions[0..2]
    @valid = check_validity(dimensions)
  end

  # Checks if the Triagle dimensions make a valid triangle.
  private def check_validity(dimensions : Array(Int32)) : Bool
    sorted_dimensions = dimensions[0..2].sort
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
