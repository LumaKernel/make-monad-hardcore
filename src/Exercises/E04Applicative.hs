-- | Exercise 04: Applicative Functor
--
-- Applicative Functor は、モノイダル関手 (monoidal functor) に対応する。
--
-- モノイダル圏 (monoidal category):
--   圏 C にモノイダル構造を入れたもの:
--     - テンソル積 ⊗ : C × C → C
--     - 単位対象 I
--     - 結合律・単位律を（同型の意味で）満たす
--
--   Hask圏では:
--     - ⊗ = (,)  (タプル)
--     - I = ()   (ユニット型)
--
-- モノイダル関手 (lax monoidal functor):
--   モノイダル圏 (C, ⊗, I) から (D, ⊗', I') への関手 F で、
--   以下の自然変換を持つ:
--     - unit : I' → F(I)
--     - mult : F(A) ⊗' F(B) → F(A ⊗ B)
--
-- Haskellでは:
--   - pure  : a → F(a)             (unit + fmap)
--   - (<*>) : F(a → b) → F(a) → F(b)  (mult の curried 版)
--
-- Applicative法則:
--   1. Identity:     pure id <*> v = v
--   2. Composition:  pure (.) <*> u <*> v <*> w = u <*> (v <*> w)
--   3. Homomorphism: pure f <*> pure x = pure (f x)
--   4. Interchange:  u <*> pure y = pure ($ y) <*> u
module Exercises.E04Applicative where

import Prelude (($))
import Exercises.E02Functor (MyFunctor(..))

-- | 自前の Applicative 型クラス。
class MyFunctor f => MyApplicative f where
  -- | pure : 値を文脈に持ち上げる。
  -- 圏論的には、単位対象からの射に対応。
  myPure :: a -> f a

  -- | (<*>) : 文脈内の関数を文脈内の値に適用する。
  -- モノイダル関手の mult を curried にしたもの。
  myAp :: f (a -> b) -> f a -> f b
