module Triangle exposing (..)


type Triangle 
  = Equilateral
  | Isosceles
  | Scalene 

triangleKind : number -> number -> number -> Result String Triangle
triangleKind x y z =
  let
    summed2SmallestSides = [x,y,z]
      |> List.sort
      |> List.take 2
      |> List.sum
    largest = [x,y,z]
      |> List.sort
      |> List.reverse
      |> List.head
      |> Maybe.withDefault 0
    isAnyLessThanZero = [x,y,z]
      |> List.any (\n -> n <= 0)

  in
    if isAnyLessThanZero then
      (Err "Invalid lengths")
    else if largest >= summed2SmallestSides then
      (Err "Violates inequality")
    else if (x == y) && (x == z) then
      (Ok Equilateral)
    else if (x == y) || (x == z) || (y == z) then
      (Ok Isosceles)
    else
      (Ok Scalene)