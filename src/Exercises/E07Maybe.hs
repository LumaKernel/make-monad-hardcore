-- | Exercise 07: Maybe Monad
--
-- Maybe は「失敗するかもしれない計算」を表すモナド。
--
-- 圏論的解釈:
--   Maybe は関手 T(A) = 1 + A (余積, coproduct) に対応する。
--   ここで 1 は終対象 (terminal object, Haskellでは ())。
--
--   - η_A : A → 1 + A は右への埋め込み (Just)
--   - μ_A : (1 + (1 + A)) → (1 + A) は
--     Nothing, Just Nothing → Nothing
--     Just (Just x) → Just x
--     つまり「失敗の伝播」を表現している。
module Exercises.E07Maybe where

import Prelude ()
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | 自前の Maybe 型。
data MyMaybe a
  = MyNothing
  | MyJust a

instance MyFunctor MyMaybe where
  myFmap _ MyNothing = MyNothing
  myFmap f (MyJust x) = MyJust (f x)

instance MyApplicative MyMaybe where
  myPure = MyJust
  myAp MyNothing _ = MyNothing
  myAp _ MyNothing = MyNothing
  myAp (MyJust f) (MyJust x) = MyJust (f x)

instance MyMonad MyMaybe where
  myBind MyNothing _ = MyNothing
  myBind (MyJust x) f = f x
