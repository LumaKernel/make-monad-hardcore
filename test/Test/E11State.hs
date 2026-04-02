module Test.E11State where

import Prelude
import Test.QuickCheck

import Exercises.E11State
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

prop_functor_id :: Property
prop_functor_id = property $ \(s :: Int) ->
  let x = State (\st -> (st, st + 1))
  in runState (myFmap id x) s == runState x s

prop_functor_compose :: Property
prop_functor_compose = property $ \(s :: Int) ->
  let x = State (\st -> (st, st + 1))
      f = (*2)
      g = (+3)
  in runState (myFmap (g . f) x) s == runState ((myFmap g . myFmap f) x) s

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) (s :: Int) ->
  let f x = State (\st -> (st + 1, x + st))
  in runState (myBind (myReturn a) f) s == runState (f a) s

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(s :: Int) ->
  let m = State (\st -> (st + 1, st * 2))
  in runState (myBind m myReturn) s == runState m s

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(s :: Int) ->
  let m = State (\st -> (st + 1, st))
      f x = State (\st -> (st + 1, x + st))
      g x = State (\st -> (st * 2, x - st))
  in runState (myBind (myBind m f) g) s
     == runState (myBind m (\x -> myBind (f x) g)) s

prop_get :: Property
prop_get = property $ \(s :: Int) ->
  runState get s == (s, s)

prop_put :: Property
prop_put = property $ \(s :: Int) (s' :: Int) ->
  runState (put s') s == (s', ())

prop_modify :: Property
prop_modify = property $ \(s :: Int) ->
  runState (modify (+1)) s == (s + 1, ())
