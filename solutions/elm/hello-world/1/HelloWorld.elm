module HelloWorld (..) where

-- It's good style to include a types at the top level of your modules.
import Maybe

helloWorld : Maybe String -> String
helloWorld name =
  "Hello, " ++ (Maybe.withDefault "World" name) ++ "!"