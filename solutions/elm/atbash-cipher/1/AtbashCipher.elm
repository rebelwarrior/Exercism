module AtbashCipher exposing (..)

import Char exposing (toCode, fromCode, isDigit)
import String exposing (map, filter, toLower, join, split)


decode : String -> String
decode sentence =
  sentence
  |> String.map encodeDecodeChar
  |> String.filter filterCharDigit


encode : String -> String
encode sentence =
  let
    encodedSentence =
      sentence
      |> String.toLower
      |> String.map encodeDecodeChar
      |> String.filter filterCharDigit
  in
    encodedSentence
    |> String.split ""
    |> List.indexedMap (\i c -> if i % 5 == 0 && i /= 0 then " " ++ c else c)
    |> String.join ""


filterCharDigit : Char -> Bool
filterCharDigit character =
  let
    a = Char.toCode('a')
    z = Char.toCode('z')
    c = Char.toCode(character)
  in
   Char.isDigit character || ( (a <= c) && (c <= z) )


encodeDecodeChar : Char -> Char
encodeDecodeChar character =
  let
    a = Char.toCode('a')
    z = Char.toCode('z')
    c = Char.toCode(character)
  in
    if (a <= c) && (c <= z) then
      Char.fromCode (z - c + a)
    else
      Char.fromCode c