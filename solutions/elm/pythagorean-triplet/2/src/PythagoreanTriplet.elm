module PythagoreanTriplet exposing (triplets)


type alias Triplet =
    ( Int, Int, Int )


triplets : Int -> List Triplet
triplets sum =
    List.range 1 (sum // 2)
        |> List.filterMap (filterTriangle sum)



-- b = ((b + c)² - a²) / (2(b + c))


filterTriangle : Int -> Int -> Maybe Triplet
filterTriangle sum a =
    let
        bPlusC =
            sum - a

        b =
            (bPlusC ^ 2 - a ^ 2) // (2 * bPlusC)

        c =
            floor (sqrt (toFloat (a ^ 2 + b ^ 2)))
    in
    if a < b && a + b + c == sum then
        Just ( a, b, c )

    else
        Nothing
