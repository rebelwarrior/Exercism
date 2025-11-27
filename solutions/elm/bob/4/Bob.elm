module Bob exposing (hey)


hey : String -> String
hey msg =
    let
        isEmpty : Bool
        isEmpty =
            String.trim msg == ""

        isShout : Bool
        isShout =
            (String.toUpper msg == msg) && (String.toLower msg /= msg)

        isQuestion : Bool
        isQuestion =
            String.endsWith "?" <| String.trim msg
    in
    if isEmpty then
        "Fine. Be that way!"

    else if isShout && isQuestion then
        "Calm down, I know what I'm doing!"

    else if isShout then
        "Whoa, chill out!"

    else if isQuestion then
        "Sure."

    else
        "Whatever."
