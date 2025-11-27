module SpaceAge exposing (Planet(..), ageOn)


type Planet
    = Mercury
    | Venus
    | Earth
    | Mars
    | Jupiter
    | Saturn
    | Uranus
    | Neptune


ageOn : Planet -> Float -> Float
ageOn planet seconds =
  let
    ageEarth = seconds / 31557600.0
  in
    case planet of
      Mercury  -> ageEarth / 0.2408467
      Venus    -> ageEarth / 0.61519726
      Earth    -> ageEarth
      Mars     -> ageEarth / 1.8808158
      Jupiter  -> ageEarth / 11.862615
      Saturn   -> ageEarth / 29.447498
      Uranus   -> ageEarth / 84.016846
      Neptune  -> ageEarth / 164.79132