module LargestSeriesProduct exposing (largestProduct)

import String
import Char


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


splitInSections : List (List Int) -> Int -> List Int -> List (List Int)
splitInSections result sections list =
  case list of
    [] -> result
    h :: t ->
      if (List.length t) >= sections then
        splitInSections ((segment sections list ) :: result) sections t
      else
        ((segment sections list ) :: result)


segment : Int -> List a -> List a
segment num list =
  List.take num list