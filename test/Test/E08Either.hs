module Test.E08Either where

import Prelude
import Test.QuickCheck

import Exercises.E08Either
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

instance (Arbitrary e, Arbitrary a) => Arbitrary (MyEither e a) where
  arbitrary = oneof [MyLeft <$> arbitrary, MyRight <$> arbitrary]

instance (Show e, Show a) => Show (MyEither e a) where
  show (MyLeft e)  = "MyLeft " ++ show e
  show (MyRight a) = "MyRight " ++ show a

instance (Eq e, Eq a) => Eq (MyEither e a) where
  MyLeft e1  == MyLeft e2  = e1 == e2
  MyRight a1 == MyRight a2 = a1 == a2
  _          == _          = False

prop_functor_id :: Property
prop_functor_id = property $ \(x :: MyEither String Int) ->
  myFmap id x == x

prop_functor_compose :: Property
prop_functor_compose = property $ \(x :: MyEither String Int) ->
  let f = (+1)
      g = (*2)
  in myFmap (g . f) x == (myFmap g . myFmap f) x

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = if x > 0 then MyRight (x * 2) else MyLeft "negative"
  in myBind (myReturn a) f == f a

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(m :: MyEither String Int) ->
  myBind m myReturn == m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(m :: MyEither String Int) ->
  let f x = if x > 0 then MyRight (x + 1) else MyLeft "neg"
      g x = if x < 100 then MyRight (x * 2) else MyLeft "big"
  in myBind (myBind m f) g == myBind m (\x -> myBind (f x) g)
