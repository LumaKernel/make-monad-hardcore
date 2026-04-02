module Test.E07Maybe where

import Prelude
import Test.QuickCheck

import Exercises.E07Maybe
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

instance (Arbitrary a) => Arbitrary (MyMaybe a) where
  arbitrary = oneof [pure MyNothing, MyJust <$> arbitrary]

instance (Show a) => Show (MyMaybe a) where
  show MyNothing  = "MyNothing"
  show (MyJust x) = "MyJust " ++ show x

instance (Eq a) => Eq (MyMaybe a) where
  MyNothing == MyNothing = True
  MyJust x  == MyJust y  = x == y
  _         == _         = False

prop_functor_id :: Property
prop_functor_id = property $ \(x :: MyMaybe Int) ->
  myFmap id x == x

prop_functor_compose :: Property
prop_functor_compose = property $ \(x :: MyMaybe Int) ->
  let f = (+1)
      g = (*2)
  in myFmap (g . f) x == (myFmap g . myFmap f) x

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = if x > 0 then MyJust (x * 2) else MyNothing
  in myBind (myReturn a) f == f a

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(m :: MyMaybe Int) ->
  myBind m myReturn == m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(m :: MyMaybe Int) ->
  let f x = if x > 0 then MyJust (x + 1) else MyNothing
      g x = if x < 100 then MyJust (x * 2) else MyNothing
  in myBind (myBind m f) g == myBind m (\x -> myBind (f x) g)
