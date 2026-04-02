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

import Prelude (($), undefined)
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

-- | TODO: MyFunctor インスタンスを実装せよ。
instance MyFunctor MyList where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyApplicative MyList where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
-- ヒント: concatMap を思い出そう。
-- bind = fmap してから concat (= join)。
instance MyMonad MyList where
  myBind = undefined
