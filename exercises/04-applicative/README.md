# 04: Applicative Functor (アプリカティブ関手)

---
[< Previous: 03 Natural Transformation](../03-natural-transformation/) | [Next: 05 Monad >](../05-monad/)
---

**Source:** [`src/Exercises/E04Applicative.hs`](../../src/Exercises/E04Applicative.hs)

## 背景: モノイダル圏

**モノイダル圏** (monoidal category) は圏にモノイダル構造を追加したもの:

- **テンソル積** ⊗ : C × C → C
- **単位対象** I
- 結合律・単位律（同型の意味で）

Hask圏では:
- ⊗ = `(,)` (タプル, 直積)
- I = `()` (ユニット型)

## 定義: モノイダル関手

**弱モノイダル関手** (lax monoidal functor) F は:

1. unit : I → F(I)
2. mult : F(A) ⊗ F(B) → F(A ⊗ B)

を持ち、適切なコヒーレンス条件を満たす。

## Haskellでの対応

```haskell
class Functor f => Applicative f where
  pure  :: a -> f a            -- unit の一般化
  (<*>) :: f (a -> b) -> f a -> f b  -- mult の curried 版
```

`(<*>)` と `mult` の関係:
```
mult   :: (f a, f b) -> f (a, b)
(<*>)  :: f (a -> b) -> f a -> f b
```
これらは互いに定義可能（等価な定式化）。

## Applicative法則

1. **Identity**: `pure id <*> v = v`
2. **Composition**: `pure (.) <*> u <*> v <*> w = u <*> (v <*> w)`
3. **Homomorphism**: `pure f <*> pure x = pure (f x)`
4. **Interchange**: `u <*> pure y = pure ($ y) <*> u`

## Functor < Applicative < Monad

```
Functor     -- 独立した値への関数適用
  ↑
Applicative -- 独立した文脈の値の組み合わせ
  ↑
Monad       -- 前の計算結果に依存した文脈の連鎖
```

Applicative は Functor より強く、Monad より弱い。
「前の結果に依存しない」計算の合成ができる。

## 演習

`src/Exercises/E04Applicative.hs` に `MyApplicative` 型クラスが定義済み。
具体的なインスタンス実装は E06 以降で行う。
