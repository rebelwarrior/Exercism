class Clock
  property hour : Int32 
  property minute : Int32
  def initialize(@hour : Int32 = 0 , @minute : Int32 = 0) :   Clock
    self
  end
  def to_s
    sprintf("%02i", hour) + ":" + sprintf("%02i", minute)
  end
end
