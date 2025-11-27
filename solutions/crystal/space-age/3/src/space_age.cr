class Space
  class Age
    AGE_IN_PLANETS = {
      "age_on_mercury" => 0.2408467,
      "age_on_venus"   => 0.61519726,
      "age_on_earth"   => 1.0,
      "age_on_mars"    => 1.8808158,
      "age_on_jupiter" => 11.862615,
      "age_on_saturn"  => 29.447498,
      "age_on_neptune" => 164.79132,
      "age_on_uranus"  => 84.016846,
    }

    def self.from_seconds(seconds : Int) : Space::Age
      self.new(seconds / 31557600.0)
    end

    def initialize(@earth_age : Float64) : Age
      self
    end

    macro define_planet_methods(planet_names)
      {% for planet in planet_names %}
        def {{(planet.id)}}
          result = @earth_age / AGE_IN_PLANETS[{{planet.stringify}}]
          result.round(2)
        end
      {% end %}
    end

    define_planet_methods([
      age_on_uranus,
      age_on_neptune,
      age_on_saturn,
      age_on_jupiter,
      age_on_mars,
      age_on_earth, 
      age_on_venus,
      age_on_mercury])
  end 
end