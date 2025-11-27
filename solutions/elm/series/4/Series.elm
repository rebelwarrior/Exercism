module Series exposing (..)

import String
import Regex exposing (contains, regex)
import Char exposing (isDigit)


slices : Int -> String -> Result String (List (List Int) )
slices number string =
  if number < 1 then
    (Err ("Invalid size: " ++ toString number) )
  else if (Regex.contains (regex "[^0-9]") string) then
    let
      errorChar = string
      |> String.filter (\c -> not (isDigit c) )
      |> String.left 1
      -- Type mismatch would not let me do Strint.toInt here
    in
     (Err ("could not convert string '" ++ errorChar ++ "' to an Int"))
  else
    let
      intList = convertStringListToIntList (String.split "" string)
    in
      if (List.length intList) == number then
        (Ok [intList])
      else
        takeNumber_r number [] intList


takeNumber_r : Int -> List (List Int) -> List Int -> Result a (List (List Int))
takeNumber_r number resultList listOfNums =
  if number > (List.length listOfNums) then
    (Ok (List.reverse resultList))
  else
    let
      tail = List.drop 1 listOfNums    -- easy way to get the tail of a List
      newResultList = (List.take number listOfNums) :: resultList
    in
      takeNumber_r number newResultList tail


convertStringListToIntList : List String -> List Int
convertStringListToIntList stringList =
  -- This method automatically filters out non-integers
  stringList
  |> List.filterMap (\x -> Result.toMaybe (String.toInt x) )

convertStringListToResultList : Result a String -> Result a (Result String Int)
convertStringListToResultList stringList =
  stringList 
  |> Result.map String.toInt