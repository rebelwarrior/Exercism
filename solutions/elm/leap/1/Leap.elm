module Leap (..) where

isLeapYear : Int -> Bool
isLeapYear year =
  if (year % 4 == 0) &&
    (not (year % 100 == 0) ||
         (year % 400 == 0)) then
      True
  else
    False