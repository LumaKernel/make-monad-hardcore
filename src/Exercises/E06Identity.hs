-- | Exercise 06: Identity Monad
--
-- Identity は最も単純なモナドで、何の効果も持たない。
-- 圏論的には恒等関手 Id : C → C に対応する。
--
-- なぜ重要か:
--   - モナドの構造を最もシンプルに理解できる
--   - η : Id ⇒ T の "Id" 側がこれ
--   - Monad Transformer の基底として使う (後の章で)
module Exercises.E06Identity where

import Prelude (($), undefined)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | Identity 型。値をそのまま包むだけ。
newtype Identity a = Identity { runIdentity :: a }

-- | TODO: MyFunctor インスタンスを実装せよ。
--
-- fmap f (Identity x) = ???
--
-- 法則を確認:
--   fmap id (Identity x) = Identity x  ✓
--   fmap (g . f) = fmap g . fmap f     ✓
instance MyFunctor Identity where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyApplicative Identity where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
--
-- bind の実装を考えよ。
-- Identity a -> (a -> Identity b) -> Identity b
--
-- join の観点: Identity (Identity a) → Identity a
-- これは単に二重の包みを剥がすだけ。
instance MyMonad Identity where
  myBind = undefined
