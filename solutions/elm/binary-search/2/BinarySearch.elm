module BinarySearch exposing (find)

import Array exposing (Array)


find : Int -> Array Int -> Int
find target arrayInts =
    let
        targetInArray : Bool
        targetInArray =
            List.member target (Array.toList arrayInts)
    in
    if targetInArray then
        findR 0 target arrayInts

    else
        -1


findR : Int -> Int -> Array Int -> Int
findR previousIndex target arrayInts =
    let
        length : Int
        length =
            Array.length arrayInts

        half : Int
        half =
            length // 2

        middleNum : Int
        middleNum =
            Array.get half arrayInts
                |> Maybe.withDefault -1
    in
    if length == 0 then
        previousIndex + half

    else if middleNum == -1 then
        -1

    else if middleNum == target then
        previousIndex + half

    else if middleNum < target then
        findR (half + previousIndex) target (Array.slice half length arrayInts)

    else if middleNum > target then
        findR 0 target (Array.slice 0 half arrayInts)

    else
        -1
