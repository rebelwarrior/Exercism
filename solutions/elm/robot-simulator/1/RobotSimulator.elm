module RobotSimulator (..) where

import String

type Bearing = North | South | East | West
type alias Robot =
    {
      bearing : Bearing,
      coordinates : { x : Int, y : Int}
    }

defaultRobot : Robot
defaultRobot =
  Robot North { x = 0, y = 0 }
  -- {
  --   bearing = North,
  --   coordinates = { x = 0, y = 0}
  -- }


simulate : String -> Robot -> Robot
simulate string robot =
  walkRobot_r robot (String.split "" string)

walkRobot_r : Robot -> List String -> Robot
walkRobot_r robot list =
  case list of
    [] -> robot
    h :: t -> walkRobot_r (turnRobot robot h) t

turnRobot : Robot -> String -> Robot
turnRobot robot direction =
  if String.contains "L" direction then
    turnLeft robot
  else if String.contains "R" direction then
    turnRight robot
  else if String.contains "A" direction then
    advance robot
  else
    robot


advance robot =
  let
    robotMove =
      case robot.bearing of
        North -> {x = 0,  y = 1 }
        South -> {x = 0,  y = -1}
        East  -> {x = 1,  y = 0 }
        West  -> {x = -1, y = 0 }
  in
  { robot| coordinates =
    {
      x = (robot.coordinates.x + robotMove.x) ,
      y = (robot.coordinates.y + robotMove.y)
    }
  }


turnLeft : Robot -> Robot
turnLeft robot =
  {robot | bearing = leftTurn robot.bearing }

leftTurn : Bearing -> Bearing
leftTurn bearing =
  case bearing of
    North -> West
    South -> East
    West  -> South
    East  -> North


turnRight : Robot -> Robot
turnRight robot =
    {robot | bearing = rightTurn robot.bearing }

rightTurn : Bearing -> Bearing
rightTurn bearing =
  case bearing of
    North -> East
    South -> West
    West  -> North
    East  -> South