module Grains exposing (square)


square : Int -> Maybe Int
square n =
    if 0 < n then  
        Just (2 ^ (n - 1)) 
    else 
        Nothing 
