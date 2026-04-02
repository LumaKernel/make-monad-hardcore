module Test.E12List where

import Prelude hiding (map, concat)
import Test.QuickCheck

import Exercises.E12List
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

-- Conversion helpers
toMyList :: [a] -> MyList a
toMyList []     = MyNil
toMyList (x:xs) = MyCons x (toMyList xs)

fromMyList :: MyList a -> [a]
fromMyList MyNil         = []
fromMyList (MyCons x xs) = x : fromMyList xs

instance (Arbitrary a) => Arbitrary (MyList a) where
  arbitrary = toMyList <$> arbitrary

instance (Show a) => Show (MyList a) where
  show xs = "MyList " ++ show (fromMyList xs)

instance (Eq a) => Eq (MyList a) where
  MyNil       == MyNil       = True
  MyCons x xs == MyCons y ys = x == y && xs == ys
  _           == _           = False

prop_functor_id :: Property
prop_functor_id = property $ \(x :: MyList Int) ->
  myFmap id x == x

prop_functor_compose :: Property
prop_functor_compose = property $ \(x :: MyList Int) ->
  let f = (+1)
      g = (*2)
  in myFmap (g . f) x == (myFmap g . myFmap f) x

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = MyCons x (MyCons (x * 2) MyNil)
  in myBind (myReturn a) f == f a

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(m :: MyList Int) ->
  myBind m myReturn == m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(m :: MyList Int) ->
  let f x = MyCons x (MyCons (x + 1) MyNil)
      g x = MyCons (x * 2) MyNil
  in myBind (myBind m f) g == myBind m (\x -> myBind (f x) g)
