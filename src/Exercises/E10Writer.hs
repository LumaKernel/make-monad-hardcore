-- | Exercise 10: Writer Monad
--
-- Writer w は「ログ w を蓄積する計算」を表すモナド。
-- w はモノイド (monoid) でなければならない。
--
-- 圏論的解釈:
--   Writer w は関手 T(A) = (w, A) (積, product) に対応する。
--
--   モノイド (w, mempty, mappend) が必要な理由:
--     - η_A : A → (w, A) で η(a) = (mempty, a)  (空のログで開始)
--     - μ_A : (w, (w, A)) → (w, A) で μ(w1, (w2, a)) = (mappend w1 w2, a)
--       (ログを結合)
--
--   Reader と双対的 (dual) な関係:
--     Reader: 随伴 (- × r) ⊣ (r → -) の右随伴
--     Writer: 随伴 (- × w) ⊣ (w → -) の左随伴 (のモナド版)
module Exercises.E10Writer where

import Prelude (($), undefined)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | 自前のモノイド型クラス。
class MyMonoid w where
  myMempty :: w
  myMappend :: w -> w -> w

-- | Writer 型。(w, a) の newtype ラッパー。
newtype Writer w a = Writer { runWriter :: (w, a) }

-- | TODO: MyFunctor インスタンスを実装せよ。
instance MyFunctor (Writer w) where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyMonoid w => MyApplicative (Writer w) where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
-- ヒント: bind の型を展開すると
--   (w, a) -> (a -> (w, b)) -> (w, b)
-- ログ w をどう合成するか？
instance MyMonoid w => MyMonad (Writer w) where
  myBind = undefined

-- | ログを書き込む基本操作。
tell :: w -> Writer w ()
tell w = Writer (w, ())
