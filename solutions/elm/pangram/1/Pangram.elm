module Pangram where

import Regex exposing (regex, contains, caseInsensitive)
import List exposing (map, member)
import String exposing (split)

isPangram : String -> Bool
isPangram sentence =
  let
    result =
      List.map (containsLetter3(sentence)) (
      String.split "" "abcdefghijklmnopqrstuvwxyz"
      )
  in
    if List.member False result then
      False
    else
      True

containsLetter3 : String -> String -> Bool
containsLetter3 sentence letter =
  Regex.contains (Regex.caseInsensitive (Regex.regex letter)) sentence
  -- Notice this flips the order of the arguments leaving letter for
  -- last so it will work with map (which inserts the letter last)

-- containsLetter : String -> String -> Bool -> Bool
-- containsLetter sentence letter value =
--   if value then
--     Regex.contains (Regex.regex letter) sentence
--   else
--     value
-- trying to be too clever for my own good here

-- line11: List.map (containsLetter2(String.split "" sentence)) (
-- containsLetter2 : List String -> String -> Bool
-- containsLetter2 lst letter =
--   List.member letter lst
-- This one is not case insensitive...