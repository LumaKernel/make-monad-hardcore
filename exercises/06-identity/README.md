# 06: Identity モナド

---
[< Previous: 05 Monad](../05-monad/) | [Next: 07 Maybe >](../07-maybe/)
---

**Source:** [`src/Exercises/E06Identity.hs`](../../src/Exercises/E06Identity.hs)

## 概要

Identity は **最も単純なモナド**。何の計算効果 (computational effect) も持たない。

```haskell
newtype Identity a = Identity { runIdentity :: a }
```

## 圏論的対応

恒等関手 Id : C → C に対応する。

- T(A) = A (型をそのまま返す)
- T(f) = f (関数をそのまま返す)
- η_A = id (何もしない)
- μ_A = id (二重のIdentityを剥がす = 何もしない)

全ての公理が自明に成り立つ。

## なぜ Identity が重要か

1. **モナドの構造を最もシンプルに確認できる**
   - `fmap`, `pure`, `bind` の型を見て、Identity の場合何が起きるか理解する
   - 「効果が何もない」モナドだからこそ、構造だけが浮き彫りになる

2. **自然変換 η : Id ⇒ T の "Id" 側**
   - `return` は Identity から各モナドへの自然変換と見なせる

3. **Monad Transformer の基底**
   - `ReaderT r Identity a ≅ Reader r a`
   - Transformer に Identity を渡すと元のモナドに戻る

## 演習

`src/Exercises/E06Identity.hs` を開いて:

1. `MyFunctor Identity` を実装
2. `MyApplicative Identity` を実装
3. `MyMonad Identity` を実装

ヒント: 全て「包みを開けて、処理して、再び包む」だけ。
