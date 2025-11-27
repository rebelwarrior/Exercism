module BracketPush exposing (..)


isPaired : String -> Bool
isPaired input =
    input
        |> String.split ""
        |> List.filter isBracketBracePara
        |> pairUp []


isBracketBracePara : String -> Bool
isBracketBracePara string =
    case string of
        "{" ->
            True

        "}" ->
            True

        "(" ->
            True

        ")" ->
            True

        "[" ->
            True

        "]" ->
            True

        _ ->
            False


pairUp : List String -> List String -> Bool
pairUp stack input =
    let
        isOpenBracket : String -> Bool
        isOpenBracket s =
            s == "{" || s == "(" || s == "["

        
    in
    case input of
        [] ->
            if List.length stack == 0 then
                True
            else
                False

        h :: t ->
            if isOpenBracket h then
                pairUp (h :: stack) t
            else if matchesBrackets stack h then
                pairUp (List.drop 1 stack) t
            else
                False


matchesBrackets : List String -> String -> Bool
matchesBrackets stack nextBracket =
    let
        popStack : Maybe String
        popStack = 
                stack
                |> List.head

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
    in
    case popStack of
        Nothing ->
            False

        Just previousBracket ->
            if matches previousBracket nextBracket then
                True
            else
                False


