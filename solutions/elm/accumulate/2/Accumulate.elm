module Accumulate (..) where

import List exposing (head, tail, length)

accumulate : function -> List a -> List b
accumulate fn list =
  case list of
  [] -> []
  _  ->
    if List.length list == 1 then
      (fn (List.head list))
    else
      (fn (List.head list)) :: (accumulate fn (elixirTail list) )

elixirTail : List a -> List a
elixirTail list =
  let
    t = List.tail list
  in
    case t of
      Just t -> t
      Nothing -> []

{-
Cannot for the life of me figure this out:

13│                                accumulate f (List.tail list)
                                                 ^^^^^^^^^^^^^^
Function `accumulate` is expecting the 2nd argument to be:

    List a

But it is:

    Maybe (List a)

-}