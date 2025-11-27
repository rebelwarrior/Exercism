module Transpose exposing (..)

import Array


transpose : List String -> List String
transpose lines =
    let
        max : Int
        max =
            maxLength lines
    in
    case max of
        0 ->
            []

        1 ->
            List.singleton (String.concat lines)

        _ ->
            transposeFunction 0 0 (max - 1) (placementArray max) (turnToArrays lines)
                |> Array.map Array.toList
                |> Array.map (\l -> needsPadding [] l)
                |> Array.map (List.map padLeft) 
                |> Array.map String.concat
                |> Array.toList



padLeft : (Bool, String) -> String 
padLeft (bool, string) =
    if (string == "") && (bool == True) then 
        " "
    else 
        string 

needsPadding : List (Bool, String) -> List String -> List (Bool, String )
needsPadding result list =
    let 
        isNotBlank : String -> Bool 
        isNotBlank string =
            string /= ""
    in 
    case list of 
        [] -> 
            result 
            |> List.reverse 
        h :: t -> 
            if (List.any isNotBlank t) then 
                needsPadding ( ( True , h) :: result ) t
            else 
                needsPadding ( ( False , h) :: result ) t



placementArray : Int -> Array.Array (Array.Array String)
placementArray max =
    Array.initialize max (always Array.empty)


maxLength : List String -> Int
maxLength lines =
    lines
        |> List.map String.length
        |> List.maximum
        |> Maybe.withDefault 0


transposeFunction : Int -> Int -> Int -> Array.Array (Array.Array String) -> Array.Array (Array.Array String) -> Array.Array (Array.Array String)
transposeFunction columnNum rowNum max result array =
    case Array.get rowNum result of
        Just oldRow ->
            -- get column with blank default unless past max -- set into oldRow
            if columnNum > max then
                result
            else
                transposeFunction columnNum (rowNum + 1) max (getAndSet columnNum rowNum array result) array

        Nothing ->
            -- go to next column reset rows
            transposeFunction (columnNum + 1) 0 max result array


getAndSet : Int -> Int -> Array.Array (Array.Array String) -> Array.Array (Array.Array String) -> Array.Array (Array.Array String)
getAndSet columnNum rowNum source result =
    let
        elementColumnNum =
            rowNum

        resultRow =
            Maybe.withDefault Array.empty (Array.get rowNum result)
    in
    case (Array.get columnNum source) of
        Just newRow ->
            let
                element =
                    Maybe.withDefault "" (Array.get elementColumnNum newRow)

                newResultRow =
                    Array.push element resultRow
            in
            -- This will return result if result doens't have the correct number of rows
            Array.set rowNum newResultRow result

        Nothing ->
            result


turnToArrays : List String -> Array.Array (Array.Array String)
turnToArrays lines =
    lines
        |> List.map (\l -> Array.fromList (String.split "" l))
        |> Array.fromList
