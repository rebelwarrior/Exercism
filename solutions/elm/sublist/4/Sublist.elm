module Sublist (..) where

import Array

sublist : List Int -> List Int -> String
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

isSublistOf : List Int -> List Int -> Bool
isSublistOf list1 list2 =
  let
    array1 = Array.fromList list1
    array2 = Array.fromList list2
  in
    checkArrayEl_r array1 array2 0

checkArrayEl_r : Array.Array Int -> Array.Array Int -> Int -> Bool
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

ifArrayFits : Array.Array Int -> Array.Array Int -> Int -> Bool
ifArrayFits array1 array2 indexOf2 =
  ifArrayFitsToListFits array1 array2 indexOf2
  -- Code below is producing an error and it should not...
  -- TypeError: Cannot read property 'height' of undefined
  -- let
  --   indexEnd = (Array.length array1)
  -- in
  --   (array1 == (Array.slice indexOf2 (indexEnd + indexOf2) array2))

ifArrayFitsToListFits : Array.Array Int -> Array.Array Int -> Int -> Bool
ifArrayFitsToListFits array1 array2 indexOf2 =
  let
    list2 = Array.toList array2
    list1 = Array.toList array1
    size1 = List.length list1
    choppedList2 = sliceList indexOf2 (List.length list1) list2
  in
    list1 == choppedList2

sliceList : Int -> Int -> List Int -> List Int
sliceList inPoint endPoint list =
  case chopListInpoint_r inPoint list of
    Nothing -> []
    Just inList ->
      case chopListEndpoint_r [] endPoint inList of
        Nothing -> []
        Just result -> result

chopListInpoint_r : Int -> List Int -> Maybe (List Int)
chopListInpoint_r index list =
  case list of
    [] -> Just []
    h :: t ->
      if index == 0 then
        Just list
      else if index < 0 then
        Nothing
      else
        chopListInpoint_r (index - 1) t

chopListEndpoint_r : List Int -> Int -> List Int -> Maybe (List Int)
chopListEndpoint_r result endPoint list =
  if endPoint == 0 then
    Just result
  else if endPoint < 0 then
    Nothing
  else
    case list of
      [] -> Nothing
      h :: t ->
        chopListEndpoint_r (List.append result [h]) (endPoint - 1 ) t