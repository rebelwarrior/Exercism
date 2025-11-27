module SumOfMultiples (..) where

sumOfMultiples : List Int -> Int -> Int
sumOfMultiples multiplesList num =
  eachMultiple multiplesList [1..(num-1)] []
  |> List.sum


eachMultiple : List Int -> List Int -> List Int -> List Int
eachMultiple multiplesList inList resultList =
  case multiplesList of
    [] -> resultList
    multiple :: t ->
      eachMultiple t inList (select inList resultList multiple)


select : List Int -> List Int -> Int -> List Int
select inList resultList multiple =
  case inList of
    [] -> resultList
    el :: t ->
      if el % multiple == 0 then
        select t (addToList el resultList) multiple
      else
        select t resultList multiple


-- addToList is so the list doesn't end up with duplicates
addToList : number -> List number -> List number
addToList n numList =
  if List.member n numList then
    numList
  else
    n :: numList

-- Nasty and overly complicated but it works.