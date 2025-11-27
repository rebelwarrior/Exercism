module Triangle (..) where

import List exposing (head, reverse, sort, take, sum)
import Maybe

triangleKind : number -> number -> number -> Result String String
triangleKind x y z =
  let
    summed2 = [x,y,z]
      |> List.sort
      |> List.take 2
      |> List.sum
    largest = [x,y,z]
      |> List.sort
      |> List.reverse
      |> (\l -> Maybe.withDefault 0 (List.head l ))
  in
    if x <= 0 || y <= 0 || z <= 0 then
      (Err "Invalid lengths")
    else if largest >= summed2 then
      (Err "Violates inequality")
    else if x == y && x == z then
      (Ok "equilateral")
    else if (x == y) || (x == z) || (y == z) then
      (Ok "isosceles")
    else
      (Ok "scalene")