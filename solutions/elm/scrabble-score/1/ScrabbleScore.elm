module ScrabbleScore exposing (..)

import String
import Regex exposing (..)

scoreWord : String -> Int
scoreWord word =
  let 
    scores = 
      [ (1, "A|E|I|O|U|L|N|R|S|T")
      , (2, "D|G")
      , (3, "B|C|M|P")
      , (4, "F|H|V|W|Y")
      , (5, "K")
      , (8, "J|X")
      , (10, "Q|Z")
      ]
  in 
    scores
    |> List.map (\x -> scoreLetters word x)
    |> List.sum  
  
  
scoreLetters : String -> (Int, String) -> Int 
scoreLetters letters (score, regexString) = 
  letters
    |> Regex.find All (caseInsensitive (regex regexString))
    |> List.map .number
    |> List.length
    |> (\x -> x * score)