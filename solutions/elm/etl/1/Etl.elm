module Etl exposing (transform)

import Dict


transform : Dict.Dict Int (List String) -> Dict.Dict String Int
transform input =
    let
        keys =
            Dict.keys input
    in
    transformDict keys input Dict.empty


transformDict : List Int -> Dict.Dict Int (List String) -> Dict.Dict String Int -> Dict.Dict String Int
transformDict keys dict result =
    -- for every key I want to pull that list
    -- for every element in that list I want to insert into result
    -- once keys are done I want to return result
    case keys of
        [] ->
            result

        h :: t ->
            let
                stringList =
                    Maybe.withDefault [] (Dict.get h dict)

                newResult =
                    insertIntoDict stringList h result
            in
            transformDict t dict newResult


insertIntoDict : List String -> Int -> Dict.Dict String Int -> Dict.Dict String Int
insertIntoDict stringList value dict =
    case stringList of
        [] ->
            dict

        h :: t ->
            insertIntoDict t value (Dict.insert (String.toLower h) value dict)
