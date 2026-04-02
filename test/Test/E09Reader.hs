module Test.E09Reader where

import Prelude
import Test.QuickCheck

import Exercises.E09Reader
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

prop_functor_id :: Property
prop_functor_id = property $ \(env :: Int) ->
  let x = Reader (+1)
  in runReader (myFmap id x) env == runReader x env

prop_functor_compose :: Property
prop_functor_compose = property $ \(env :: Int) ->
  let x = Reader (+1)
      f = (*2)
      g = (+3)
  in runReader (myFmap (g . f) x) env == runReader ((myFmap g . myFmap f) x) env

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) (env :: Int) ->
  let f x = Reader (\r -> x + r)
  in runReader (myBind (myReturn a) f) env == runReader (f a) env

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(env :: Int) ->
  let m = Reader (+1)
  in runReader (myBind m myReturn) env == runReader m env

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(env :: Int) ->
  let m = Reader (+1)
      f x = Reader (\r -> x + r)
      g x = Reader (\r -> x * r)
  in runReader (myBind (myBind m f) g) env
     == runReader (myBind m (\x -> myBind (f x) g)) env

prop_ask :: Property
prop_ask = property $ \(env :: Int) ->
  runReader ask env == env
