module PhoneNumber (..) where

import Regex exposing (..)
import String exposing (slice, length, isEmpty, concat)
import Maybe exposing (withDefault)


getNumber : String -> Maybe String
getNumber string  =
  if String.isEmpty string  then
    Nothing
  else
    let str = cleanUpNumberString string
    in
      if String.length str == 10 then
        Just str
      else if String.length str == 11 then
        if String.slice 0 1 str == "1" then
          Just (String.slice 1 11 str)
        else
          Nothing
      else
        Nothing


prettyPrint : String -> Maybe String
prettyPrint string =
  let
    str = Maybe.withDefault "" (getNumber string)
  in
    if String.isEmpty str then
      Nothing
    else
      Just ("(" ++ (String.slice 0 3 str) ++ ") " ++ (String.slice 3 6 str) ++
        "-" ++ (String.slice 6 10 str) )

cleanUpNumberString : String -> String
cleanUpNumberString string =
  string
  |> Regex.split All (regex "\\D")
  |> String.concat