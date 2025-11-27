module Raindrops (..) where

raindrops : Int -> String
raindrops n =
  let
    result =
      ""
      |> raindrops_f  3 "Pling" n
      |> raindrops_f  5 "Plang" n
      |> raindrops_f  7 "Plong" n
  in
    if result == "" then
      toString n
    else
      result

raindrops_f : Int -> String -> Int -> String -> String
raindrops_f i str num result=
  if num % i == 0 then
    result ++ str
  else
    result

{-
Interestingly the pipe |> in elm puts the argument *last* while in elixir it goes first this took me a long time to figure out.
-}