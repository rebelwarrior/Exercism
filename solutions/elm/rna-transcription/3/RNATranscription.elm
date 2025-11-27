module RNATranscription (..) where

import String exposing (map)
import Regex exposing (..)
import Maybe exposing (withDefault)


toRNA : String -> (Result Char String)
toRNA string =
  let
    matches = find (Regex.AtMost 1) (regex "[^G|^C|^T|^A]") string
  in
    if matches /= [] then
      (Err (firstMatch matches))
    else
      (Ok (String.map toRNAChar string))

toRNAChar : Char -> Char
toRNAChar char =
  case char of
    'G' -> 'C'
    'C' -> 'G'
    'T' -> 'A'
    'A' -> 'U'
    _   -> char

firstMatch : List { a | match : String } -> Char
firstMatch matchesList =
  case (List.head matchesList) of
    Nothing -> ' '
    Just x -> Maybe.withDefault ' ' <| List.head <| String.toList <| x.match