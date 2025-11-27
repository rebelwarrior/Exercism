module Pangram where

import Regex exposing (regex, contains, caseInsensitive)
import String

isPangram : String -> Bool
isPangram sentence =
  String.split "" "abcdefghijklmnopqrstuvwxyz"
  |> List.map (containsLetter(sentence))
  |> List.member False
  |> not

containsLetter : String -> String -> Bool
containsLetter sentence letter =
  Regex.contains (caseInsensitive (regex letter)) sentence
  -- Notice this flips the order of the arguments leaving letter for
  -- last so it will work with map (which inserts the letter last)