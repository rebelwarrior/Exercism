module CollatzConjecture exposing (collatz)

collatz : Int -> Result String Int
collatz start =
    if start > 0 then
        Ok (collatzRecursive 0 start)
    else
        Err "Only positive numbers are allowed"


compute : Int -> Int
compute n =
    if isOdd n then
        3 * n + 1
    else
        n // 2


isOdd : Int -> Bool
isOdd n =
    n % 2 /= 0


collatzRecursive : Int -> Int -> Int
collatzRecursive count n =
    case n of
        1 ->
            count

        _ ->
            collatzRecursive (count + 1) (compute n)
