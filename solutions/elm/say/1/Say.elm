module Say exposing (say, SayError(..))

import Maybe exposing (withDefault)
import Dict
import String


type SayError = Negative | TooLarge


numDict : Dict.Dict Int String
numDict =
      ["_", "one", "two", "three", "four", "five", "six"
      , "seven", "eight", "nine", "ten", "eleven", "twelve"
      , "thirteen", "fourteen", "fifteen", "sixteen", "seventeen"
      , "eighteen", "nineteen", "twenty"]
      |> List.indexedMap (,)
      |> List.append [  (30, "thirty")
      , (40, "forty"),  (50, "fifty")
      , (60, "sixty"),  (70, "seventy")
      , (80, "eighty"), (90, "ninety")
      , (100, "one hundred")
      , (1000, "one thousand")
      , (1000000, "one million")
      , (1000000000, "one billion")]
      |> Dict.fromList


stringToDigitDict : Dict.Dict String Int
stringToDigitDict =
  [("0", 0), ("1", 1), ("2", 2), ("3", 3), ("4", 4)
  , ("5", 5), ("6", 6), ("7", 7), ("8", 8), ("9", 9)]
  |> Dict.fromList


levels : Dict.Dict Int String
levels =
  ["", "", " hundred ", " thousand ", "", " hundred ", " million ", ""
  ," hundred ", " billion ", "", " hundred "]
  |> List.indexedMap (,)
  |> Dict.fromList


getWithDefault : a -> comparable -> Dict.Dict comparable a -> a
getWithDefault default item dictionary =
  Dict.get item dictionary
  |> Maybe.withDefault default


say : Int -> Result SayError String
say integer =
  if integer < 0 || integer > 999999999999 then
    if integer < 0 then (Err Negative) else (Err TooLarge)
  else if integer == 0 then
    (Ok "zero")
  else if Dict.member integer numDict then
    (Ok (getWithDefault "" integer numDict) )
  else
    (Ok (numbersToWords integer) )


numbersToWords : Int -> String
numbersToWords integer =
  toString integer
  |> String.split ""
  |> List.map (\x -> getWithDefault 0 x stringToDigitDict )
  |> numsToWordsList []
  |> String.join ""
  |> String.trimRight


numsToWordsList : List String -> List Int -> List String
numsToWordsList result numsList =
  numsList
  |> List.reverse
  |> List.indexedMap digitToWord
  |> List.reverse
  |> addSuffixes []
  |> insertAnds []
  |> List.filter (\x -> x /= "_")


digitToWord : Int -> Int -> String
digitToWord level digit =
  if level == 1 || level == 10 || level == 7 || level == 4 then
    getWithDefault "" (digit * 10) numDict
  else
    getWithDefault "" digit numDict


insertAnds : List String -> List String -> List String
insertAnds result wordList =
  case wordList of
    [] -> List.reverse result
    h :: t ->
      if h == " hundred " then
        case t of
          [] -> insertAnds (h :: result) t
          h2 :: t2 ->
            if h2 == "_" then
              insertAnds (h :: result) t
            else
              insertAnds ("and " :: h :: result) t
      else if h == " million " then
        -- if thre is no "thousand"  add and?
        if threeUnderscores t then
          insertAnds ("and " :: h :: result) t
        else
          insertAnds (h :: result) t
      else
        insertAnds (h :: result) t


threeUnderscores : List String -> Bool
threeUnderscores list =
  case list of
    [] -> False
    h2 :: t2 ->
      if h2 == "_" then
        case t2 of
          [] -> False
          h3 :: t3 ->
            if h3 == "_"  && (List.head t3) == Just "_" then
              True
            else False
      else False


addSuffixes : List String -> List String -> List String
addSuffixes result wordList =
  -- This has a bug still gets 1,030,000 wrong
  case wordList of
    [] -> List.reverse result
    h :: t ->
      let
        level = List.length t
        suffix level =
          getWithDefault "" level levels
      in
        if level == 1 || level == 4 || level == 7 || level == 10 then
          -- Adds "-" only if next element isn't blank ("_")
          -- levels : 4 7 and 10
          case t of
            [] -> addSuffixes ( h :: result) t
            h2 :: t2 ->
              if h2 /= "_" && h /= "_" then
                addSuffixes ("-" ::  h :: result) t
              else
                -- should be commented out code but million and fails
                -- addSuffixes ((suffix level) ::  h :: result) t
                addSuffixes ( h :: result) t
        else if h == "_" then
          addSuffixes ( h :: result) t
        else
          addSuffixes ((suffix level) ::  h :: result) t