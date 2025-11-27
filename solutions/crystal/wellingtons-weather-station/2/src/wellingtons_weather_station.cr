class Temperature
  def to_kelvin(celsius)
    celsius + 273.15
  end

  def round(celsius)
    celsius.round(1)
  end

  def to_fahrenheit(celsius)
    f = celsius * 1.8 + 32
    f.trunc
  end

  def number_missing_sensors(number_of_sensors)
    #return 0 if number_of_sensors % 4 == 0
    (4 - number_of_sensors % 4) % 4
  end
end
