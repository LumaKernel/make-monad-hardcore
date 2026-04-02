module Main where

import Prelude
import System.Exit (exitFailure, exitSuccess)
import Test.QuickCheck (quickCheckResult, isSuccess, Property, (===), property)

import qualified Test.E06Identity as E06
import qualified Test.E07Maybe as E07

main :: IO ()
main = do
  results <- sequence
    [ run "E06 Functor identity" E06.prop_functor_id
    , run "E06 Functor composition" E06.prop_functor_compose
    , run "E06 Monad left identity" E06.prop_monad_left_id
    , run "E06 Monad right identity" E06.prop_monad_right_id
    , run "E06 Monad associativity" E06.prop_monad_assoc
    , run "E07 Functor identity" E07.prop_functor_id
    , run "E07 Functor composition" E07.prop_functor_compose
    , run "E07 Monad left identity" E07.prop_monad_left_id
    , run "E07 Monad right identity" E07.prop_monad_right_id
    , run "E07 Monad associativity" E07.prop_monad_assoc
    ]
  if and results then exitSuccess else exitFailure

run :: String -> Property -> IO Bool
run name prop = do
  putStrLn $ "--- " ++ name ++ " ---"
  result <- quickCheckResult prop
  return (isSuccess result)
