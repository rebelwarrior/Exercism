module Bob where

import String

hey : String -> String
hey msg =
    if String.trim(msg) == "" then
       "Fine. Be that way!"
    else if (String.toUpper(msg) == msg) && not (String.toLower(msg) == msg) then
      "Whoa, chill out!"
    else if (String.endsWith "?" msg) then
      "Sure."
    else
      "Whatever."

-- Tricky how `!=` doesn't exist and you have to `not` the whole expression.