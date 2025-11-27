module Isogram exposing (isIsogram)


isIsogram : String -> Bool
isIsogram sentence =
    let
        sentenceList : List String
        sentenceList =
            sentence
                |> String.toLower
                |> String.filter (\x -> x /= '-')
                |> String.filter (\x -> x /= ' ')
                |> String.split ""

        uniqueSentenceList : List String
        uniqueSentenceList =
            unique sentenceList
    in
    List.length sentenceList == List.length uniqueSentenceList


unique : List a -> List a
unique list =
    uniqueRecursive list []


uniqueRecursive : List a -> List a -> List a
uniqueRecursive inList intermediateList =
    case inList of
        [] ->
            intermediateList

        h :: t ->
            if List.member h t then
                uniqueRecursive t intermediateList
            else
                uniqueRecursive t (h :: intermediateList)
