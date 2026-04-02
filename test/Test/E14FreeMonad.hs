module Test.E14FreeMonad where

import Prelude
import Test.QuickCheck

import Exercises.E14FreeMonad
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

-- Use a simple functor for testing: Pair
data Pair a = Pair a a

instance MyFunctor Pair where
  myFmap f (Pair x y) = Pair (f x) (f y)

-- Convert Free Pair to a list for comparison (take left branch always)
evalFreeLeft :: Free Pair Int -> Int
evalFreeLeft (Pure a) = a
evalFreeLeft (Free (Pair l _)) = evalFreeLeft l

-- Arbitrary instance: generate small trees
instance Arbitrary (Free Pair Int) where
  arbitrary = sized go
    where
      go 0 = Pure <$> arbitrary
      go n = oneof
        [ Pure <$> arbitrary
        , do
            l <- go (n `div` 2)
            r <- go (n `div` 2)
            pure (Free (Pair l r))
        ]

instance Show (Free Pair Int) where
  show (Pure a) = "Pure " ++ show a
  show (Free (Pair l r)) = "Free (Pair " ++ show l ++ " " ++ show r ++ ")"

instance Eq (Free Pair Int) where
  Pure a == Pure b = a == b
  Free (Pair l1 r1) == Free (Pair l2 r2) = l1 == l2 && r1 == r2
  _ == _ = False

prop_functor_id :: Property
prop_functor_id = property $ \(m :: Free Pair Int) ->
  myFmap id m == m

prop_functor_compose :: Property
prop_functor_compose = property $ \(m :: Free Pair Int) ->
  let f = (+1)
      g = (*2)
  in myFmap (g . f) m == (myFmap g . myFmap f) m

prop_monad_left_id :: Property
prop_monad_left_id = property $ \(a :: Int) ->
  let f x = Free (Pair (Pure (x + 1)) (Pure (x * 2)))
  in myBind (myReturn a) f == f a

prop_monad_right_id :: Property
prop_monad_right_id = property $ \(m :: Free Pair Int) ->
  myBind m myReturn == m

prop_monad_assoc :: Property
prop_monad_assoc = property $ \(m :: Free Pair Int) ->
  let f x = Free (Pair (Pure (x + 1)) (Pure x))
      g x = Pure (x * 2)
  in myBind (myBind m f) g == myBind m (\x -> myBind (f x) g)
