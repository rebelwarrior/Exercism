module Acronym exposing (abbreviate)


abbreviate : String -> String
abbreviate phrase =
    phrase 
    |> String.words 
    |> List.concatMap (String.split "-")
    |> List.map (String.left 1)
    |> List.foldr (++) ""
    |> String.toUpper 
