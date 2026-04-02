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

import Prelude ()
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
newtype MaybeT m a = MaybeT { runMaybeT :: m (MyMaybe a) }

data MyMaybe a = MyNothing | MyJust a

instance MyFunctor m => MyFunctor (MaybeT m) where
  myFmap f (MaybeT m) = MaybeT (myFmap go m)
    where
      go MyNothing  = MyNothing
      go (MyJust x) = MyJust (f x)

instance MyMonad m => MyApplicative (MaybeT m) where
  myPure x = MaybeT (myReturn (MyJust x))
  myAp (MaybeT mf) (MaybeT mx) = MaybeT (myBind mf go)
    where
      go MyNothing  = myReturn MyNothing
      go (MyJust f) = myBind mx (\case_
        -> case case_ of
             MyNothing -> myReturn MyNothing
             MyJust x  -> myReturn (MyJust (f x)))

instance MyMonad m => MyMonad (MaybeT m) where
  myBind (MaybeT m) f = MaybeT (myBind m go)
    where
      go MyNothing  = myReturn MyNothing
      go (MyJust x) = runMaybeT (f x)

instance MyMonadTrans MaybeT where
  myLift m = MaybeT (myBind m (\x -> myReturn (MyJust x)))

-- ================================================================
-- ReaderT: Reader + 任意のモナド m
-- ================================================================

-- | ReaderT r m a ≅ r → m a
newtype ReaderT r m a = ReaderT { runReaderT :: r -> m a }

instance MyFunctor m => MyFunctor (ReaderT r m) where
  myFmap f (ReaderT g) = ReaderT (\r -> myFmap f (g r))

instance MyMonad m => MyApplicative (ReaderT r m) where
  myPure x = ReaderT (\_ -> myReturn x)
  myAp (ReaderT rf) (ReaderT rx) = ReaderT (\r ->
    myBind (rf r) (\f ->
      myBind (rx r) (\x ->
        myReturn (f x))))

instance MyMonad m => MyMonad (ReaderT r m) where
  myBind (ReaderT ra) f = ReaderT (\r ->
    myBind (ra r) (\a -> runReaderT (f a) r))

instance MyMonadTrans (ReaderT r) where
  myLift ma = ReaderT (\_ -> ma)

-- | 環境を取得する。
askT :: MyMonad m => ReaderT r m r
askT = ReaderT myReturn
