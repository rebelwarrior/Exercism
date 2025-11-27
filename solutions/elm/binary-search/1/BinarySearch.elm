module BinarySearch exposing (find)

import Array exposing (Array)


find : Int -> Array Int -> Int
find target xs =
    if (List.member target (Array.toList xs)) then 
        findR 0 target xs
    else 
        -1


findR : Int -> Int -> Array Int -> Int
findR previousIndex target xs =
    let
        length : Int
        length =
            Array.length xs

        half : Int
        half =
            length // 2

        middleNum : Int
        middleNum =
            Array.get half xs
            |> Maybe.withDefault -1
    in
        if length == 0 then 
            previousIndex + half
        else if middleNum == -1 then 
            -1
        else if middleNum == target then
            previousIndex + half
        else if middleNum < target then
            findR (half + previousIndex) target (Array.slice half length xs)
        else if middleNum > target then
            findR 0 target (Array.slice 0 half xs)
        else
            -1
