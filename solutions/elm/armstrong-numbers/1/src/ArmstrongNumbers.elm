module ArmstrongNumbers exposing (isArmstrongNumber)


isArmstrongNumber : Int -> Bool
isArmstrongNumber nb =
    let
        listOfString =
            nb
                |> String.fromInt
                |> String.split ""

        numOfDigits =
            List.length listOfString

        digits =
            listOfString
                |> List.map (\s -> Maybe.withDefault 0 (String.toInt s))
    in
    digits
        |> List.map (\n -> n ^ numOfDigits)
        |> List.sum
        |> (==) nb
