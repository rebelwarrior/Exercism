class Triangle
  def initialize(dimensions : Array)
    # This weird assignment is for Type Inferance.
    @x = 0
    @y = 0
    @z = 0
    @x = @x + dimensions[0]
    @y = @y + dimensions[1]
    @z = @z + dimensions[2]
  end

  def valid?
    largest = [@x, @y, @z].sort[2]
    sum = [@x, @y, @z].sort[0..1].sum
    smallest = [@x, @y, @z].sort[0]
    return false unless smallest > 0
    return false unless largest < sum
    true
  end

  def equilateral? : Bool
    return false unless self.valid?
    @x == @y && @y == @z
  end

  def isosceles? : Bool
    return false unless self.valid?
    @x == @y || @y == @z || @x == @z
  end

  def scalene? : Bool
    if self.isosceles? || self.equilateral?
      false
    elsif self.valid?
      true
    else
      false
    end
  end
end
