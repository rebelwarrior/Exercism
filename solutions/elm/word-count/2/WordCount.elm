module WordCount (..) where

import Dict
import String exposing (toLower, words)
import Regex
import Maybe exposing (withDefault)

wordCount : String -> Dict.Dict String number
wordCount sentence =
  let
    sentenceList = sentence
    |> String.toLower
    |> Regex.split Regex.All (Regex.regex "[^\\w|-]")
    -- |> String.words  This one is great but doesn't work w/ crap charaters.
  in
    wordCountList sentenceList Dict.empty


wordCountList : List String -> Dict.Dict String number -> Dict.Dict String number
wordCountList list hash =
  case list of
    [] -> hash
    h :: t ->
      wordCountList t (updateDict h hash)

updateDict : String -> Dict.Dict String number -> Dict.Dict String number
updateDict el hash =
  if not (String.isEmpty el) then
    if Dict.get el hash == Nothing then
      Dict.insert el 1 hash
    else
      Dict.update el updateMaybeFunction hash
  else
    hash

updateMaybeFunction : Maybe number -> Maybe number
updateMaybeFunction value =
  Just ((Maybe.withDefault 0 value) + 1 )