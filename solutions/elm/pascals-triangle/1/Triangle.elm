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
        buildTriangleR 0 (n - 1) [] (Array.fromList [ 1 ])


buildTriangleR : Int -> Int -> List (List Int) -> Array.Array Int -> List (List Int)
buildTriangleR i n l r =
    if i == n then
        (Array.toList r) :: l 
    else
        buildTriangleR (i + 1) n (Array.toList r :: l) (buildNextRow r)


buildNextRow : Array.Array Int -> Array.Array Int
buildNextRow previousRow =
    buildNextRowR 0 (Array.fromList []) previousRow


buildNextRowR : Int -> Array.Array Int -> Array.Array Int -> Array.Array Int
buildNextRowR i result row =
    let
        getInt : Int -> Array.Array Int -> Int
        getInt i array =
            Maybe.withDefault 0 (Array.get i array)
    in
    if i == Array.length row + 1 then
        result
    else
        result
            |> Array.push (getInt (i - 1) row + getInt i row)
            |> (\r -> buildNextRowR (i + 1) r row)
