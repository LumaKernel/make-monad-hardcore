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

import Prelude ()
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | Identity 型。値をそのまま包むだけ。
newtype Identity a = Identity { runIdentity :: a }

instance MyFunctor Identity where
  myFmap f (Identity x) = Identity (f x)

instance MyApplicative Identity where
  myPure x = Identity x
  myAp (Identity f) (Identity x) = Identity (f x)

instance MyMonad Identity where
  myBind (Identity x) f = f x
