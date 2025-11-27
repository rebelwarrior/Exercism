module Sublist (..) where

import Set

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

isSublistOf list1 list2 =
  let
    set1 = Set.fromList list1
    set2 = Set.fromList list2
  in
    if (Set.toList set1) == (Set.toList set2) then
      True
    else if (List.sort list1)  == (Set.toList (Set.intersect set1 set2)) then
      True
    else
      False