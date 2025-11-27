module Strain (..) where


keep fn list =
  select fn list

discard fn list =
  reject fn list

-- Straight from Anagam solution:
select : ( a -> Bool ) -> List a -> List a
select fn list =
  case list of
    [] -> []
    h :: t ->
      if fn h then
        h :: select fn t
      else
        select fn t

reject : ( a -> Bool ) -> List a -> List a
reject fn list =
  case list of
    [] -> []
    h :: t ->
      if fn h then
        reject fn t
      else
        h :: reject fn t