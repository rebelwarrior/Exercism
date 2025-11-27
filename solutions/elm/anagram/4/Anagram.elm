module Anagram exposing (detect)


detect : String -> List String -> List String
detect word wordList =
    List.filter (isAnagramMatch word) wordList


isAnagramMatch : String -> String -> Bool
isAnagramMatch word1 word2 =
    let
        lowerCaseWord1 : String
        lowerCaseWord1 =
            String.toLower word1

        lowerCaseWord2 : String
        lowerCaseWord2 =
            String.toLower word2

        isNotSameWord : Bool
        isNotSameWord =
            lowerCaseWord1 /= lowerCaseWord2

        sortedWord : String -> String
        sortedWord word =
            word
                |> String.split ""
                |> List.sort
                |> List.foldr (++) ""
    in
    sortedWord lowerCaseWord1 == sortedWord lowerCaseWord2 && isNotSameWord
