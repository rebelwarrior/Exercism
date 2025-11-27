module GradeSchool (..) where

import Dict
import Maybe

empty : List a
empty = []

addStudent : Int -> String -> List (Int, List String) ->
  List (Int, List String)
addStudent grade name list  =
  let
    dict1 = (Dict.fromList list)
    keys = Dict.keys (Dict.fromList list)
    listOfStudents =
      Maybe.withDefault [] (Dict.get grade (Dict.fromList list))
  in
    if List.member grade keys then
      if List.member name listOfStudents then
        list
      else
        dict1
        |> Dict.insert grade (List.sort (name :: listOfStudents))
        |> Dict.toList
    else
      (grade, [name]) :: list

studentsInGrade : Int -> List (Int, List String) -> List String
studentsInGrade grade list =
  Maybe.withDefault [] (Dict.get grade (Dict.fromList list))

allStudents : List (Int, List String) -> List (Int, List String)
allStudents list =
  list