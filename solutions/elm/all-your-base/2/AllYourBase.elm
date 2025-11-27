module AllYourBase exposing (rebase)


rebase : Int -> List Int -> Int -> Maybe (List Int)
rebase inBase digits outBase =
    let
        isZero : Int -> Bool
        isZero i =
            i == 0

        isNegative : Int -> Bool
        isNegative i =
            i < 0

        isBiggerThanBase : Int -> Int -> Bool
        isBiggerThanBase base i =
            i >= base

        isOneOrLess : Int -> Bool
        isOneOrLess i =
            i <= 1

        shouldReturnNothing : Bool
        shouldReturnNothing =
            isOneOrLess inBase
                || isOneOrLess outBase
                || List.all isZero digits
                || List.any isNegative digits
                || List.any (isBiggerThanBase inBase) digits
    in
    if shouldReturnNothing then
        Nothing

    else
        rebaseToBase10 inBase digits
            |> outbaseFromBase10 outBase []
            |> (\l -> Just l)


rebaseToBase10 : Int -> List Int -> Int
rebaseToBase10 inBase digits =
    -- This will accept incorrect input digit >= inBase 
    List.reverse digits
        |> List.indexedMap (\i x -> x * (inBase ^ i))
        |> List.sum


outbaseFromBase10 : Int -> List Int -> Int -> List Int
outbaseFromBase10 outBase remainders number =
    -- divide n by outBase until result is zero
    -- each time collect remainder
    -- note: // returns 0 if divided by 0
    if number <= 0 then
        remainders

    else
        let
            newNumber =
                number // outBase

            newRemainders =
                (remainderBy outBase number) :: remainders
        in
        outbaseFromBase10 outBase newRemainders newNumber
