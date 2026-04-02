-- | Exercise 14: Free Monad (自由モナド)
--
-- 自由モナドは「任意の関手からモナドを自由に構成する」手法。
--
-- 圏論的背景:
--   「自由」(free) は随伴の一種。
--   忘却関手 U : Mon → Endo (モナドから自己関手への忘却) に対する
--   左随伴 F : Endo → Mon が自由モナド。
--
--   つまり: 自己関手 f に対して「f から生成される最も一般的なモナド」。
--   余分な法則を課さず、構文木として計算の構造を保持する。
--
-- なぜ重要か:
--   1. DSL (ドメイン特化言語) の構築
--   2. 効果の解釈の分離 (記述と実行を分ける)
--   3. テスタビリティ (副作用のモック)
module Exercises.E14FreeMonad where

import Prelude (String)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | Free モナドの定義。
data Free f a
  = Pure a
  | Free (f (Free f a))

instance MyFunctor f => MyFunctor (Free f) where
  myFmap f (Pure a) = Pure (f a)
  myFmap f (Free fa) = Free (myFmap (myFmap f) fa)

instance MyFunctor f => MyApplicative (Free f) where
  myPure = Pure
  myAp (Pure f) x = myFmap f x
  myAp (Free ff) x = Free (myFmap (\f -> myAp f x) ff)

instance MyFunctor f => MyMonad (Free f) where
  myBind (Pure a) f = f a
  myBind (Free fa) f = Free (myFmap (\m -> myBind m f) fa)

-- | 関手の値を Free モナドに持ち上げる。
liftFree :: MyFunctor f => f a -> Free f a
liftFree fa = Free (myFmap Pure fa)

-- | Free モナドを解釈する。
foldFree :: MyMonad m => (forall x. f x -> m x) -> Free f a -> m a
foldFree _nat (Pure a) = myReturn a
foldFree nat (Free fa) = myBind (nat fa) (foldFree nat)

-- ================================================================
-- 例: 簡単な Key-Value Store DSL
-- ================================================================

data KVStoreF next
  = Put String String next
  | Get String (String -> next)

instance MyFunctor KVStoreF where
  myFmap f (Put k v next)    = Put k v (f next)
  myFmap f (Get k callback)  = Get k (\s -> f (callback s))

type KVStore a = Free KVStoreF a

putKV :: String -> String -> KVStore ()
putKV k v = liftFree (Put k v ())

getKV :: String -> KVStore String
getKV k = liftFree (Get k (\s -> s))
