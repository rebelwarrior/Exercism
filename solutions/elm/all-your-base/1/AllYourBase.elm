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
        isBiggerThanBase inBase i =
            i >= inBase
    in
    if inBase <= 1 then
        Nothing
    else if outBase <= 1 then
        Nothing
    else if List.isEmpty digits then
        Nothing
    else if List.all isZero digits then
        Nothing
    else if List.any isNegative digits then
        Nothing
    else if List.any (isBiggerThanBase inBase) digits then
        Nothing
    else
        rebase10 inBase digits
            |> outbase10 outBase []
            |> (\l -> Just l)


rebase10 : Int -> List Int -> Int
rebase10 inBase digits =
    -- This will accept incorrect input digit >= inBase 
    List.reverse digits
        |> List.indexedMap (\i x -> x * (inBase ^ i))
        |> List.sum


outbase10 : Int -> List Int -> Int -> List Int
outbase10 outBase remainders number =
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
                rem number outBase :: remainders
        in
        outbase10 outBase newRemainders newNumber
