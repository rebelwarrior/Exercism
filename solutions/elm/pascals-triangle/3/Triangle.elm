module Triangle exposing (rows)

import Array


rows : Int -> List (List Int)
rows n =
    buildTriangle n
        |> List.reverse


buildTriangle : Int -> List (List Int)
buildTriangle n =
    if n <= 0 then
        []

    else
        buildTriangleR 1 n [] (Array.fromList [ 1 ])


buildTriangleR : Int -> Int -> List (List Int) -> Array.Array Int -> List (List Int)
buildTriangleR i n list previousRow =
    if i == n then
        Array.toList previousRow :: list

    else
        buildTriangleR (i + 1) n (Array.toList previousRow :: list) (buildNextRow previousRow)


buildNextRow : Array.Array Int -> Array.Array Int
buildNextRow previousRow =
    buildNextRowR 0 (Array.fromList []) previousRow


buildNextRowR : Int -> Array.Array Int -> Array.Array Int -> Array.Array Int
buildNextRowR i resultRow row =
    let
        getInt : Int -> Array.Array Int -> Int
        getInt int array =
            Maybe.withDefault 0 (Array.get int array)
    in
    if i == Array.length row + 1 then
        resultRow

    else
        resultRow
            |> Array.push (getInt (i - 1) row + getInt i row)
            |> (\r -> buildNextRowR (i + 1) r row)
