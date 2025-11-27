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
      strand1List = String.split "" strand1
      strand2List = String.split "" strand2
    in
      Just (countDifferences strand1List strand2List 0)


countDifferences : List a -> List a -> Int -> Int 
countDifferences strand1List strand2List counter =
  let
   h1 = List.head strand1List
   h2 = List.head strand2List
   t1 = Maybe.withDefault [] (List.tail strand1List)
   t2 = Maybe.withDefault [] (List.tail strand2List)
  in
   if h1 == Nothing || h2 == Nothing then
     counter
   else if h1 /= h2 then
     countDifferences t1 t2 (counter + 1)
   else
    countDifferences t1 t2 (counter)