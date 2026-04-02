-- | Exercise 08: Either Monad
--
-- Either e は「エラー情報付きで失敗するかもしれない計算」を表すモナド。
--
-- 圏論的解釈:
--   Either e は関手 T(A) = e + A (余積) に対応する。
--   Maybe が T(A) = 1 + A だったのに対し、
--   失敗時に 1 (情報なし) ではなく e (エラー情報) を持てる。
--
--   モナドとしての構造は Maybe と本質的に同じ:
--   - η_A : A → e + A は Right への埋め込み
--   - μ_A : e + (e + A) → e + A はエラーの伝播
module Exercises.E08Either where

import Prelude (($), undefined)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | 自前の Either 型。
data MyEither e a
  = MyLeft e
  | MyRight a

-- | TODO: MyFunctor インスタンスを実装せよ。
-- 注意: MyEither e が関手。e は固定されたパラメータ。
instance MyFunctor (MyEither e) where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyApplicative (MyEither e) where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
instance MyMonad (MyEither e) where
  myBind = undefined
