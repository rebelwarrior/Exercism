class SpaceAge
  AGE_IN_PLANETS = {
    "mercury" => 0.2408467,
    "venus"   => 0.61519726,
    "earth"   => 1.0,
    "mars"    => 1.8808158,
    "jupiter" => 11.862615,
    "saturn"  => 29.447498,
    "neptune" => 164.79132,
    "uranus"  => 84.016846,
  }

  def self.age(planet : String, seconds : Int) : Float64
    earth_age = seconds / 31557600.0
    result = earth_age / AGE_IN_PLANETS[planet.downcase]
    result.round(2)
  end
end
