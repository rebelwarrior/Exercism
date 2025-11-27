module DifferenceOfSquares (..) where

-- import List exposing (sum, map)

squareOfSum : number -> number
squareOfSum num =
  if num <= 0 then
    0
  else
    squareOfTheSum [1..num]

sumOfSquares : number -> number
sumOfSquares num =
  if num <= 0 then
    0
  else
    sumOfTheSquares [1..num]

difference : number -> number
difference num =
  (squareOfSum num) - (sumOfSquares num)


sumOfTheSquares : List number -> number
sumOfTheSquares list =
  list
  |>  List.map (\i -> i * i)
  |>  List.sum

squareOfTheSum : List number -> number
squareOfTheSum list =
  list
  |>  List.sum
  |> (\i -> i * i)