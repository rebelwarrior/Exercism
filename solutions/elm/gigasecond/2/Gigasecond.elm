module Gigasecond exposing (add)

import Date
import Time


add : Date.Date -> Date.Date
add bdate =
  bdate
  |> Date.toTime
  |> (+) (10 ^ 12)
  |> Date.fromTime