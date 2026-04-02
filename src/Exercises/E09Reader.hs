-- | Exercise 09: Reader Monad
--
-- Reader r は「共有された環境 r を読み取る計算」を表すモナド。
--
-- 圏論的解釈:
--   Reader r は関手 T(A) = r → A (指数対象, exponential) に対応する。
--   Hom関手 Hom(r, -) : C → C の一種。
--
--   - η_A : A → (r → A) は定数関数 (const)
--   - μ_A : (r → (r → A)) → (r → A) は対角射 (diagonal)
--     つまり μ f = \r -> f r r  (環境 r を二度使う)
--
--   これは随伴 (adjunction) から来るモナドの典型例:
--     (- × r) ⊣ (r → -)
--   左随伴が「環境を付加」、右随伴が「環境から読む」。
module Exercises.E09Reader where

import Prelude ()
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | Reader 型。r → a の newtype ラッパー。
newtype Reader r a = Reader { runReader :: r -> a }

instance MyFunctor (Reader r) where
  myFmap f (Reader g) = Reader (\r -> f (g r))

instance MyApplicative (Reader r) where
  myPure x = Reader (\_ -> x)
  myAp (Reader rf) (Reader rx) = Reader (\r -> rf r (rx r))

instance MyMonad (Reader r) where
  myBind (Reader ra) f = Reader (\r -> runReader (f (ra r)) r)

-- | 環境を取得する基本操作。
ask :: Reader r r
ask = Reader (\r -> r)
