module LargestSeriesProduct exposing (largestProduct)
-- module LargestSeriesProduct exposing (..)

import String
import Char

-- divide string into list
-- create a list of list where each inner list is the size of the grouping
-- map over the list doing the product.
-- reduce the list w/ a comparison for largest

largestProduct : Int -> String -> Maybe.Maybe Int
largestProduct sections stringNum =
  -- Filters edge cases
  if String.length stringNum < sections || sections < 0 then
    Nothing
  else if String.length stringNum == 0 || sections == 0 then
    Just 1
  else if String.all Char.isDigit stringNum then
    largestProduct' sections stringNum
  else
    Nothing


largestProduct' : Int -> String -> Maybe.Maybe Int
largestProduct' sections stringNum =
  stringNum
  |> String.split ""
  |> List.map stringToDigit
  |> splitInSections [] sections
  |> List.map List.product
  |> List.maximum


stringToDigit : String -> Int
stringToDigit numString =
  Result.withDefault 0 (String.toInt numString)


splitInSections : List (List a) -> Int -> List a -> List (List a)
splitInSections result sections list =
  case list of
    [] -> result
    h :: t ->
      if (List.length t) >= sections then
        splitInSections ((segment [] sections list ):: result) sections t
      else
        ((segment [] sections list ):: result)

        
segment result num list =
  if num <= 0 then
    result
  else
    case list of
      [] -> result
      h :: t ->
        segment (h :: result) (num - 1) t