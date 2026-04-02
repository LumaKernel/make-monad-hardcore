-- | Exercise 02: Functor (関手)
--
-- 関手の定義:
--   圏 C から圏 D への関手 F は以下からなる:
--     - 対象の対応: C の対象 A に対して D の対象 F(A)
--     - 射の対応:   C の射 f : A → B に対して D の射 F(f) : F(A) → F(B)
--
--   公理 (関手法則):
--     1. F(id_A) = id_{F(A)}          -- 恒等射の保存
--     2. F(g ∘ f) = F(g) ∘ F(f)      -- 合成の保存
--
-- Haskellでは:
--   - 圏 C = 圏 D = Hask圏
--   - F は型コンストラクタ (例: Maybe, [])
--   - F(f) は fmap f
--
-- つまり Functor は Hask圏からHask圏への自己関手 (endofunctor)。
module Exercises.E02Functor where

import Prelude (($))
import Exercises.E01Category (identity, compose)

-- | 自前の Functor 型クラス。
--
-- Prelude の Functor を隠して、自分で定義する。
-- fmap は射の対応 F(f) に相当する。
class MyFunctor f where
  -- | fmap :: (a -> b) -> f a -> f b
  --
  -- 射 f : A → B を、射 F(f) : F(A) → F(B) に持ち上げる (lift)。
  --
  -- 法則:
  --   fmap identity      = identity          (恒等射の保存)
  --   fmap (compose g f) = compose (fmap g) (fmap f)  (合成の保存)
  myFmap :: (a -> b) -> f a -> f b

-- ここでは型クラスの定義のみ。
-- 具体的なインスタンスは E06 以降で実装する。
