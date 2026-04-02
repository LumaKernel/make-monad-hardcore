-- | Exercise 01: Category (圏)
--
-- 圏の定義:
--   圏 C は以下からなる:
--     - 対象 (objects) の集まり Ob(C)
--     - 任意の対象 A, B に対して、射 (morphisms) の集まり Hom(A, B)
--     - 射の合成: f : A → B, g : B → C に対して g ∘ f : A → C
--     - 各対象 A に対して恒等射 id_A : A → A
--
--   公理:
--     1. 結合律: h ∘ (g ∘ f) = (h ∘ g) ∘ f
--     2. 単位律: f ∘ id = f, id ∘ f = f
--
-- Haskellでは「Hask圏」を暗黙に扱っている:
--   - 対象 = Haskellの型
--   - 射   = Haskellの関数 (a -> b)
--   - 合成 = (.)
--   - 恒等射 = id
module Exercises.E01Category where

import Prelude (($), undefined)

-- | 恒等射を定義せよ。
--
-- 圏の公理における恒等射 id_A : A → A に対応する。
-- 任意の型 a について、a の値をそのまま返す関数。
identity :: a -> a
identity = undefined

-- | 射の合成を定義せよ。
--
-- 圏の公理における合成 ∘ に対応する。
-- g : B → C と f : A → B を受け取り、g ∘ f : A → C を返す。
compose :: (b -> c) -> (a -> b) -> (a -> c)
compose = undefined

-- | 合成の別記法（パイプライン的に左から右へ）
--
-- f >>> g = g ∘ f
-- これは圏論では「反変的な合成」ではなく、
-- 単に引数の順序を逆にしただけ。
andThen :: (a -> b) -> (b -> c) -> (a -> c)
andThen f g = compose g f

-- ヒント:
-- identity x = ???
-- compose g f = \x -> ???
--
-- 実装したら test を実行して確認:
--   cabal test --test-option='-m "E01"'
