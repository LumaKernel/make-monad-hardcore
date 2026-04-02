module Main where

import Prelude
import System.Exit (exitFailure, exitSuccess)
import Test.QuickCheck (quickCheckResult, isSuccess, Property)

import qualified Test.E01Category as E01
import qualified Test.E06Identity as E06
import qualified Test.E07Maybe as E07
import qualified Test.E08Either as E08
import qualified Test.E09Reader as E09
import qualified Test.E10Writer as E10
import qualified Test.E11State as E11
import qualified Test.E12List as E12
import qualified Test.E13MonadTransformer as E13
import qualified Test.E14FreeMonad as E14

main :: IO ()
main = do
  results <- sequence
    [ run "E01 identity" E01.prop_identity
    , run "E01 compose" E01.prop_compose
    , run "E01 compose associativity" E01.prop_compose_assoc
    , run "E01 left identity" E01.prop_left_identity
    , run "E01 right identity" E01.prop_right_identity
    , run "E01 andThen" E01.prop_andThen
    , run "E06 Functor identity" E06.prop_functor_id
    , run "E06 Functor composition" E06.prop_functor_compose
    , run "E06 Monad left identity" E06.prop_monad_left_id
    , run "E06 Monad right identity" E06.prop_monad_right_id
    , run "E06 Monad associativity" E06.prop_monad_assoc
    , run "E07 Functor identity" E07.prop_functor_id
    , run "E07 Functor composition" E07.prop_functor_compose
    , run "E07 Monad left identity" E07.prop_monad_left_id
    , run "E07 Monad right identity" E07.prop_monad_right_id
    , run "E07 Monad associativity" E07.prop_monad_assoc
    , run "E08 Functor identity" E08.prop_functor_id
    , run "E08 Functor composition" E08.prop_functor_compose
    , run "E08 Monad left identity" E08.prop_monad_left_id
    , run "E08 Monad right identity" E08.prop_monad_right_id
    , run "E08 Monad associativity" E08.prop_monad_assoc
    , run "E09 Functor identity" E09.prop_functor_id
    , run "E09 Functor composition" E09.prop_functor_compose
    , run "E09 Monad left identity" E09.prop_monad_left_id
    , run "E09 Monad right identity" E09.prop_monad_right_id
    , run "E09 Monad associativity" E09.prop_monad_assoc
    , run "E09 ask" E09.prop_ask
    , run "E10 Functor identity" E10.prop_functor_id
    , run "E10 Functor composition" E10.prop_functor_compose
    , run "E10 Monad left identity" E10.prop_monad_left_id
    , run "E10 Monad right identity" E10.prop_monad_right_id
    , run "E10 Monad associativity" E10.prop_monad_assoc
    , run "E10 tell" E10.prop_tell
    , run "E11 Functor identity" E11.prop_functor_id
    , run "E11 Functor composition" E11.prop_functor_compose
    , run "E11 Monad left identity" E11.prop_monad_left_id
    , run "E11 Monad right identity" E11.prop_monad_right_id
    , run "E11 Monad associativity" E11.prop_monad_assoc
    , run "E11 get" E11.prop_get
    , run "E11 put" E11.prop_put
    , run "E11 modify" E11.prop_modify
    , run "E12 Functor identity" E12.prop_functor_id
    , run "E12 Functor composition" E12.prop_functor_compose
    , run "E12 Monad left identity" E12.prop_monad_left_id
    , run "E12 Monad right identity" E12.prop_monad_right_id
    , run "E12 Monad associativity" E12.prop_monad_assoc
    , run "E13 MaybeT Functor identity" E13.prop_maybet_functor_id
    , run "E13 MaybeT Monad left identity" E13.prop_maybet_monad_left_id
    , run "E13 MaybeT Monad right identity" E13.prop_maybet_monad_right_id
    , run "E13 MaybeT Monad associativity" E13.prop_maybet_monad_assoc
    , run "E13 ReaderT Monad left identity" E13.prop_readert_monad_left_id
    , run "E13 ReaderT Monad right identity" E13.prop_readert_monad_right_id
    , run "E13 ReaderT Monad associativity" E13.prop_readert_monad_assoc
    , run "E13 ReaderT askT" E13.prop_readert_askT
    , run "E14 Free Functor identity" E14.prop_functor_id
    , run "E14 Free Functor composition" E14.prop_functor_compose
    , run "E14 Free Monad left identity" E14.prop_monad_left_id
    , run "E14 Free Monad right identity" E14.prop_monad_right_id
    , run "E14 Free Monad associativity" E14.prop_monad_assoc
    ]
  if and results then exitSuccess else exitFailure

run :: String -> Property -> IO Bool
run name prop = do
  putStrLn $ "--- " ++ name ++ " ---"
  result <- quickCheckResult prop
  return (isSuccess result)
