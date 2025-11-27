module Darts
  extend self

  def score(x : Float, y : Float) : Int 
    distance_from_center = Math.sqrt(x**2 + y**2)
    case
    when distance_from_center > 10
      0
    when distance_from_center > 5
      1
    when distance_from_center > 1
      5
    else
      10
    end
  end
end
