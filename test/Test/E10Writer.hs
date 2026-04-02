module Test.E10Writer where

import Prelude
import Test.QuickCheck

import Exercises.E10Writer
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

-- Use list of strings as a monoid for testing
instance MyMonoid [a] where
  myMempty = []
  myMappend = (++)

prop_functor_id :: Property
prop_functor_id = property $ \(a :: Int) (w :: String) ->
  let x = Writer (w, a)
  in runWriter (myFmap id x) == runWriter x

prop_functor_compose :: Property
prop_functor_compose = property $ \(a :: Int) (w :: String) ->
  let x = Writer (w, a)
      f = (+1)
      g = (*2)
  in runWriter (myFmap (g . f) x) == runWriter ((myFmap g . myFmap f) x)

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = Writer ("f", x + 1)
  in runWriter (myBind (myReturn a) f) == runWriter (f a)

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(a :: Int) (w :: String) ->
  let m = Writer (w, a)
  in runWriter (myBind m myReturn) == runWriter m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(a :: Int) (w :: String) ->
  let m = Writer (w, a)
      f x = Writer ("f", x + 1)
      g x = Writer ("g", x * 2)
  in runWriter (myBind (myBind m f) g)
     == runWriter (myBind m (\x -> myBind (f x) g))

prop_tell :: Property
prop_tell = property $ \(w :: String) ->
  runWriter (tell w) == (w, ())
