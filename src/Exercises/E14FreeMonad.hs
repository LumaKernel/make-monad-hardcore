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

import Prelude (undefined, String)
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | Free モナドの定義。
--
-- data Free f a = Pure a | Free (f (Free f a))
--
-- 直感:
--   - Pure a: 計算が完了し、結果 a を返す
--   - Free (f (Free f a)): 関手 f で一段の「命令」を表し、
--     その続きがまた Free f a (再帰的な構文木)
--
-- これは構文木 (AST) そのもの。
-- f が「命令の種類」を定義し、Free f がそれをモナドにする。
data Free f a
  = Pure a
  | Free (f (Free f a))

-- | TODO: MyFunctor インスタンスを実装せよ。
-- ヒント:
--   Pure a の場合: Pure (f a)
--   Free fa の場合: 再帰的に fmap する
instance MyFunctor f => MyFunctor (Free f) where
  myFmap = undefined

-- | TODO: MyApplicative インスタンスを実装せよ。
instance MyFunctor f => MyApplicative (Free f) where
  myPure = undefined
  myAp = undefined

-- | TODO: MyMonad インスタンスを実装せよ。
-- ヒント:
--   Pure a >>= f = f a  (完了した計算は関数をそのまま適用)
--   Free fa >>= f = Free (fmap (>>= f) fa)  (構文木を再帰的に変換)
instance MyFunctor f => MyMonad (Free f) where
  myBind = undefined

-- | 関手の値を Free モナドに持ち上げる。
-- これが「一つの命令」をモナドに埋め込む基本操作。
liftFree :: MyFunctor f => f a -> Free f a
liftFree fa = Free (myFmap Pure fa)

-- | Free モナドを解釈する。
-- 自然変換 f ⇒ m を与えると、Free f a → m a に変換できる。
-- これが「記述と実行の分離」の核心。
--
-- TODO: 実装せよ。
-- ヒント:
--   Pure a → myReturn a
--   Free fa → interpret の再帰と myBind
foldFree :: MyMonad m => (forall x. f x -> m x) -> Free f a -> m a
foldFree _interpret _free = undefined

-- ================================================================
-- 例: 簡単な Key-Value Store DSL
-- ================================================================

-- | KVStore の命令セット (関手)。
-- 型パラメータ next は「この命令の後の続き」を表す。
data KVStoreF next
  = Put String String next       -- キーと値をセットし、続行
  | Get String (String -> next)  -- キーを取得し、結果を続きに渡す

-- | KVStoreF は関手。
-- next の部分に fmap を適用する。
instance MyFunctor KVStoreF where
  myFmap f (Put k v next)    = Put k v (f next)
  myFmap f (Get k callback)  = Get k (\s -> f (callback s))

-- | KVStore モナド = Free KVStoreF
type KVStore a = Free KVStoreF a

-- | 値をセットする命令。
putKV :: String -> String -> KVStore ()
putKV k v = liftFree (Put k v ())

-- | 値を取得する命令。
getKV :: String -> KVStore String
getKV k = liftFree (Get k (\s -> s))

-- 使い方 (穴埋め完了後):
--
-- program :: KVStore String
-- program = putKV "name" "Haskell" `myBind` \_ ->
--           getKV "name"
--
-- これは構文木であり、まだ何も実行していない。
-- foldFree に具体的な解釈関数を渡すことで初めて実行される。
