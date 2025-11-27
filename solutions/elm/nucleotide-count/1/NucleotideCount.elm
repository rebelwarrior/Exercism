module NucleotideCount (..) where

import String
import Regex exposing (..)

version = 2

nucleotideCounts : String -> {a : Int, t: Int, c : Int, g :Int}
nucleotideCounts string =
  if String.isEmpty string then
    { a = 0, t = 0, c = 0, g = 0 }
  else
    string
    |> String.split ""
    |> nucCount { a = 0, t = 0, c = 0, g = 0 }

nucCount : {a : Int, t: Int, c : Int, g :Int} -> List String -> {a : Int, t: Int, c : Int, g :Int}
nucCount resultRecord list =
  case list of
    [] -> resultRecord
    h :: t ->
      -- There has got to be a way to refactor this but
      -- How do strings query records??
      if      Regex.contains (regex "[A]") h then
        nucCount {resultRecord| a = (resultRecord.a + 1)} t
      else if Regex.contains (regex "[T]") h then
        nucCount {resultRecord| t = (resultRecord.t + 1)} t
      else if Regex.contains (regex "[C]") h then
        nucCount {resultRecord| c = (resultRecord.c + 1)} t
      else if Regex.contains (regex "[G]") h then
        nucCount {resultRecord| g = (resultRecord.g + 1)} t
      else
        resultRecord