module ListOps exposing (..)


reverse : List a -> List a
reverse list =
  case list of
    [] -> []
    h :: t -> recursive_reverse [h] t

recursive_reverse : List a -> List a -> List a
recursive_reverse endList startList =
  case startList of
    [] -> endList
    h :: t -> recursive_reverse (h :: endList) t

length : List a -> Int
length startList =
  recursive_length 0 startList

recursive_length: Int -> List a -> Int
recursive_length acc remList =
  case remList of
    [] -> acc
    h :: t -> recursive_length (acc + 1) t

append : List a -> List a -> List a
append headList tailList =
  case headList of
    [] -> tailList
    h :: t -> recursive_append (reverse headList) tailList

recursive_append : List a -> List a -> List a
recursive_append headList tailList =
  case tailList of
    [] -> reverse headList
    h :: t -> recursive_append (h :: headList) t

map : ( a -> b) -> List a -> List b
map func startList =
  case startList of
    [] -> []
    h :: t -> (func h) :: (map func t )

filter : ( a -> Bool) -> List a -> List a
filter func startList =
  recursive_filter [] func startList

recursive_filter : List a -> ( a -> Bool) -> List a -> List a
recursive_filter accList func startList =
  case startList of
    [] -> accList
    h :: t ->
      if (func h) then
        recursive_filter (reverse ((::) h accList) ) func t
      else
        recursive_filter accList func t

concat : List (List a) -> List a
concat listOfLists =
  -- List.concat is not flatten! it only goes one level down.
  case listOfLists of
    [] -> []
    h :: t ->
      append h (concat t)

foldr : (a -> b -> b) -> b  -> List a -> b
-- This is one funky type definition props to whoever understands it.
foldr function accResult startList =
  case (reverse startList) of
    [] -> accResult
    h :: t -> foldr function (function h accResult) (reverse t)

foldl : (a -> b -> b) -> b  -> List a -> b
foldl function accResult startList =
  case startList of
    [] -> accResult
    h :: t -> foldl function (function h accResult) t