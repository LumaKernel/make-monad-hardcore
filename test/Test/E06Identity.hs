module Test.E06Identity where

import Prelude
import Test.QuickCheck

import Exercises.E06Identity
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

instance (Arbitrary a) => Arbitrary (Identity a) where
  arbitrary = Identity <$> arbitrary

instance (Show a) => Show (Identity a) where
  show (Identity x) = "Identity " ++ show x

instance (Eq a) => Eq (Identity a) where
  Identity x == Identity y = x == y

prop_functor_id :: Property
prop_functor_id = property $ \(x :: Identity Int) ->
  myFmap id x == x

prop_functor_compose :: Property
prop_functor_compose = property $ \(x :: Identity Int) ->
  let f = (+1)
      g = (*2)
  in myFmap (g . f) x == (myFmap g . myFmap f) x

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = Identity (x + 1)
  in myBind (myReturn a) f == f a

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(m :: Identity Int) ->
  myBind m myReturn == m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(m :: Identity Int) ->
  let f x = Identity (x + 1)
      g x = Identity (x * 2)
  in myBind (myBind m f) g == myBind m (\x -> myBind (f x) g)
