module BracketPush exposing (..)


isPaired : String -> Bool
isPaired input =
    input
        |> String.split ""
        |> List.filter isBracketBracePara
        |> String.concat 
        |> isPair "" 


isBracketBracePara : String -> Bool
isBracketBracePara s =
    s == "{" || s == "}" || 
    s == "(" || s == ")" || 
    s == "[" || s == "]" 


isPair : String -> String -> Bool
isPair string1 string2 =
    let
        removeHead : String -> String
        removeHead string =
            case String.uncons string of
                Nothing ->
                    ""

                Just ( h, t ) ->
                    t

        stringHead : String -> String
        stringHead string =
            case String.uncons string of
                Nothing ->
                    ""

                Just ( h, t ) ->
                    String.fromChar h

        matches : String -> String -> Bool
        matches prev next =
            if prev == "{" && next == "}" then
                True
            else if prev == "[" && next == "]" then
                True
            else if prev == "(" && next == ")" then
                True
            else
                False

        isOpenBracket : String -> Bool
        isOpenBracket s =
            s == "[" || s == "{" || s == "("
    in
    if isOpenBracket (stringHead string2) then
        isPair ((stringHead string2) ++ string1) (removeHead string2)
    else if matches (stringHead string1) (stringHead string2) then
        isPair (removeHead string1) (removeHead string2)
    else
        string1 == string2
