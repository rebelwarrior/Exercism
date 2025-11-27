module Anagram (..) where

import String
import List

detect : String -> List String -> List String
detect word list =
  list
  |> select anagramMatch word

select : (String -> String -> Bool) -> String -> List String -> List String
select fn arg list =
  case list of
    [] -> []
    h :: t ->
      if fn arg h then
        h :: select fn arg t
      else
        select fn arg t

sortedWord word =
  word
  |> String.toLower
  |> String.split ""
  |> List.sort
  |> List.foldr (++) ""

anagramMatch : String -> String -> Bool
anagramMatch word1 word2 =
  (sortedWord word1) == (sortedWord word2) && (String.toLower word1) /= (String.toLower word2)