module Accumulate exposing (accumulate)


accumulate : (a -> b) -> List a -> List b
accumulate fn list =
    case list of
        [] ->
            []

        first :: rest ->
            fn first :: accumulate fn rest
