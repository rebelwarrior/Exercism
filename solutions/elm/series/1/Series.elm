module Series exposing (..)

import String
import Regex exposing (..)
import Char exposing (isDigit)

-- Almost positive I have to create a type for a pretty end result

slices : Int -> String -> Result String (List (List Int) )
slices number string =
  if number == 0 then
    (Err "Invalid size: 0")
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

-- Type throws me an error on the compiler don't know why. Results are strange in type.
-- takeNumber_r : Int -> List (List Int) -> List Int -> Result String List (List Int)
takeNumber_r number resultList listOfNums =
  if number > (List.length listOfNums) then
    (Ok (List.reverse resultList))
  else
    case listOfNums of
      [] -> (Ok (List.reverse resultList))
      h :: t -> takeNumber_r number ((List.take number listOfNums) :: resultList) t

convertStringListToIntList : List String -> List Int
convertStringListToIntList stringList =
  -- This method automatically filters out non-integers
  stringList
  |> List.filterMap (\x -> Result.toMaybe (String.toInt x) )