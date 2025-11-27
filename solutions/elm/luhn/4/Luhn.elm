module Luhn exposing (valid)

import Char exposing (isDigit)


valid : String -> Bool
valid input =
    let
        doubleNumLess9ifOdd : Int -> Int -> Int
        doubleNumLess9ifOdd i x =
            if i % 2 /= 0 then
                if (x * 2) > 9 then
                    x * 2 - 9
                else
                    x * 2
            else
                x


        isLuhn : List Int -> Bool
        isLuhn listInt =
            if List.length listInt == 1 then
                False
            else
                listInt
                    |> List.sum
                    |> (\x -> x % 10 == 0)

        isDigitsAndSpaces : String -> Bool
        isDigitsAndSpaces string =
            string
                |> String.filter (\x -> x /= ' ')
                |> String.all Char.isDigit
    in
    if not (isDigitsAndSpaces input) then
        False 
    else 
        input
            |> String.filter Char.isDigit
            |> String.reverse
            |> String.split ""
            |> List.map (\x -> Result.withDefault 0 (String.toInt x))
            |> List.indexedMap doubleNumLess9ifOdd
            |> isLuhn 

