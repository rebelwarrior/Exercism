module GradeSchool (..) where

import Dict
import Maybe

type alias School = List (Int, List String)
type alias Grade = Int
type alias Name = String

empty : List a
empty = []

addStudent : Grade -> Name -> School -> School
addStudent grade name list  =
  let
    school = (Dict.fromList list)
    grades = Dict.keys (Dict.fromList list)
    listOfStudents = studentsInGrade grade list
  in
    if List.member grade grades then
      if List.member name listOfStudents then
        list
      else
        school
        |> Dict.insert grade (List.sort (name :: listOfStudents))
        |> Dict.toList
    else
      (grade, [name]) :: list

studentsInGrade : Grade -> School -> List String
studentsInGrade grade list =
  Maybe.withDefault [] (Dict.get grade (Dict.fromList list))

allStudents : School -> School
allStudents list = list