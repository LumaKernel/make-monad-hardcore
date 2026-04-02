# 14: Free Monad (自由モナド)

---
[< Previous: 13 Monad Transformer](../13-monad-transformer/)
---

**Source:** [`src/Exercises/E14FreeMonad.hs`](../../src/Exercises/E14FreeMonad.hs)

## 「自由」とは何か

代数学における「自由構造」の概念:
- **自由モノイド**: リスト `[a]` — 元 `a` から、モノイド法則だけを満たす最も一般的なモノイドを生成
- **自由モナド**: `Free f` — 関手 `f` から、モナド法則だけを満たす最も一般的なモナドを生成

「自由」= 余分な等式を課さない = 構造を保持したまま

## 圏論的定義

忘却関手 U : Mon(C) → Endo(C) （モナドから自己関手だけを取り出す）に対する **左随伴**:

```
Free ⊣ U
```

つまり:
```
Hom_Mon(Free(f), T) ≅ Hom_Endo(f, U(T))
```

「Free f からモナド T への準同型」は
「f から T の下部の関手への自然変換」と1対1対応。

これが `foldFree` の型に現れている:
```haskell
foldFree :: Monad m => (forall x. f x -> m x) -> Free f a -> m a
```

## データ型としての Free

```haskell
data Free f a
  = Pure a                -- 完了: 結果を返す
  | Free (f (Free f a))  -- 継続: 命令 f + その後の計算
```

これは **構文木 (AST)** そのもの。

```
myBind (Pure a) f     = f a           -- 完了なら関数適用
myBind (Free fa) f    = Free (fmap (\x -> myBind x f) fa)  -- 再帰的に変換
```

## 記述と実行の分離

Free モナドの最大の利点:

1. **記述** (構文木の構築): `liftFree` で命令をモナドに埋め込む
2. **実行** (構文木の解釈): `foldFree` で具体的な効果に変換

```haskell
-- 記述: 何をするかだけ定義
program :: Free KVStoreF String
program = do
  putKV "name" "Haskell"
  getKV "name"

-- 実行 A: 本番用 (IOで実際にDBアクセス)
runProduction :: Free KVStoreF a -> IO a
runProduction = foldFree interpretIO

-- 実行 B: テスト用 (純粋なMapで模擬)
runTest :: Free KVStoreF a -> State (Map String String) a
runTest = foldFree interpretPure
```

同じプログラムを異なる解釈で実行できる。

## リストとの類似

| リスト (自由モノイド) | Free (自由モナド) |
|---------------------|-----------------|
| `[]` (空) | `Pure a` (完了) |
| `x : xs` (cons) | `Free (f (Free f a))` (命令 + 続き) |
| `concat` (join) | `myJoin` |
| `foldr` | `foldFree` |

## 演習

`src/Exercises/E14FreeMonad.hs` を開いて:

1. `Free f` の Functor / Applicative / Monad を実装
2. `foldFree` を実装
3. KVStore DSL の例を見て、構文木がどう構築されるか追ってみる

ヒント: `myBind` は構文木を「末端 (Pure) まで辿って、そこで関数を適用する」操作。
