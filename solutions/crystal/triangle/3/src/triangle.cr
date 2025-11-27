class Triangle
  property x : Int32
  property y : Int32
  property z : Int32

  def initialize(dimensions : Array)
    @x, @y, @z = dimensions[0..2]
    sorted_dimensions = dimensions[0..2].sort
    largest = sorted_dimensions[2]
    smallest = sorted_dimensions[0]
    sum_of_smallest_sides = sorted_dimensions[0..1].sum
    @valid = if smallest <= 0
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
    return false unless @valid
    @x == @y && @y == @z
  end

  # Returns true if any two sides are the same
  # and the triangle is valid.
  def isosceles? : Bool
    return false unless @valid
    @x == @y || @y == @z || @x == @z
  end

  # Returns true for a valid triangle that is not
  # equilateral or isosceles.
  def scalene? : Bool
    return false unless @valid
    if self.isosceles? || self.equilateral?
      false
    else
      true
    end
  end
end
