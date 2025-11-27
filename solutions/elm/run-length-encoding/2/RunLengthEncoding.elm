module RunLengthEncoding (..) where

import String exposing (repeat, split, concat)
import Regex exposing (contains, regex)

encode : String -> String
encode string =
  string
  |> String.split ""
  |> encode_r 0 [] ""
  |> String.concat

decode : String -> String
decode string =
  string
  |> String.split ""
  |> decode_r [] "" ""
  |> String.concat

decode_r : List String -> String -> String -> List String -> List String
decode_r result lastOne previousOne list =
  case list of
    [] -> result
    h :: t ->
      if regexMatch "[0-9]" h && regexMatch "[0-9]" lastOne then
        decode_r result (lastOne ++ h) previousOne t
      else if regexMatch "[0-9]" h then
        decode_r result h lastOne t
      else if regexMatch "[^0-9]" h && regexMatch "[0-9+]" lastOne then
        let
          letters = String.repeat ( convertToNum lastOne ) h
        in
          decode_r (List.append result [letters]) "" "" t
      else
        decode_r (List.append result [h]) h "" t

regexMatch : String -> String -> Bool
regexMatch string el =
  Regex.contains (Regex.regex string) el

encode_r : Int -> List String -> String -> List String -> List String
encode_r counter result lastv list =
  case list of
    [] -> addToList counter lastv result
    h :: t ->
      if counter == 0 then
        encode_r 1 result h t
      else if h == lastv then
        encode_r (counter + 1) result lastv t
      else
        encode_r 1 (addToList counter lastv result)  h t

addToList : Int -> String -> List String -> List String
addToList num el list =
  if num <= 1 then
    List.append list [el]
  else
    List.append (List.append list [toString num]) [el]

convertToNum : String -> Int
convertToNum str =
  case String.toInt str of
    (Ok n) -> n
    (Err _) -> 0