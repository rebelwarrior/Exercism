module Sublist (..) where

import Array

sublist : List comparable -> List comparable -> String
sublist list1 list2 =
  let
    size1 = List.length list1
    size2 = List.length list2
  in
    if list1 == list2 then
      "Equal"
    else if List.isEmpty list1 && not (List.isEmpty list2) then
      "Sublist"
    else if List.isEmpty list2 && not (List.isEmpty list1) then
      "Superlist"
    else if size1 <= size2 && isSublistOf list1 list2 then
      "Sublist"
    else if size2 <  size1 && isSublistOf list2 list1 then
      "Superlist"
    else
      "Unequal"

isSublistOf list1 list2 =
  let
    array1 = Array.fromList list1
    array2 = Array.fromList list2
  in
    checkArrayEl_r array1 array2 0

checkArrayEl_r : Array.Array a -> Array.Array a -> Int -> Bool
checkArrayEl_r array1 array2 indexOf2 =
  case (Array.get indexOf2 array2) of
    Nothing -> False
    Just el2 ->
      case (Array.get 0 array1) of
        Nothing -> False
        Just el1 ->
          if el1 == el2 && (ifArrayFits array1 array2 indexOf2) then
            True
          else
            checkArrayEl_r array1 array2 (indexOf2 + 1)

ifArrayFits : Array.Array a -> Array.Array a -> Int -> Bool
ifArrayFits array1 array2 indexOf2 =
  -- Code below is producing an error and it should not...
  -- TypeError: Cannot read property 'height' of undefined
  let
    indexEnd = (Array.length array1)
  in
    (array1 == (Array.slice indexOf2 (indexEnd + indexOf2) array2))

-- main : Element
-- main =
--   show (sublist [ 1, 1, 2 ] [ 1, 1, 1, 2 ])