-- | Exercise 03: Natural Transformation (自然変換)
--
-- 自然変換の定義:
--   関手 F, G : C → D に対して、自然変換 η : F ⇒ G は
--   各対象 A ∈ C に対して射 η_A : F(A) → G(A) を与え、
--   以下の自然性条件 (naturality condition) を満たす:
--
--     任意の射 f : A → B に対して
--       η_B ∘ F(f) = G(f) ∘ η_A
--
--   図式で書くと:
--
--       F(A) --F(f)--> F(B)
--        |               |
--       η_A             η_B
--        |               |
--        v               v
--       G(A) --G(f)--> G(B)
--
--   この四角形が可換 (commute) である。
--
-- Haskellでは:
--   自然変換は多相関数 forall a. f a -> g a に対応する。
--   パラメトリック多相 (parametric polymorphism) により、
--   自然性条件は自動的に (free theorem として) 満たされる！
--   これは Wadler の "Theorems for free!" で示された重要な結果。
module Exercises.E03NaturalTransformation where

import Prelude ()

-- | 自然変換の型。
--
-- Haskell では Rank2Types を使って表現する。
-- 「任意の型 a について f a → g a」が自然変換。
type NaturalTransformation f g = forall a. f a -> g a

-- 具体例は E06 以降で登場する。
-- 例: return :: a -> Maybe a は Identity ⇒ Maybe の自然変換
--     (正確には Identity を暗黙に使っている)
