module Luhn exposing (valid)

-- valid : String -> Bool

import Char exposing (isDigit)


valid input =
    let
        doubleNumLess9 : Int -> Int -> Int
        doubleNumLess9 i x =
            if i % 2 /= 0 then
                if (x * 2) > 9 then
                    x * 2 - 9
                else
                    x * 2
            else
                x

        convertToLuhn : Int -> String -> Int
        convertToLuhn i s =
            String.toInt s
                |> Result.withDefault 0
                |> doubleNumLess9 i

        calculateLuhn : String -> Bool
        calculateLuhn input =
            input
                |> String.filter Char.isDigit
                |> String.reverse
                |> String.split ""
                |> List.indexedMap convertToLuhn
                |> List.sum
                |> (\x -> x % 10 == 0)

        isDigitsAndSpaces : String -> Bool
        isDigitsAndSpaces string =
            string
                |> String.filter (\x -> x /= ' ')
                |> String.all Char.isDigit
    in
    if isDigitsAndSpaces input then
        calculateLuhn input
    else
        False
