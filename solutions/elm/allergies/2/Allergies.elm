module Allergies (..) where

type alias Score = Int

isAllergicTo : String -> Score -> Bool
isAllergicTo name score =
  List.member name (toList score)

toList : Score -> List String
toList score =
  tallyScore_r [] score


tallyScore_r : List String -> Score -> List String
tallyScore_r result score =
  if score >= 256 then
    tallyScore_r result (score - 256)
  else if score - 128 >= 0 then
    tallyScore_r (addToList "cats" result) (score - 128)
  else if score - 64 >= 0 then
    tallyScore_r (addToList "pollen" result) (score - 64)
  else if score - 32 >= 0 then
    tallyScore_r (addToList "chocolate" result) (score - 32)
  else if score - 16 >= 0 then
    tallyScore_r (addToList "tomatoes" result) (score - 16)
  else if score - 8 >= 0 then
    tallyScore_r (addToList "strawberries" result) (score - 8)
  else if score - 4 >= 0 then
    tallyScore_r (addToList "shellfish" result) (score - 4)
  else if score - 2 >= 0 then
    tallyScore_r (addToList "peanuts" result) (score - 2)
  else if score - 1 >= 0 then
    addToList "eggs" result
  else
    result

addToList : String -> List String -> List String
addToList element list =
  if List.member element list then
    list
  else
    element :: list