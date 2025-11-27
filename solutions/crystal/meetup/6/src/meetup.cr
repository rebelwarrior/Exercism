module Meetup
  extend self

  class MeetupDate
    getter year, month, day, last_day_of_month, leap

    def initialize(@year : Int32, @month : Int32, @day : Int32)
      @leap = false # So Crystal can figure out Type of leap
      @leap = year % 4 == 0 && year % 100 != 0 || year % 400 == 0
      @last_day_of_month = Int32.new(calculate_last_day_of_month)
      raise("Not a valid Date") if day > last_day_of_month
      self
    end

    def day_of_week(year = self.year, month = self.month, day = self.day)
      # Zeller_rule (from wikipedia)
      case month
      when 1, 2
        month = month + 12
        year = year - 1
      end
      dy = year.modulo(100)
      mc = year / 100
      f = day + ((13 * (month + 1))/5) + dy + (dy/4) + (mc/4) - (2 * mc)
      w = f.modulo(7)
    end

    def to_s : String
      sprintf("%d-%02d-%02d", @year, @month, @day)
    end

    private def calculate_last_day_of_month
      case @month
      when 2
        @leap ? 29 : 28
      when 1, 3, 5, 7, 8, 10, 12
        31
      when 4, 6, 9, 11
        30
      else
        0 # Invalid date
      end
    end
  end

  DaysOfWeek =
    {"Saturday" => 0, "Sunday" => 1, "Monday" => 2, "Tuesday" => 3,
     "Wednesday" => 4, "Thursday" => 5, "Friday" => 6,
    }

  def meetup(year : Int, month : Int, descriptor : String, desired_day_of_week : String) : String
    desired_dow = DaysOfWeek[desired_day_of_week]
    mult = {"second" => 1, "third" => 2, "fourth" => 3, "fifth" => 4}.fetch(descriptor, 0)
    count_from_day = {"teenth" => 13}.fetch(descriptor, 1)
    count_from_date = MeetupDate.new(year, month, count_from_day)
    case descriptor
    when "last"
      day = retrospective_day(count_from_date, desired_dow)
    else
      day = prospective_day(count_from_date, desired_dow, mult)
    end
    date = MeetupDate.new(year, month, day) # T his automatically validates output.
    date.to_s
  end

  def prospective_day(date : MeetupDate, desired_dow, multiplier) : Int
    ref_dow = date.day_of_week
    diff = if ref_dow == desired_dow
             0
           elsif ref_dow < desired_dow
             desired_dow - ref_dow
           else
             (desired_dow + 7) - ref_dow
           end
    diff + date.day + (7 * multiplier)
  end

  def retrospective_day(date : MeetupDate, desired_dow) : Int
    last_day = date.last_day_of_month
    last_day_dow = date.day_of_week(day: last_day)
    if last_day_dow == desired_dow
      last_day
    elsif last_day_dow > desired_dow
      last_day - (last_day_dow - desired_dow)
    else
      last_day - ((last_day_dow + 7) - desired_dow)
    end
  end
end
