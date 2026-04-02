# 02: 関手 (Functor)

---
[< Previous: 01 Category](../01-category/) | [Next: 03 Natural Transformation >](../03-natural-transformation/)
---

**Source:** [`src/Exercises/E02Functor.hs`](../../src/Exercises/E02Functor.hs)

## 定義

圏 C から圏 D への **関手** F は以下からなる:

1. **対象の対応**: C の対象 A に D の対象 F(A) を対応させる
2. **射の対応**: C の射 f : A → B に D の射 F(f) : F(A) → F(B) を対応させる

## 関手法則

1. **恒等射の保存**: F(id_A) = id_{F(A)}
2. **合成の保存**: F(g ∘ f) = F(g) ∘ F(f)

つまり関手は「圏の構造を保存する写像」。

## Haskellでの対応

Hask圏からHask圏への関手を **自己関手** (endofunctor) という。
Haskellの `Functor` はこの自己関手に対応する。

| 圏論 | Haskell |
|------|---------|
| F (対象の対応) | 型コンストラクタ (`Maybe`, `[]`, ...) |
| F(f) (射の対応) | `fmap f` |

```haskell
class Functor f where
  fmap :: (a -> b) -> f a -> f b
```

- `f` が型コンストラクタ → 対象の対応 (型の変換)
- `fmap` が射の対応 → 関数の「持ち上げ」(lifting)

## 直感

`fmap` は「文脈の中の値に関数を適用する」操作:

- `Maybe`: 「値があれば適用、なければそのまま」
- `[]`: 「各要素に適用」
- `IO`: 「副作用の結果に適用」

## 演習

`src/Exercises/E02Functor.hs` に `MyFunctor` 型クラスが定義済み。
具体的なインスタンス実装は E06 以降で行う。

## 発展: なぜ Haskell の Functor は自己関手だけか

Haskellでは全ての Functor が Hask → Hask の自己関手。
一般の圏論では異なる圏の間の関手も考えるが、
Haskellの型システムでは1つの圏（Hask）しか直接扱えないため。

反変関手 (contravariant functor) は `Contravariant` 型クラスで別途扱う。
