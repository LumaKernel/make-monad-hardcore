-- | Exercise 12: List Monad
--
-- List は「非決定性計算 (nondeterministic computation)」を表すモナド。
--
-- 圏論的解釈:
--   List は自由モノイド関手に対応する。
--   T(A) = 1 + A + A×A + A×A×A + ...  (A の有限列)
--
--   - η_A : A → [A] は singleton list η(a) = [a]
--   - μ_A : [[A]] → [A] は concat (リストの平坦化)
--
--   bind の直感:
--     各要素に対して「可能な結果のリスト」を計算し、
--     全ての結果を集めて平坦化する = concatMap。
--     これはリスト内包表記の意味論そのもの。
module Exercises.E12List where

import Prelude ()
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | 自前のリスト型。
data MyList a
  = MyNil
  | MyCons a (MyList a)

-- | リストの連結。
myAppend :: MyList a -> MyList a -> MyList a
myAppend MyNil ys = ys
myAppend (MyCons x xs) ys = MyCons x (myAppend xs ys)

-- | リストの平坦化 (concat)。これが join (μ) に対応する。
myConcat :: MyList (MyList a) -> MyList a
myConcat MyNil = MyNil
myConcat (MyCons xs xss) = myAppend xs (myConcat xss)

instance MyFunctor MyList where
  myFmap _ MyNil = MyNil
  myFmap f (MyCons x xs) = MyCons (f x) (myFmap f xs)

instance MyApplicative MyList where
  myPure x = MyCons x MyNil
  myAp MyNil _ = MyNil
  myAp (MyCons f fs) xs = myAppend (myFmap f xs) (myAp fs xs)

instance MyMonad MyList where
  myBind MyNil _ = MyNil
  myBind (MyCons x xs) f = myAppend (f x) (myBind xs f)
