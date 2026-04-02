# 08: Either モナド

---
[< Previous: 07 Maybe](../07-maybe/) | [Next: 09 Reader >](../09-reader/)
---

**Source:** [`src/Exercises/E08Either.hs`](../../src/Exercises/E08Either.hs)

## 概要

Either e は **エラー情報付きで失敗するかもしれない計算** を表すモナド。

```haskell
data Either e a = Left e | Right a
```

## 圏論的対応

関手 T(A) = e + A (余積)。
Maybe が T(A) = 1 + A だったのに対し、失敗時の情報が `1` (何もない) から `e` (エラー型) に拡張されている。

注意: **e は固定パラメータ**。関手は `Either e` であり、`e` の部分は対象の対応には関与しない。

### η と μ
```
η(a) = Right a
μ(Left e)          = Left e
μ(Right (Left e))  = Left e
μ(Right (Right a)) = Right a
```

Maybe と本質的に同じ構造だが、失敗の「理由」を保持できる。

## Maybe との関係

```haskell
type Maybe a = Either () a  -- 1 + A ≅ () + A
```

Maybe は Either の特殊ケース（エラー情報が `()` = 情報なし）。

## 演習

`src/Exercises/E08Either.hs` を開いて:

1. `MyFunctor (MyEither e)` を実装
2. `MyApplicative (MyEither e)` を実装
3. `MyMonad (MyEither e)` を実装

ヒント: Maybe とほぼ同じだが、`MyLeft e` のパターンで `e` を保持する。
