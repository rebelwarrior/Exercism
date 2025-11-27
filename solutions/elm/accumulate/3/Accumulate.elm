module Accumulate (..) where

import List exposing (head, tail, length)

accumulate : (a -> b) -> List a -> List b
accumulate fn list =
  case list of
  [] -> []
  first :: rest ->
    fn first :: accumulate fn rest