module Anagram exposing (detect)


detect : String -> List String -> List String
detect word list =
    select anagramMatch word list


select : (String -> String -> Bool) -> String -> List String -> List String
select func arg list =
    case list of
        [] ->
            []

        h :: t ->
            if func arg h then
                h :: select func arg t

            else
                select func arg t


sortedWord word =
    word
        |> String.toLower
        |> String.split ""
        |> List.sort
        |> List.foldr (++) ""


anagramMatch : String -> String -> Bool
anagramMatch word1 word2 =
    sortedWord word1 == sortedWord word2 && String.toLower word1 /= String.toLower word2
