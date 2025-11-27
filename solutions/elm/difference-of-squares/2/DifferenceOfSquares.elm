module DifferenceOfSquares (..) where


squareOfSum : number -> number
squareOfSum num =
  if num <= 0 then
    0
  else
    [1..num]
    |> List.sum
    |> (\n -> n ^ 2)


sumOfSquares : number -> number
sumOfSquares num =
  if num <= 0 then
    0
  else
    [1..num]
    |> List.map (\n -> n ^ 2)
    |> List.sum


difference : number -> number
difference num =
  (squareOfSum num) - (sumOfSquares num)