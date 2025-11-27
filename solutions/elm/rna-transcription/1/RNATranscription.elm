module RNATranscription (..) where

import String exposing (foldr)
import Regex exposing (..)

toRNA : String -> (Result Char String)
toRNA string =
  let
    matches = find Regex.All (regex "[^G|^C|^T|^A]") string
  in
    if matches /= [] then
      -- (Err matches.match ) Grrr documentation on this is thin...
      (Err 'X')
    else
      (Ok (String.map toRNAChar string))

toRNAChar char =
  if char == 'G' then
    'C'
  else if char == 'C' then
    'G'
  else if char == 'T' then
    'A'
  else if char == 'A' then
    'U'
  else
    char