module Gigasecond
  def self.from(start : Time) : Time
    start + Time::Span.new(hours: 0, minutes: 0, seconds: 10**9)
  end
end
