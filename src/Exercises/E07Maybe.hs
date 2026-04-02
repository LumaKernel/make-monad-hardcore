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

import Prelude (($), undefined)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | 自前の Maybe 型。
-- Prelude の Maybe を隠して自分で定義する。
data MyMaybe a
  = MyNothing
  | MyJust a

-- | TODO: MyFunctor インスタンスを実装せよ。
--
-- MyNothing に対して fmap f を適用すると？
-- MyJust x に対して fmap f を適用すると？
instance MyFunctor MyMaybe where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyApplicative MyMaybe where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
--
-- bind の直感:
--   「計算が失敗していたら、残りの計算をスキップする」
--   これがモナドによる「短絡評価」の正体。
--
-- join の観点で考えると:
--   MyJust (MyJust x) → MyJust x
--   MyJust MyNothing  → MyNothing
--   MyNothing         → MyNothing
instance MyMonad MyMaybe where
  myBind = undefined
