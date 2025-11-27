module Raindrops exposing (raindrops)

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
      String.fromInt n 
    else
      result

raindrops_f : Int -> String -> Int -> String -> String
raindrops_f i str num result=
  if modBy i num == 0 then
    result ++ str
  else
    result

