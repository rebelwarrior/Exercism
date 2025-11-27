module Hamming (..) where

import String


distance : String -> String -> Maybe Int
distance strand1 strand2 =
  if String.isEmpty strand1 && String.isEmpty strand2 then
    Just 0
  else if String.length strand1 /= String.length strand2 then
    Nothing
  else if strand1 == strand2 then
    Just 0
  else
    let
      strnd1 = String.split "" strand1
      strnd2 = String.split "" strand2
    in
      List.map2 (\n1 n2 -> if n1 /= n2 then 1 else 0 ) strnd1 strnd2
      |> List.sum
      |> Just