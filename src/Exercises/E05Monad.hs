-- | Exercise 05: Monad (モナド)
--
-- モナドの圏論的定義:
--   圏 C 上のモナドは三つ組 (T, η, μ) で、以下からなる:
--     - 自己関手 T : C → C
--     - 自然変換 η : Id ⇒ T   (unit / return)
--     - 自然変換 μ : T∘T ⇒ T  (multiplication / join)
--
--   公理 (モナド法則):
--     1. μ ∘ T(η) = id_T        (右単位律)
--     2. μ ∘ η_T  = id_T        (左単位律)
--     3. μ ∘ T(μ) = μ ∘ μ_T    (結合律)
--
--   図式:
--     T ----T(η)----> T∘T        T ----η_T----> T∘T
--     |                |          |                |
--    id_T              μ         id_T              μ
--     |                |          |                |
--     v                v          v                v
--     T                T          T                T
--
--     T∘T∘T --T(μ)--> T∘T
--       |               |
--      μ_T              μ
--       |               |
--       v               v
--      T∘T ----μ----> T
--
-- Kleisli圏との関係:
--   モナド T から Kleisli圏 C_T が構成できる:
--     - 対象: C と同じ
--     - 射 A → B は C での射 A → T(B) (Kleisli射)
--     - 合成: g >=> f = μ ∘ T(g) ∘ f  (Kleisli合成, fish operator)
--     - 恒等射: η (return)
--
--   Haskellの (>>=) は Kleisli合成の変形:
--     m >>= f = join (fmap f m)
--     (>>=) :: T(A) → (A → T(B)) → T(B)
module Exercises.E05Monad where

import Prelude (($))
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))

-- | 自前の Monad 型クラス。
class MyApplicative m => MyMonad m where
  -- | return : η (unit)
  -- 値をモナドの文脈に持ち上げる。
  -- 自然変換 η : Id ⇒ T に対応。
  -- デフォルト実装: myPure を使う。
  myReturn :: a -> m a
  myReturn = myPure

  -- | (>>=) : bind
  -- Kleisli射の適用。
  -- m >>= f = join (fmap f m)
  myBind :: m a -> (a -> m b) -> m b

  -- | join : μ (multiplication)
  -- 二重のモナドを一重に潰す。
  -- 自然変換 μ : T∘T ⇒ T に対応。
  -- デフォルト実装: bind を使う。
  myJoin :: m (m a) -> m a
  myJoin mma = myBind mma (\x -> x)

-- | Kleisli合成 (fish operator)
--
-- (>=>) :: (a -> m b) -> (b -> m c) -> (a -> m c)
-- 圏論的には Kleisli圏における射の合成。
-- Kleisli圏が圏であること（結合律・単位律）が
-- モナド法則と同値になる。
kleisliCompose :: MyMonad m => (a -> m b) -> (b -> m c) -> (a -> m c)
kleisliCompose f g a = myBind (f a) g

-- モナド法則 (bind版):
--   1. 左単位律: myReturn a >>= f  =  f a
--   2. 右単位律: m >>= myReturn    =  m
--   3. 結合律:   (m >>= f) >>= g   =  m >>= (\x -> f x >>= g)
--
-- モナド法則 (Kleisli版):
--   1. f >=> myReturn  =  f
--   2. myReturn >=> f  =  f
--   3. (f >=> g) >=> h =  f >=> (g >=> h)
--
-- これは「Kleisli射が圏をなす」ことそのもの！
