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

        convertToLuhnNum : Int -> String -> Int
        convertToLuhnNum i s =
            String.toInt s
                |> Result.withDefault 0
                |> doubleNumLess9ifOdd i

        calculateNumList : String -> List Int
        calculateNumList input =
            input
                |> String.filter Char.isDigit
                |> String.reverse
                |> String.split ""
                |> List.indexedMap convertToLuhnNum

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
                calculateNumList input
        in
        if List.length luhnList == 1 then
            False
        else
            isLuhn luhnList
    else
        False
