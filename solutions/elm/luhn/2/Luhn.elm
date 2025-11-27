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

        calculateLuhn : String -> List Int
        calculateLuhn input =
            input
                |> String.filter Char.isDigit
                |> String.reverse
                |> String.split ""
                |> List.indexedMap convertToLuhn

        isLuhn : List Int -> Bool
        isLuhn input =
            input
                |> List.sum
                |> (\x -> x % 10 == 0)

        isDigitsAndSpaces : String -> Bool
        isDigitsAndSpaces string =
            string
                |> String.filter (\x -> x /= ' ')
                |> String.all Char.isDigit
    in
    if isDigitsAndSpaces input then
        let
            luhnList =
                calculateLuhn input
        in
        if List.length luhnList == 1 then
            if List.sum luhnList == 0 then
                False
            else
                isLuhn luhnList
        else
            isLuhn luhnList
    else
        False
