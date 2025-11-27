module Gigasecond exposing (add)

import Date
import Time


add : Date.Date -> Date.Date 
add bdate =
  bdate
  |> Date.toTime
  |> (+) ((10 ^ 9) * 1000)
  |> Date.fromTime