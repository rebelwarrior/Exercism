module Triangle (..) where

import List exposing (head, reverse, sort, take, sum)

triangleKind : number -> number -> number -> Result String String
triangleKind x y z =
  let
    summed = [x,y,z]
      |> List.sort
      |> List.take 2
      |> List.sum
    largest = [x,y,z]
      |> List.sort
      |> List.reverse
      |> headZero
  in
    if x <= 0 || y <= 0 || z <= 0 then
      (Err "Invalid lengths")
    else if largest >= summed then
      (Err "Violates inequality")
    else if x == y && x == z then
      (Ok "equilateral")
    else if (x == y) || (x == z) || (y == z) then
      (Ok "isosceles")
    else
      (Ok "scalene")

headZero : List number -> number
headZero list =
  case (List.head list) of
    Just h -> h
    Nothing -> 0