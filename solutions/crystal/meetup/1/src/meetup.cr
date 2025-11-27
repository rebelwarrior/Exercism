# Please implement your solution to meetup in this file
module Meetup
  extend self
  DaysOfWeek =
    {"Saturday"  => 0,
     "Sunday"    => 1,
     "Monday"    => 2,
     "Tuesday"   => 3,
     "Wednesday" => 4,
     "Thursday"  => 5,
     "Friday"    => 6,
    }

  def leap?(year : Int) : Bool
    year % 4 == 0 && year % 100 != 0 || year % 400 == 0
  end

  def find_last_day_of_month(month : Int, year : Int) : Int
    case month
    when 2
      leap?(year) ? 29 : 28
    when 1, 3, 5, 7, 8, 10, 12
      31
    when 4, 6, 9, 11
      30
    else
      raise("Not a valid Month")
    end
  end

  def find_day_of_week(year, month, day)
    # Zeller_rule (from wikipedia)
    case month
    when 1, 2
      month = month + 12
      year = year - 1
    end
    y = year.modulo(100)
    c = year / 100
    f = day + ((13 * (month + 1))/5) + y + (y/4) + (c/4) - (2 * c)
    w = f.modulo(7)
  end

  def format_string(year : Int, month : Int, day : Int) : String
    sprintf("%d-%02d-%02d", year, month, day)
  end

  def diff(ref_dow, desired_dow)
    if ref_dow == desired_dow
      0
    elsif ref_dow < desired_dow
      desired_dow - ref_dow
    else # desired_dow < ref_dow
      (desired_dow + 7) - ref_dow
    end
  end

  def prospective_day(year, month, ref_day, desired_dow, multiplier)
    ref_day_of_month_dow = find_day_of_week(year, month, ref_day)
    diff(ref_day_of_month_dow, desired_dow) + ref_day + (7 * multiplier)
  end

  def retrospective_day(year, month, last_day, desired_dow)
    last_day_dow = find_day_of_week(year, month, last_day)
    if last_day_dow == desired_dow
      last_day
    elsif last_day_dow > desired_dow
      last_day - (last_day_dow - desired_dow)
    else
      last_day - ((last_day_dow + 7) - desired_dow)
    end
  end

  def meetup(year : Int, month : Int, descriptor : String, desired_day_of_week : String) : String
    desired_dow = DaysOfWeek[desired_day_of_week]
    last_day_of_month = find_last_day_of_month(month, year)
    day = 0

    case descriptor
    when "first"
      day = prospective_day(year, month, 1, desired_dow, 0)
    when "second"
      day = prospective_day(year, month, 1, desired_dow, 1)
    when "third"
      day = prospective_day(year, month, 1, desired_dow, 2)
    when "fourth"
      day = prospective_day(year, month, 1, desired_dow, 3)
    when "fifth"
      day = prospective_day(year, month, 1, desired_dow, 4)
      if day > last_day_of_month
        raise ("Invalid Date")
      end
    when "teenth"
      day = prospective_day(year, month, 13, desired_dow, 0)
    when "last"
      day = retrospective_day(year, month, last_day_of_month, desired_dow)
    else
      raise("Not Implemented Yet")
    end
    format_string(year, month, day)
  end
end
