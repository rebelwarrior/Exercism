module Sublist (..) where

import Set
import Array
import Maybe

sublist : List comparable -> List comparable -> String
sublist list1 list2 =
  if list1 == list2 then
    "Equal"
  else if List.isEmpty list1 && not (List.isEmpty list2) then
    "Sublist"
  else if List.isEmpty list2 && not (List.isEmpty list1) then
    "Superlist"
  else if (List.length list1) <= (List.length list2) &&
    isSublistOf list1 list2 then
    "Sublist"
  else if (List.length list2) <= (List.length list1) &&
    isSublistOf list2 list1 then
    "Superlist"
  else
    "Unequal"

-- isTrueSublistOf list1 list2 =
--   let
--     set1 = Set.fromList list1
--     set2 = Set.fromList list2
--   in
--     if (Set.toList set1) == (Set.toList set2) then
--       True
--     else if (List.sort list1)  == (Set.toList (Set.intersect set1 set2)) then
--       True
--     else
--       False

isSublistOf list1 list2 =
  let
    array1 = Array.fromList list1
    array2 = Array.fromList list2
  in
    -- check recursively if array2 indexes match first element of array1
    -- if so check if it fits
    checkArrayEl_r array1 array2 0

checkArrayEl_r : Array.Array a -> Array.Array a -> Int -> Bool
checkArrayEl_r array1 array2 indexOf2 =
  case (Array.get indexOf2 array2) of
    Nothing -> False
    Just el2 ->
      case (Array.get 0 array1) of
        Nothing -> False
        Just el1 ->
          if el1 /= el2 then
            checkArrayEl_r array1 array2 (indexOf2 + 1)
          else
            ifArrayFits array1 array2 indexOf2



ifArrayFits : Array.Array a -> Array.Array a -> Int -> Bool
ifArrayFits array1 array2 indexOf2 =
  -- Code below is producing an error and it should not...
  -- TypeError: Cannot read property 'height' of undefined
  let
    indexEnd = (Array.length array1) + indexOf2
  in
    (array1 == (Array.slice indexOf2 indexEnd array2))