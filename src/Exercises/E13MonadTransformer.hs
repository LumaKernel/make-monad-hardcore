-- | Exercise 13: Monad Transformer
--
-- 問題: モナドは一般に合成できない。
--   関手 F, G が関手なら F∘G も関手だが、
--   モナド T, S がモナドでも T∘S はモナドとは限らない。
--   (join : T(S(T(S(A)))) → T(S(A)) を構成するには
--    S と T の間に交換則が必要)
--
-- 解決: Monad Transformer
--   各モナド T に対して、そのトランスフォーマー版 TT を定義する。
--   TT は他のモナド m を受け取り、T の効果を m に重ねた新しいモナドを返す。
--
-- 圏論的背景:
--   モナド T と S が distributive law λ : T∘S ⇒ S∘T を持つとき、
--   S∘T はモナドになる。Transformer は具体的なモナドごとに
--   このような構成を手動で与えている。
module Exercises.E13MonadTransformer where

import Prelude (undefined)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | MonadTrans 型クラス。
-- lift は基底モナド m の計算を変換済みモナド t m に持ち上げる。
-- これは自然変換 m ⇒ t m に対応する。
class MyMonadTrans t where
  myLift :: MyMonad m => m a -> t m a

-- ================================================================
-- MaybeT: Maybe + 任意のモナド m
-- ================================================================

-- | MaybeT m a ≅ m (MyMaybe a)
--
-- 「m の効果」と「失敗するかもしれない」を組み合わせる。
newtype MaybeT m a = MaybeT { runMaybeT :: m (MyMaybe a) }

data MyMaybe a = MyNothing | MyJust a

-- | TODO: MyFunctor インスタンスを実装せよ。
-- ヒント: 外側の m に fmap し、内側の MyMaybe にも fmap する。
instance MyFunctor m => MyFunctor (MaybeT m) where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyMonad m => MyApplicative (MaybeT m) where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
-- ヒント: 外側の m で bind し、内側の MyMaybe をパターンマッチする。
instance MyMonad m => MyMonad (MaybeT m) where
  myBind = undefined

-- | TODO: MyMonadTrans インスタンスを実装せよ。
-- lift は m a → m (MyMaybe a) に変換する。
-- つまり m の結果を MyJust で包む。
instance MyMonadTrans MaybeT where
  myLift = undefined

-- ================================================================
-- ReaderT: Reader + 任意のモナド m
-- ================================================================

-- | ReaderT r m a ≅ r → m a
--
-- 「m の効果」と「環境の読み取り」を組み合わせる。
-- ReaderT は最も自然な Transformer の一つ。
-- Reader r a = ReaderT r Identity a
newtype ReaderT r m a = ReaderT { runReaderT :: r -> m a }

-- | TODO: MyFunctor インスタンスを実装せよ。
instance MyFunctor m => MyFunctor (ReaderT r m) where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyMonad m => MyApplicative (ReaderT r m) where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
instance MyMonad m => MyMonad (ReaderT r m) where
  myBind = undefined

-- | TODO: MyMonadTrans インスタンスを実装せよ。
-- lift は m a → (r → m a) に変換する。
-- 環境 r を無視して m をそのまま返す。
instance MyMonadTrans (ReaderT r) where
  myLift = undefined

-- | 環境を取得する。
askT :: MyMonad m => ReaderT r m r
askT = ReaderT myReturn
