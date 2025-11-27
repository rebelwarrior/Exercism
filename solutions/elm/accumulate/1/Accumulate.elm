module Accumulate (..) where

import List exposing (head, tail, length)

accumulate : (Maybe a -> b) -> List a -> List b
accumulate f list =
  case list of
  [] -> []
  _  ->
    if List.length list == 1 then
      (f (List.head list))
    else
      (f (List.head list)) :: (accumulate f (List.tail list) )

{-
Cannot for the life of me figure this out:

13│                                accumulate f (List.tail list)
                                                 ^^^^^^^^^^^^^^
Function `accumulate` is expecting the 2nd argument to be:

    List a

But it is:

    Maybe (List a)

-}