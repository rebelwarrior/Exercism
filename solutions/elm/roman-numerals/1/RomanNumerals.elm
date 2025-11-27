module RomanNumerals exposing (toRoman)

import Array
import String


toRoman : Int -> String
toRoman num =
  num
  |> toString
  |> String.split ""
  |> List.map (\x -> Result.withDefault 0 (String.toInt x))
  |> mapToRomans


mapToRomans : List Int -> String
mapToRomans numsList =
  case numsList of
    [] -> ""
    h :: t ->
      let
        i = List.length t
        r = romanNums h i
      in
        r ++ mapToRomans t

romanNums : Int -> Int -> String
romanNums digit index =
  let
    p1 = Array.fromList ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"]
    p2 = Array.fromList ["", "X", "XX", "XXX", "XL", "L", "LX", "LXX", "LXXX", "XC"]
    p3 = Array.fromList ["", "C", "CC", "CCC", "CD", "D", "DC", "DCC", "DCCC", "CM"]
    p4 = Array.fromList ["", "M", "MM", "MMM"]
    placement = Array.fromList [p1, p2, p3, p4]
  in
    placement
    |> Array.get index
    |> Maybe.withDefault Array.empty
    |> Array.get digit
    |> Maybe.withDefault ""