class Gigasecond
  def self.from(origin : Time): Time
    origin + Time::Span.new(0, 0, 10**9)
  end
end