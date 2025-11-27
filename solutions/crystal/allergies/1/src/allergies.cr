module Allergies
  extend self
  ALLERGIES = {
    "eggs"         => 1,
    "peanuts"      => 2,
    "shellfish"    => 4,
    "strawberries" => 8,
    "tomatoes"     => 16,
    "chocolate"    => 32,
    "pollen"       => 64,
    "cats"         => 128,
  }

  def allergic_to(string : String, num : Int) : Bool
    allergy = ALLERGIES.fetch string.downcase, 0
    allergy & num == allergy
  end

  def list(n : Int) : Array
    String
    return [] of String if n == 0
    ALLERGIES.map do |k, v|
      if v & n == v
        k
      else
        nil
      end
    end
      .compact
  end
end
