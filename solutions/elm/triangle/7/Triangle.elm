module Triangle exposing (Triangle(..), triangleKind)


type Triangle
    = Equilateral
    | Isosceles
    | Scalene


triangleKind : number -> number -> number -> Result String Triangle
triangleKind x y z =
    let
        sortedSides =
            [ x, y, z ]
                |> List.sort

        isLargestBiggerThanSumofSides =
            case sortedSides of
                [ smallest, nextSmallest, largest ] ->
                    largest >= smallest + nextSmallest

                _ ->
                    True

        isAnyLessThanZero =
            [ x, y, z ]
                |> List.any (\n -> n <= 0)
    in
    if isAnyLessThanZero then
        Err "Invalid lengths"

    else if isLargestBiggerThanSumofSides then
        Err "Violates inequality"

    else if (x == y) && (x == z) then
        Ok Equilateral

    else if (x == y) || (x == z) || (y == z) then
        Ok Isosceles

    else
        Ok Scalene
